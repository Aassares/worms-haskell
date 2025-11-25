{-|
Module      : Tarefa4
Description : Implementar uma tática de jogo.

Módulo para a realização da Tarefa 4 de LI1\/LP1 em 2025\/26.
-}
module Tarefa4 where

import Data.Either

import Labs2025
import Tarefa2
import Tarefa3
import Tarefa0_2025 (encontraQuantidadeArmaMinhoca)
import Tarefa1 (minhocaValida)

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
        indicesDasMinhocas = zip [0..] minhocas 

        indiceVivo :: (Int, Minhoca) -> Bool 
        indiceVivo (_, m) = case vidaMinhoca m of 
            Viva _ -> True
            Morta -> False 
           
        listaVivas = filter indiceVivo indicesDasMinhocas
        minhocasVivas = length listaVivas

    in 
        if minhocasVivas == 0 then (0, Move Norte) --jogada random 
        else 
            let 
                indiceMInhocasVivas = encontraIndiceLista (t `mod` minhocasVivas) listaVivas
            in 
                case indiceMInhocasVivas of 
                    Just (i, m) -> (i, Move Norte)
                    Nothing -> (0, Move Norte )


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

