{-|
Module      : Tarefa4
Description : Implementar uma tática de jogo.

Módulo para a realização da Tarefa 4 de LI1\/LP1 em 2025\/26.
-}
module Tarefa4 where

import Data.Either

import Tarefa0_geral
import Tarefa0_2025
import Labs2025
import Tarefa2
import Tarefa3
import Tarefa0_2025 (encontraQuantidadeArmaMinhoca)
import Tarefa1 (minhocaValida)

import Data.Maybe (isJust, fromJust) 
import Data.List (find)

-- | Função principal da Tarefa 4. Dado um estado retorna uma lista de jogadas, com exatamente 100 jogadas.
tatica :: Estado -> [(NumMinhoca,Jogada)]
tatica e = reverse $ snd $ foldl avancaTatica (e,[]) [0..99]

-- | Aplica uma sequência de jogadas a um estado, avançando o tempo entre jogadas.
avancaTatica :: (Estado,[(NumMinhoca,Jogada)]) -> Ticks -> (Estado,[(NumMinhoca,Jogada)])
avancaTatica (e,js) tick = (avancaJogada j e,j:js)
    where j = jogadaTatica tick e

-- | Aplica uma jogada de uma minhoca a um estado, e avança o tempo.
avancaJogada :: (NumMinhoca,Jogada) -> Estado -> Estado
avancaJogada (i,j) e@(Estado _ objetos minhocas) = foldr aplicaDanos e'' danoss''
    where
    e'@(Estado mapa' objetos' minhocas') = efetuaJogada i j e
    minhocas'' = map (avancaMinhocaJogada e') (zip3 [0..] minhocas minhocas')
    (objetos'',danoss'') = partitionEithers $ map (avancaObjetoJogada (e' { minhocasEstado = minhocas''}) objetos) (zip [0..] objetos')
    e'' = Estado mapa' objetos'' minhocas''

-- | Avança o tempo para o estado de uma minhoca, se não efetuou a última jogada.
avancaMinhocaJogada :: Estado -> (NumMinhoca,Minhoca,Minhoca) -> Minhoca
avancaMinhocaJogada e (i,minhoca,minhoca') = if posicaoMinhoca minhoca == posicaoMinhoca minhoca'
    then avancaMinhoca e i minhoca'
    else minhoca'

-- | Avança o tempo para o estado de um objeto, se não foi criado pela última jogada.
avancaObjetoJogada :: Estado -> [Objeto] -> (NumObjeto,Objeto) -> Either Objeto Danos
avancaObjetoJogada e objetos (i,objeto') = if elem objeto' objetos
    then avancaObjeto e i objeto'
    else Left objeto'

-- | Para um número de ticks desde o início da tática, dado um estado, determina a próxima jogada.
jogadaTatica :: Ticks -> Estado -> (NumMinhoca,Jogada)
jogadaTatica t e = 
    let 
        minhocas = minhocasEstado e 

        iViva = [i | (i, m) <- zip [0..] minhocas, minhocaViva m]
        iAtiva = if null iViva 
                 then 0 
                 else iViva !! (t `mod` length iViva)

        minhocaAtiva = minhocas !! iAtiva
    in 
        (iAtiva, jogadaAcao iAtiva minhocaAtiva e t)


{-|
Module      : Tarefa4
Description : Implementar uma tática de jogo.

Módulo para a realização da Tarefa 4 de LI1\/LP1 em 2025\/26.
-}
module Tarefa4 where

import Data.Either
import Data.Maybe (isJust, fromJust)
import Data.List (find)

import Tarefa0_geral
import Tarefa0_2025
import Labs2025
import Tarefa2
import Tarefa3
import Tarefa1 (minhocaValida)

-- | Função principal da Tarefa 4.
tatica :: Estado -> [(NumMinhoca,Jogada)]
tatica e = reverse $ snd $ foldl avancaTatica (e,[]) [0..99]

-- | Aplica uma sequência de jogadas a um estado, avançando o tempo entre jogadas.
avancaTatica :: (Estado,[(NumMinhoca,Jogada)]) -> Ticks -> (Estado,[(NumMinhoca,Jogada)])
avancaTatica (e,js) tick = (avancaJogada j e,j:js)
    where j = jogadaTatica tick e

-- | Aplica uma jogada de uma minhoca a um estado, e avança o tempo.
avancaJogada :: (NumMinhoca,Jogada) -> Estado -> Estado
avancaJogada (i,j) e@(Estado _ objetos minhocas) = foldr aplicaDanos e'' danoss''
    where
    e'@(Estado mapa' objetos' minhocas') = efetuaJogada i j e
    minhocas'' = map (avancaMinhocaJogada e') (zip3 [0..] minhocas minhocas')
    (objetos'',danoss'') = partitionEithers $ map (avancaObjetoJogada (e' { minhocasEstado = minhocas''}) objetos) (zip [0..] objetos')
    e'' = Estado mapa' objetos'' minhocas''

-- | Avança o tempo para o estado de uma minhoca.
avancaMinhocaJogada :: Estado -> (NumMinhoca,Minhoca,Minhoca) -> Minhoca
avancaMinhocaJogada e (i,minhoca,minhoca') = if posicaoMinhoca minhoca == posicaoMinhoca minhoca'
    then avancaMinhoca e i minhoca'
    else minhoca'

-- | Avança o tempo para o estado de um objeto.
avancaObjetoJogada :: Estado -> [Objeto] -> (NumObjeto,Objeto) -> Either Objeto Danos
avancaObjetoJogada e objetos (i,objeto') = if elem objeto' objetos
    then avancaObjeto e i objeto'
    else Left objeto'

-- | Escolhe a minhoca ativa e calcula a jogada.
jogadaTatica :: Ticks -> Estado -> (NumMinhoca,Jogada)
jogadaTatica t e = 
    let 
        minhocas = minhocasEstado e 
        -- Filtra índices de minhocas que não estão mortas
        iViva = [i | (i, m) <- zip [0..] minhocas, vidaMinhoca m /= Morta]
        
        iAtiva = if null iViva 
                 then 0 
                 else iViva !! (t `mod` length iViva)

        -- Proteção para garantir que pegamos uma minhoca existente
        minhocaAtiva = case encontraIndiceLista iAtiva minhocas of
            Just m -> m
            Nothing -> head minhocas 
    in 
        (iAtiva, jogadaAcao iAtiva minhocaAtiva e t)

-- | A tua lógica de decisão organizada e corrigida.
jogadaAcao :: NumMinhoca -> Minhoca -> Estado -> Int -> Jogada 
jogadaAcao meuId minhoca estado t =
    case posicaoMinhoca minhoca of 
        Nothing -> Move Norte -- Se estiver morta ou fora, movimento inócuo
        Just pos -> 
            -- ÁRVORE DE DECISÃO
            if municaoBazuca > 0 && isJust direcaoTiroBazuca
                then Dispara Bazuca (fromJust direcaoTiroBazuca)
            
            else if municoesEscavadora > 0 && isJust furar
                then Dispara Escavadora (fromJust furar)
            
            else if municaoBazuca > 0 && isJust direcaoTiroTerra
                then Dispara Bazuca (fromJust direcaoTiroTerra)
            
            else movAleatorio

    where
        mapa = mapaEstado estado 
        minhocas = minhocasEstado estado

        -------------------------------
        -- 1. BAZUCA CONTRA INIMIGO 
        -------------------------------
        municaoBazuca = encontraQuantidadeArmaMinhoca Bazuca minhoca 

        inimigoNaMira :: Posicao -> Direcao -> Bool 
        inimigoNaMira posicaoAtual dir = 
            let 
                proximaPosicao = movePosicao dir posicaoAtual 

                haMinhocaNaMira :: [Minhoca] -> Bool 
                haMinhocaNaMira [] = False 
                haMinhocaNaMira (m:resto) = 
                    -- Verifica se há minhoca na posição, se está viva e se não sou eu
                    if posicaoMinhoca m == Just proximaPosicao && vidaMinhoca m /= Morta && m /= minhoca 
                    then True 
                    else haMinhocaNaMira resto 
            in 
                if not (ePosicaoMatrizValida proximaPosicao mapa) then False 
                else 
                    case encontraPosicaoMatriz proximaPosicao mapa of 
                        Just Terra -> False 
                        Just Pedra -> False 
                        _ -> 
                            if haMinhocaNaMira minhocas then True 
                            else inimigoNaMira proximaPosicao dir

        -- Tenta encontrar uma direção válida para tiro
        direcaoTiroBazuca :: Maybe Direcao
        direcaoTiroBazuca = find (inimigoNaMira (fromJust (posicaoMinhoca minhoca))) [Norte, Nordeste, Este, Sudeste, Sul, Oeste, Noroeste]

        -----------------------------------------------
        -- 2. ESCAVADORA CONTRA TERRA PRÓXIMA 
        -----------------------------------------------
        municoesEscavadora = encontraQuantidadeArmaMinhoca Escavadora minhoca 

        terrenoAVolta = [
            (Este, movePosicao Este (fromJust (posicaoMinhoca minhoca))), 
            (Oeste, movePosicao Oeste (fromJust (posicaoMinhoca minhoca))), 
            (Sul, movePosicao Sul (fromJust (posicaoMinhoca minhoca))), 
            (Norte, movePosicao Norte (fromJust (posicaoMinhoca minhoca)))
            ]

        eTerra :: Posicao -> Bool 
        eTerra p = encontraPosicaoMatriz p mapa == Just Terra 

        encontraPrimeiraTerra :: [(Direcao, Posicao)] -> Maybe Direcao 
        encontraPrimeiraTerra [] = Nothing 
        encontraPrimeiraTerra ((dir, p):xs) 
             | eTerra p = Just dir 
             | otherwise = encontraPrimeiraTerra xs

        furar :: Maybe Direcao
        furar = encontraPrimeiraTerra terrenoAVolta

        ---------------------------------------------------------------
        -- 3. BAZUCA CONTRA TERRA (SEGURANÇA)
        ---------------------------------------------------------------
        bazucaContraTerraSegura :: Posicao -> Direcao -> Int -> Bool 
        bazucaContraTerraSegura posAtual dir distancia = 
            let 
                proximaPosicao = movePosicao dir posAtual
            in 
                if not (ePosicaoMatrizValida proximaPosicao mapa) then False
                else 
                    case encontraPosicaoMatriz proximaPosicao mapa of 
                        Just Pedra -> False 
                        Just Terra -> distancia >= 3 -- Só dispara se a terra estiver a 3 ou mais de distância
                        _ -> bazucaContraTerraSegura proximaPosicao dir (distancia + 1)
        
        direcaoTiroTerra :: Maybe Direcao
        direcaoTiroTerra = find (\d -> bazucaContraTerraSegura (fromJust (posicaoMinhoca minhoca)) d 1) [Norte, Nordeste, Este, Sudeste, Sul, Oeste, Noroeste]

        -----------------------------------------------------------
        -- 4. MOVIMENTO ALEATÓRIO
        -----------------------------------------------------------
        movAleatorio :: Jogada
        movAleatorio = 
            let dirs = [Norte, Sul, Este, Oeste, Nordeste, Noroeste, Sudeste, Sudoeste]
            in Move (dirs !! (t `mod` 8))

            

j{-ogadaAcao :: NumMinhoca -> Minhoca -> Estado -> Int -> Jogada 
jogadaAcao i minhoca estado t =
    case posicaoMinhoca minhoca of 
        Nothing -> Move Norte 
        Just pos -> 
            let 
                mapa = mapaEstado estado 

                terraDinamite = find (terraDirecao pos mapa) [Sul, Sudoeste, Sudeste, Este]
                terraBazuca = find (terraDirecao pos mapa) [Norte, Nordeste, Noroeste, Este, Oeste]
                terraEscavavel = procuraTerraEscavavel pos estado 

                movAleatorio =
                    let dirs = [Norte, Sul, Este, Oeste, Nordeste, Noroeste, Sudeste, Sudoeste]
                    in Move (dirs !! (t `mod` 8))

        pos  = case posicaoMinhoca minhoca of 
            Just p -> p 
            Nothing -> (0,0) --tem de ter uma posicao 

        -------------------------------
        --BAZUCA CONTRA MINHOCA 
        -------------------------------

        municaoBazuca = encontraQuantidadeArmaMinhoca Bazuca minhoca 

        inimigoNaMira :: Posicao -> Direcao -> Bool 
        inimigoNaMira posicaoAtual dir = 
            let 
                proximaPosicao = movePosicao dir posicaoAtual 

                haMinhocaNaMira :: [Minhoca] -> Bool 
                haMinhocaNaMira [] = False 
                haMinhocaNaMira (m:resto) = 
                    if posicaoMinhoca m == Just proximaPosicao && vidaMinhoca m /= Morta && m /= minhoca 
                    then True 
                    else haMinhocaNaMira resto 
            in 
                if not (ePosicaoMatrizValida proximaPosicao mapa) then False 
                else 
                    case encontraPosicaoMatriz proximaPosicao mapa of 
                        Just Terra -> False 
                        Just Pedra -> False 
                        _ -> 
                            if haMinhocaNaMira minhocas then True 
                            else inimigoNaMira proximaPosicao dir

        direcaoTiro [] = Nothing 
        direcaoTiro (d:ds) = if inimigoNaMira pos d then Just d
                             else direcaoTiro ds 
        
        direcaoTiroBazuca = direcaoTiro [Norte, Nordeste, Este, Sudeste, Sul, Oeste, Noroeste]
            

                            

    

        -----------------------------------------------
        --ESCAVADORA CONTRA TERRA PRÓXIMA DE MINHOCA 
        -----------------------------------------------
        municoesEscavadora = encontraQuantidadeArmaMinhoca Escavadora minhoca 

        terrenoAVolta = [(Este, movePosicao Este pos), (Oeste, movePosicao Oeste pos), (Sul, movePosicao Sul pos), (Norte, movePosicao Norte pos)] 

        eTerra :: Posicao -> Bool 
        eTerra p = encontraPosicaoMatriz p mapa == Just Terra 

        encontraPrimeiraTerra :: [(Direcao, Posicao)] -> (Posicao -> Bool) -> Maybe Direcao 
        encontraPrimeiraTerra [] _ = Nothing 
        encontraPrimeiraTerra ((dir, p):xs) verificaTerra 
             | verificaTerra p = Just dir 
             | otherwise = encontraPrimeiraTerra xs verificaTerra

        furar = encontraPrimeiraTerra terrenoAVolta eTerra 


        ---------------------------------------------------------------
        --BAZUCA CONTRA TERRA MAIS PRÓXIMA COM DISTÂNCIA DE SEGURANÇA 
        ---------------------------------------------------------------
        bazucaContraTerraSegura :: Posicao -> Direcao -> Int -> Bool 
        bazucaContraTerraSegura posAtual dir distancia = 
            let 
                proximaPosicao = movePosicao dir posAtual
            in 
                if not (ePosicaoMatrizValida proximaPosicao mapa) then False
                else 
                    case encontraPosicaoMatriz proximaPosicao mapa of 
                        Just Pedra -> False 
                        Just Terra -> distancia >= 3 
                        _ -> bazucaContraTerraSegura proximaPosicao dir (distancia + 1)
        
        direcaoBazucaContraTerra [] = Nothing
        direcaoBazucaContraTerra (d:ds) = 
            if bazucaContraTerraSegura pos d 1 then Just d 
            else direcaoBazucaContraTerra ds 
        
        direcaoTiroTerra = direcaoBazucaContraTerra [Norte, Nordeste, Este, Sudeste, Sul, Oeste, Noroeste]


        -----------------------------------------------------------
        --MOVIMENTO INTELIGENTE QUANDO NÃO ENCONTRA ENIMIGOS E NÃO 
        -----------------------------------------------------------

    
           
    in 
        case direcaoTiroBazuca of 
            Just dir | municaoBazuca > 0 -> Dispara Bazuca dir 
            _ -> 
                case furar of 
                    Just dir | municoesEscavadora > 0 -> Dispara Escavadora dir 
                    _ -> 
                        case direcaoTiroTerra of 
                            Just dir | municaoBazuca > 0 -> Dispara Bazuca dir 
                            _ -> Move Norte --substutuir aqui pelo movimento inteligente
                municaoValida arma m = encontraQuantidadeArmaMinhoca arma m > 0
            in
    
                if municaoValida Bazuca minhoca && isJust (procuraAlvoBarril pos estado) 
                then Dispara Bazuca (fromJust (procuraAlvoBarril pos estado))

                else if municaoValida Bazuca minhoca && isJust (procuraAlvoInimigo Bazuca pos estado)
                then Dispara Bazuca (fromJust (procuraAlvoInimigo Bazuca pos estado))

                else if municaoValida Dinamite minhoca && isJust (procuraAlvoDinamite pos estado)
                then Dispara Dinamite (fromJust (procuraAlvoDinamite pos estado))

                else if municaoValida Dinamite minhoca && isJust terraDinamite
                then Dispara Dinamite (fromJust terraDinamite)

                else if municaoValida Bazuca minhoca && (encontraQuantidadeArmaMinhoca Bazuca minhoca > 1) && isJust terraBazuca
                then Dispara Bazuca (fromJust terraBazuca)

                else if municaoValida Escavadora minhoca && isJust terraEscavavel
                then Dispara Escavadora (fromJust terraEscavavel)

                else movAleatorio

procuraAlvoBarril :: Posicao -> Estado -> Maybe Direcao 
procuraAlvoBarril pos estado =
    find tiroValido [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]
    where 
        tiroValido dir = case raycastObjetos (movePosicao dir pos) dir (mapaEstado estado) (objetosEstado estado) 30 of 
                            Just (Barril posB _) -> True 
                            _ -> False 

raycastObjetos :: Posicao -> Direcao -> Mapa -> [Objeto] -> Int -> Maybe Objeto 
raycastObjetos _ _ _ _ 0 = Nothing 
raycastObjetos pos dir mapa objetos dist 
    | not (ePosicaoMatrizValida pos mapa) = Nothing 
    | not (ePosicaoMapaLivre pos mapa) = Nothing 
    | otherwise = case find (\o -> posicaoObjeto o == pos) objetos of 
                    Just obj -> Just obj 
                    Nothing -> raycastObjetos (movePosicao dir pos) dir mapa objetos (dist - 1)

posicaoObjeto :: Objeto -> Posicao
posicaoObjeto (Barril p _) = p
posicaoObjeto (Disparo p _ _ _ _) = p 

procuraAlvoInimigo :: TipoArma -> Posicao -> Estado -> Maybe Direcao
procuraAlvoInimigo _ posIni estado =
        find (inimigoDirecao posIni (mapaEstado estado) (minhocasEstado estado)) 
        [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]

inimigoDirecao :: Posicao -> Mapa -> [Minhoca] -> Direcao -> Bool 
inimigoDirecao pos mapa minhocas dir =
    movePos (movePosicao dir pos) 30 
    where 
        movePos _ 0 = False 
        movePos posAtual c 
            | not (ePosicaoMatrizValida posAtual mapa) = False 
            | not (ePosicaoMinhocaLivre posAtual minhocas) = True 
            | not (ePosicaoMapaLivre posAtual mapa) = False 
            | otherwise = movePos (movePosicao dir posAtual) (c - 1)
   
procuraAlvoDinamite :: Posicao -> Estado -> Maybe Direcao
procuraAlvoDinamite posIni estado =
        find (inimigoDirecao posIni (mapaEstado estado) (minhocasEstado estado)) 
        [Sul, Sudoeste, Sudeste, Este, Oeste]

terraDirecao :: Posicao -> Mapa -> Direcao -> Bool
terraDirecao pos mapa dir =
    let posAlvo = movePosicao dir pos 
    in encontraPosicaoMatriz posAlvo mapa == Just Terra 

procuraTerraEscavavel :: Posicao -> Estado -> Maybe Direcao
procuraTerraEscavavel pos estado =
    find (\d -> encontraPosicaoMatriz (movePosicao d pos) (mapaEstado estado) == Just Terra) [Norte, Sul, Este, Oeste]

-}


