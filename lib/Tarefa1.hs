{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Replace case with maybe" #-}
{-# HLINT ignore "Replace case with fromMaybe" #-}
{-# HLINT ignore "Use notElem" #-}

{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1/LP1 em 2025/26.
-}
module Tarefa1 where

import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Data.Bool (Bool)

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetosValidos 

-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

eObjetosValidos :: [Objetos] -> Mapa -> Bool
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

tempoDisparo :: TipoArma -> Maybe Ticks -> Bool
tempoDisparo Bazuca Nothing = True 
tempoDisparo Bazuca (Just _) = False 
tempoDisparo Mina Nothing = True
tempoDisparo Mina (Just t) = t >= 0 && t <= 2
tempoDisparo Dinamite Nothing = False 
tempoDisparo Dinamite (Just t) = t >= 0 && t <= 4
tempoDisparo _ _ = False


--3.











