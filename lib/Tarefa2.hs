{-|
Module      : Tarefa2
Description : Efetuar jogadas.

Módulo para a realização da Tarefa 2 de LI1\/LP1 em 2025\/26.
-}
module Tarefa2 where

import Labs2025
import Tarefa0_2025
import Labs2025 (Minhoca)
import Data.Bool (Bool)

-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca na lista de minhocas, uma jogada, um estado e retorna um novo estado em que essa minhoca efetuou essa jogada.
efetuaJogada :: NumMinhoca -> Jogada -> Estado -> Estado
efetuaJogada n j e = undefined

-- Auxiliares

minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Ar && posInfLivre
     where
        mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        posInfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado      


minhocaNaAgua :: Minhoca -> Estado -> Bool
minhocaNaAgua minhoca e = case posicaoMinhoca minhoca of
    Nothing -> False
    Just (l, c) -> terrenoAtual == Just Agua
     where
        mapa = mapaEstado e
        terrenoAtual = encontraPosicaoMatriz (l, c) mapa

--1)

minhocaViva :: Minhoca -> Bool                                              
minhocaViva minhoca = case vidaMinhoca minhoca of
        Viva _ -> True
        Morta -> False

movimentoValido :: Minhoca -> Bool                                         
movimentoValido minhoca
    | minhocaViva minhoca = True
    | otherwise = False

posicaoMovimentoValido :: Minhoca -> Estado -> Bool
posicaoMovimentoValido minhoca estado
    | ePosicaoEstadoLivre (movePosicao direcao (posicaoMinhoca minhoca)) = True 
    | otherwise = False













morreNaAgua :: Minhoca -> Posicao -> Minhoca
morreNaAgua (Minhoca p vida j e b m d) pos =
    Minhoca (Just pos) Morta j e b m d


subida :: Direcao -> Bool
subida x = x `elem` [Norte, Nordeste, Noroeste]


atualizarEstadoMinhoca :: NumMinhoca -> Minhoca -> Estado -> Estado
atualizarEstadoMinhoca n minhoca (Estado mapa objs minhocas) =
    Estado mapa objs (atualizaIndiceLista n minhoca minhocas)


moverMinhoca :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
moverMinhoca n (Minhoca p vida j es b m d) novaPos = atualizarEstadoMinhoca n (Minhoca (Just novaPos) vida j es b m d)
