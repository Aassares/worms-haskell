{-# OPTIONS_GHC -Wno-incomplete-patterns #-}
{-# OPTIONS_GHC -Wno-unused-local-binds #-}
{-|
Module      : Tarefa2
Description : Efetuar jogadas.

Módulo para a realização da Tarefa 2 de LI1\/LP1 em 2025\/26.
-}
module Tarefa2 where

import Labs2025
import Tarefa0_2025
import Labs2025 (Minhoca (posicaoMinhoca, Minhoca, vidaMinhoca), Jogada (Move), Estado (minhocasEstado), Terreno (Ar))
import Data.Bool (Bool)
import Tarefa0_2025 (ePosicaoEstadoLivre)
import Tarefa0_geral (movePosicao, Direcao, Posicao)
import Data.Maybe (Maybe(Nothing))


-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca na lista de minhocas, uma jogada, um estado e retorna um novo estado em que essa minhoca efetuou essa jogada.
efetuaJogada :: NumMinhoca -> Jogada -> Estado -> Estado
efetuaJogada n j e =
    case encontraIndiceLista n (minhocasEstado e) of 

        Nothing -> e

        Just minhoca -> 
            let 
                minhocas = minhocasEstado e
                
                atualizarMinhoca = case j of 
                    Move d -> movimentarMinhoca minhoca d e
                
                novasMinhocas = atualizaIndiceLista n minhoca minhocas 
            in 
                e {minhocasEstado = novasMinhocas}

-- Funções auxiliares

minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Ar && posinfLivre
     where
        mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        posinfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado      


minhocaNaAgua :: Minhoca -> Estado -> Bool
minhocaNaAgua minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Agua && posinfLivre
     where
        mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        posinfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado

minhocaNoChao :: Posicao -> Estado -> Bool
minhocaNoChao posicao estado =
    let 
        posinf = movePosicao Sul posicao
    in
        not (ePosicaoEstadoLivre posinf estado)

minhocaViva :: Minhoca -> Bool                                              
minhocaViva minhoca = case vidaMinhoca minhoca of
        Viva _ -> True
        Morta -> False

morreMinhoca :: Minhoca -> Minhoca
morreMinhoca minhoca = minhoca {vidaMinhoca = Morta, posicaoMinhoca = Nothing}

mantemPosicao :: Minhoca -> Posicao -> Minhoca
mantemPosicao minhoca novaPos = minhoca {vidaMinhoca = Morta, posicaoMinhoca = Just novaPos}


--1)


movimentarMinhoca :: Minhoca -> Direcao -> Estado -> Minhoca
movimentarMinhoca minhoca direcao estado =
    if not (minhocaViva minhoca ) then
        minhoca 
    else 
        case posicaoMinhoca minhoca of 
            Nothing -> minhoca 
            Just pos -> 

                if minhocaNoAr minhoca estado then
                    minhoca
                else
                    let 

                        novaPosicao = movePosicao direcao pos
                        noChao = minhocaNoChao pos estado
                
                    in 
                        if not (ePosicaoMatrizValida novaPosicao (mapaEstado estado)) then
                            morreMinhoca minhoca
                        
                        else if encontraPosicaoMatriz novaPosicao (mapaEstado estado) == Just Agua then
                            mantemPosicao minhoca novaPosicao


                        else if ePosicaoEstadoLivre novaPosicao estado then
                                
                            if direcao `elem` [Norte, Nordeste, Noroeste] && not noChao then
                                minhoca
                            else 
                                minhoca {posicaoMinhoca = Just novaPosicao}
                        else 
                            minhoca



