{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Replace case with maybe" #-}
{-# HLINT ignore "Replace case with fromMaybe" #-}

{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1/LP1 em 2025/26.
-}
module Tarefa1 where

import Labs2025
import Tarefa0_2025
import Tarefa0_geral

-- | Função principal que valida o estado completo
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    posObjetoValida objetos mapa

-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

posObjetoValida :: [Objeto] -> Mapa -> Bool
posObjetoValida [] _ = True
posObjetoValida (obj:objs) mapa = objetoValido obj mapa && posObjetoValida objs mapa

objetoValido :: Objeto -> Mapa -> Bool
objetoValido (Barril pos _) mapa = ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa
objetoValido (Disparo pos dir tipo _ _) mapa =
    let posAnterior = movePosicao (opostaDirecao dir) pos                                         -- Retorna a posição anterior do disparo                                              
    in case tipo of
        Bazuca -> ePosicaoMatrizValida pos mapa && 
                  (not (eTerrenoOpaco (getTerreno pos mapa)) || not (eTerrenoOpaco (getTerreno posAnterior mapa)))     
        _ -> ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa

getTerreno :: Posicao -> Mapa -> Terreno          -- Retorna o terreno da posição atual
getTerreno pos mapa =
    case encontraPosicaoMatriz pos mapa of
        Just terreno -> terreno
        Nothing -> Ar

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












