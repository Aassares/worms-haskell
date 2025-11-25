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

jogadaAcao :: NumMinhoca -> Minhoca -> Estado -> Int -> Jogada 
jogadaAcao _ minhoca estado seed =
    case posicaoMinhoca minhoca of 
        Nothing -> Move Norte 
        Just pos -> 
            let 
                mapa = mapaEstado estado 

                alvoBarril = procuraAlvoBarril pos estado
                alvoInimigo = procuraAlvoInimigo Bazuca pos estado 
                alvoDinamite = procuraAlvoDinamite pos estado 

                terraDinamite = find (terraDirecao pos mapa) [Sul, Sudoeste, Sudeste, Este]
                terraBazuca = find (terraDirecao pos mapa) [Norte, Nordeste, Noroeste, Este, Oeste]
                terraEscavavel = procuraTerraEscavavel pos estado 

                movAleatorio =
                    let dirs = [Norte, Sul, Este, Oeste, Nordeste, Noroeste, Sudeste, Sudoeste]
                    in Move (dirs !! (seed `mod` 8))

                municaoValida :: TipoArma -> Minhoca -> Bool
                municaoValida arma m = encontraQuantidadeArmaMinhoca arma m > 0
            in
    
                if municaoValida Bazuca minhoca && isJust alvoBarril 
                then Dispara Bazuca (fromJust alvoBarril)

                else if municaoValida Bazuca minhoca && isJust alvoInimigo
                then Dispara Bazuca (fromJust alvoInimigo)

                else if municaoValida Dinamite minhoca && isJust alvoDinamite
                then Dispara Dinamite (fromJust alvoDinamite)

                else if municaoValida Dinamite minhoca && isJust terraDinamite
                then Dispara Dinamite (fromJust terraDinamite)

                else if municaoValida Bazuca minhoca && (encontraQuantidadeArmaMinhoca Bazuca minhoca > 1) && isJust terraBazuca
                then Dispara Bazuca (fromJust terraBazuca)

                else if municaoValida Escavadora minhoca && isJust terraEscavavel
                then Dispara Escavadora (fromJust terraEscavavel)

                else movAleatorio

procuraAlvoBarril :: Posicao -> Estado -> Maybe Direcao 
procuraAlvoBarril posIni estado =
    find tiroValido [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]
    where 
        mapa = mapaEstado estado 
        objetos = objetosEstado estado 
        
        tiroValido :: Direcao -> Bool 
        tiroValido dir = case raycastObjetos (movePosicao dir posIni) dir mapa objetos 30 of 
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
inimigoDirecao posIni mapa minhocas dir =
    move (movePosicao dir posIni) 30 
    where 
        move _ 0 = False 
        move posAtual c 
            | not (ePosicaoMatrizValida posAtual mapa) = False 
            | not (ePosicaoMinhocaLivre posAtual minhocas) = True 
            | not (ePosicaoMapaLivre posAtual mapa) = False 
            | otherwise = move (movePosicao dir posAtual) (c - 1)
   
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











{--
escolheJogada :: Minhoca -> Estado -> Jogada 
escolheJogada minhoca estado = 
    let 
        mapa = mapaEstado estado 
        minhocas = minhocasEstado estado 

        pos = case posicaoMinhoca minhoca of 
            Just p -> p 
            Nothing -> (0,0) --tem de ter uma posicao 


        -------------------------------
        --BAZUCA CONTRA MINHOCA 
        -------------------------------

        municaoBazuca = encontraQuantidadeArmaMinhoca Bazuca minhoca 

        inimigoNaMira :: Posicao -> Direcao -> [Minhoca] -> Bool 
        inimigoNaMira (l, c) dir (vidaMinhoca m, posicaoMinhoca m) = 
            let 
                alvoValido m = case (vidaMinhoca m, posicaoMinhoca m) of 
                    (Viva _, Just (l, c)) -> 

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
    
           
    in 
        case furar of 
            Just dir | municoesEscavadora > 0 -> Dispara Escavadora dir 

            _ -> Move Este 

{-  
    let 
        minhocas = minhocasEstado e 
        totalMinhocas = length minhocas

    in  if totalMinhocas == 0 then (0, Move Este)
        else 
            let 
                indiceMinhoca = t `mod` totalMinhocas
            in case (encontraIndiceLista indiceMinhoca minhocas) of 

                Nothing -> (indiceMinhoca, Move Este)
                Just minhocaExiste -> 
                    if not (minhocaValida minhocaExiste e) then (indiceMinhoca, Move Este)
                    else 
                        let 
                            jogadaDisparoBazuca = if (encontraQuantidadeArmaMinhoca Bazuca minhocaExiste > 0) then Dispara Bazuca Este
                            else Move Este
                        in (indiceMinhoca, jogadaDisparoBazuca )


terraMaisProxima :: Posicao -> Mapa -> Maybe Posicao 
terraMaisProxima p mapa = 
    let 
        posicoesVizinhas pos = [move dir pos | dir <- [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]]
        calculaPosicao :: Mapa -> [Posicao] -> [Posicao] -> Maybe Posicao 
        calculaPosicao mapa [] posicoesVerificadas = Nothing
        calculaPosicao mapa [p:resto] posicoesVerificadas = 
            case encontraPosicaoMatriz p mapa of 
                Just Terra -> Just p 
                Just Ar -> 
-}

{-jogadaTatica t e = (i, jogada)
    where 
        listaMinhocas = minhocasEstado e 
        nMinhocas = lenght listaMinhocas
        i = t `mod` nMinhocas
        minhocaAtual = listaMinhocas !! i  -- Garante jogadas com todas as minhocas.

        jogada = case posicaoMinhoca minhocaAtual of 
            Nothing -> Move Norte  -- Se a minhoca está morta gasta a jogada (não faz nada).
            Just pos -> 
-}
--}
