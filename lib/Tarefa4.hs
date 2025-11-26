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
import Tarefa1
import Tarefa2
import Tarefa3

import Data.Maybe (isJust, fromJust, mapMaybe, Maybe (Nothing)) 
import Data.List (find)
import Tarefa0_geral (Posicao)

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
jogadaAcao i minhoca estado t =
    case posicaoMinhoca minhoca of 
        Nothing -> Move Norte 
        Just pos ->
            let tentativas = [
                    tentaBazucaBarril pos minhoca estado,
                    tentaBazucaInimigo pos minhoca estado,
                    tentaDinamiteInimigo pos minhoca estado,
                    tentaDinamiteTerreno pos minhoca estado,
                    tentaBazucaEscavar pos minhoca estado,
                    tentaEscavadora pos minhoca estado,
                    mataMinhocas pos estado, 
                    Just (movimentoAleatorio t)
                    ]
            in efetuaJogadas tentativas 

efetuaJogadas :: [Maybe Jogada] -> Jogada
efetuaJogadas [] = Move Norte 
efetuaJogadas (Just jogada:_) = jogada 
efetuaJogadas (Nothing:t) = efetuaJogadas t 

mataMinhocas :: Posicao -> Estado -> Maybe Jogada
mataMinhocas (l, c) estado =
    let 
        mapa = mapaEstado estado
        (linhas, colunas) = dimensaoMatriz mapa
        direcoes = [Norte, Sul, Este, Oeste, Nordeste, Noroeste, Sudeste, Sudoeste]
        
        morta :: Direcao -> Bool
        morta dir = 
            let novaPos = movePosicao dir (l, c)
            in not (ePosicaoMatrizValida novaPos mapa) || encontraPosicaoMatriz novaPos mapa == Just Agua 

        direcaoParaBorda :: Direcao
        direcaoParaBorda = 
            let dists = [ (l, Norte),             
                          ((linhas - 1) - l, Sul),    
                          (c, Oeste),                
                          ((colunas - 1) - c, Este) ] 
                (_, melhorDir) = minimum dists
            in melhorDir

        caminhoLivre :: Direcao -> Bool
        caminhoLivre dir = 
            let pos = movePosicao dir (l, c)
            in encontraPosicaoMatriz pos mapa /= Just Terra && 
               encontraPosicaoMatriz pos mapa /= Just Pedra

    in
        case find morta direcoes of
            Just dir -> Just (Move dir)
            Nothing -> 
                if caminhoLivre direcaoParaBorda 
                then Just (Move direcaoParaBorda)
                else Nothing

tentaBazucaBarril :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaBazucaBarril pos minhoca estado 
    | municaoValida Bazuca minhoca =
        case procuraAlvoBarril pos estado of 
            Just dir -> Just (Dispara Bazuca dir)
            Nothing -> Nothing
    | otherwise = Nothing

tentaBazucaInimigo :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaBazucaInimigo pos minhoca estado 
    | municaoValida Bazuca minhoca =
        case procuraAlvoInimigo pos estado of 
            Just dir -> Just (Dispara Bazuca dir)
            Nothing -> Nothing
    | otherwise = Nothing

tentaDinamiteInimigo :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaDinamiteInimigo pos minhoca estado 
    | municaoValida Dinamite minhoca =
        case procuraAlvoDinamite pos estado of 
            Just dir -> Just (Dispara Dinamite dir)
            Nothing -> Nothing
    | otherwise = Nothing

tentaDinamiteTerreno :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaDinamiteTerreno pos minhoca estado 
    | municaoValida Dinamite minhoca =
        case find (terraDirecao pos (mapaEstado estado)) 
        [Sul, Sudoeste, Sudeste, Este, Oeste] of 
            Just dir -> Just (Dispara Dinamite dir)
            Nothing -> Nothing
    | otherwise = Nothing

tentaBazucaEscavar :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaBazucaEscavar pos minhoca estado 
    | encontraQuantidadeArmaMinhoca Bazuca minhoca > 1 =
        case find (terraDirecao pos (mapaEstado estado)) 
        [Norte, Nordeste, Noroeste, Este, Oeste] of 
            Just dir -> Just (Dispara Bazuca dir)
            Nothing -> Nothing
    | otherwise = Nothing

tentaEscavadora :: Posicao -> Minhoca -> Estado -> Maybe Jogada 
tentaEscavadora pos minhoca estado 
    | municaoValida Escavadora minhoca =
        case procuraTerraEscavavel pos estado of 
            Just dir -> Just (Dispara Escavadora dir)
            Nothing -> Nothing
    | otherwise = Nothing

municaoValida :: TipoArma -> Minhoca -> Bool
municaoValida arma minhoca = encontraQuantidadeArmaMinhoca arma minhoca > 0 

movimentoAleatorio :: Int -> Jogada 
movimentoAleatorio t = Move ([Norte, Sul, Este, Oeste, Nordeste, Noroeste, Sudeste, Sudoeste] !! (t `mod` 8))

procuraAlvoBarril :: Posicao -> Estado -> Maybe Direcao 
procuraAlvoBarril pos estado =
    find tiroValido 
    [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]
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

procuraAlvoInimigo :: Posicao -> Estado -> Maybe Direcao
procuraAlvoInimigo posIni estado =
        find (inimigoDirecao posIni (mapaEstado estado) (minhocasEstado estado)) 
        [Norte, Nordeste, Este, Sudeste, Sul, Sudoeste, Oeste, Noroeste]

inimigoDirecao :: Posicao -> Mapa -> [Minhoca] -> Direcao -> Bool 
inimigoDirecao pos mapa minhocas dir =
    movePos (movePosicao dir pos) 30 
    where 
        movePos posAtual 0 = False 
        movePos posAtual cooldown
            | not (ePosicaoMatrizValida posAtual mapa) = False 
            | not (ePosicaoMinhocaLivre posAtual minhocas) = True 
            | not (ePosicaoMapaLivre posAtual mapa) = False 
            | otherwise = movePos (movePosicao dir posAtual) (cooldown - 1)
   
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
    find (\d -> encontraPosicaoMatriz (movePosicao d pos) (mapaEstado estado) == Just Terra) 
    [Norte, Sul, Este, Oeste]


