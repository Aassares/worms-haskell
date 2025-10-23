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
import Tarefa0_geral (Posicao)
import Labs2025 (Objeto (Barril, Disparo), Estado (objetosEstado, minhocasEstado, Estado), TipoArma)
import Data.Bool (Bool (True))
import Tarefa0_2025 (ePosicaoBarrilLivre, ePosicaoMinhocaLivre)
import GHC.ExecutionStack (Location(objectName))

-- | Função principal que valida o estado completo
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetoValido objetos mapa &&
    ePosObjetoValido objetos (Estado mapa objetos minhocas)

-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

eObjetoValido :: [Objeto] -> Mapa -> Bool
eObjetoValido [] _ = True
eObjetoValido (obj:objs) mapa = objetoValido obj mapa && eObjetoValido objs mapa

objetoValido :: Objeto -> Mapa -> Bool
objetoValido (Barril pos _) mapa = ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa
objetoValido (Disparo pos dir tipo _ _) mapa =
    let posAnterior = movePosicao (opostaDirecao dir) pos                                    
    in case tipo of
        Bazuca -> ePosicaoMatrizValida pos mapa &&
                  (ePosicaoMapaLivre pos mapa || ePosicaoMapaLivre posAnterior mapa)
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

ePosObjetoValido :: [Objeto] -> Estado -> Bool
ePosObjetoValido [] _ = True
ePosObjetoValido (obj:objs) estado =
    case obj of
        Barril pos _ -> ePosicaoBarrilLivre pos (objetosEstado estado) && ePosicaoMinhocaLivre pos (minhocasEstado estado) 
        Disparo pos _ tipo _ _ 
            | tipo == Mina || tipo == Dinamite -> ePosicaoBarrilLivre pos (objetosEstado estado)                                       
        _ -> ePosObjetoValido objs estado

--c)















