{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use notElem" #-}
{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1\/LP1 em 2025\/26.
-}
module Tarefa1 where

import Labs2025
import Tarefa0_2025

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetosValidos objetos mapa &&
    ePosicoesObjetosValidas objetos mapa 
    
    


-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

eObjetosValidos :: [Objeto] -> Mapa -> Bool
eObjetosValidos [] _ = False
eObjetosValidos (x:xs) mapa = objetoValido x mapa && eObjetosValidos xs mapa

objetoValido :: Objeto -> Mapa -> Bool
objetoValido (Barril pos _) mapa = ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa
objetoValido (Disparo pos dir tipo _ _) mapa =
    let posAnterior = movePosicao (opostaDirecao dir) pos
    in case tipo of
        Bazuca -> ePosicaoMatrizValida pos mapa && (ePosicaoMapaLivre pos mapa || ePosicaoMapaLivre posAnterior mapa)
        _ -> ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa

opostaDirecao :: Direcao -> Direcao
opostaDirecao Norte = Sul
opostaDirecao Nordeste = Sudoeste
opostaDirecao Este = Oeste
opostaDirecao Sudeste = Noroeste
opostaDirecao Sul = Norte
opostaDirecao Sudoeste = Nordeste
opostaDirecao Oeste = Este
opostaDirecao Noroeste = Sudeste


--b)


ePosicoesObjetosValidas :: [Objeto] -> Mapa -> Bool 
ePosicoesObjetosValidas [] _ = False 
ePosicoesObjetosValidas (x:xs) mapa = objetoValido x mapa && ePosicoesObjetosValidas xs mapa 

posObjetoValido :: Objeto -> Estado -> Bool
posObjetoValido (Barril pos _) estado = ePosicaoBarrilLivre pos (objetosEstado estado) && ePosicaoMinhocaLivre pos (minhocasEstado estado)
posObjetoValido (Disparo pos _ tipo _ _) estado =
    case tipo of 
        Mina -> ePosicaoBarrilLivre pos (objetosEstado estado)
        Dinamite -> ePosicaoBarrilLivre pos (objetosEstado estado)
        _ -> True


--c)

configDisparo :: Objeto -> Bool
configDisparo (Barril _ _) = True
configDisparo (Disparo _ _ tipo _ _) = not (tipo `elem` [Jetpack, Escavadora])

tempoDisparoValido :: TipoArma -> Maybe Ticks -> Bool
tempoDisparoValido Bazuca Nothing = True 
tempoDisparoValido Bazuca (Just _) = False 
tempoDisparoValido Mina Nothing = True
tempoDisparoValido Mina (Just t) = t >= 0 && t <= 2
tempoDisparoValido Dinamite Nothing = False 
tempoDisparoValido Dinamite (Just t) = t >= 0 && t <= 4
tempoDisparoValido _ _ = False

donoValido :: Int -> Estado -> Bool
donoValido n e = eIndiceListaValido n (minhocasEstado e) &&
                 (vidaMinhoca (minhocasEstado e !! n) /= Morta)


------------------------------------------------------
--VALIDAÇÃO MINHOCA
------------------------------------------------------


eMinhocasValida :: [Minhoca] -> Mapa ->  Bool 
eMinhocasValida [] _ = True 
eMinhocasValida (x:xs) mapa = minhocaValida x mapa && eMinhocasValida xs mapa 



minhocaValida :: Minhoca -> Estado -> Bool
minhocaValida minhoca e = posicaoValidaMinhoca &&
                          vidaValidaMinhoca &&
                          municoesValidasMinhoca

 where
    mapa = mapaEstado e
    pos = posicaoMinhoca minhoca
    vida = vidaMinhoca minhoca


-- (a, b)

    posicaoValidaMinhoca = case pos of
       Nothing -> True
       Just p -> ePosicaoMatrizValida p mapa &&
                 ePosicaoMapaLivre p mapa &&
                 ePosicaoMinhocaLivre p (minhocasEstado e) &&
                 ePosicaoBarrilLivre p (objetosEstado e)


-- (c, d)

    terrenoAgua :: Posicao -> Mapa -> Bool
    terrenoAgua (l, c) mapa = case encontraPosicaoMatriz (l, c) mapa of
       Just Agua -> True
       _  -> False


    vidaValidaMinhoca = case (pos, vida) of
       (Nothing, Morta) -> True                    --aqui a minhoca não se encontra em nenhuma posiçao, logo está morta
       (Just p, Morta) -> terrenoAgua p mapa  --aqui a minhoca encontra-se num terreno agua 
       (_, Viva v) -> v >= 0 && v <= 100            --aqui a minhoca está viva, logo tem de ter vida entre 0 e 100

-- (e)

    municoesValidasMinhoca = jetpackMinhoca minhoca >= 0 &&
                             escavadoraMinhoca minhoca >= 0 &&
                             bazucaMinhoca minhoca >= 0 &&
                             minaMinhoca minhoca >= 0 &&
                             dinamiteMinhoca minhoca >= 0



