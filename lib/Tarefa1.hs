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
<<<<<<< HEAD
import Tarefa0_2025
import Tarefa0_geral
import Labs2025 (TipoArma(Dinamite, Bazuca), Objeto (Barril), Ticks)
import Data.Bool (Bool (True, False))
import Data.Maybe (Maybe (Nothing))


-- | Função principal que valida o estado completo
=======
import Tarefa0_2025 (eTerrenoOpaco)

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.



-------------------------------------------------
--FUNÇÃO PRINCIPAL 
-------------------------------------------------

>>>>>>> e0b8d848cf2f2931862f5c8a88d3977fa039efd3
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa

-- Mapa --
--1.

<<<<<<< HEAD
=======


-------------------------------------------------
--VALIDAÇÃO MAPA
-------------------------------------------------
>>>>>>> e0b8d848cf2f2931862f5c8a88d3977fa039efd3
mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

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






    












-------------------------------------------------
--VALIDAÇÃO OBJETOS 
-------------------------------------------------

{-disparoValido :: Objeto -> Estado -> Bool
disparoValido (Disparo pos dir tipo tempo dono) e = 
-}


-- (a)
posValida :: (Int, Int) -> Matriz Terreno -> Bool
posValida (l, c) mapa = ePosicaoMatrizValida (l, c) mapa && not(eTerrenoOpacoNoMapa (l, c) mapa)
                                                    
                                                   

eTerrenoOpacoNoMapa :: Posicao -> Mapa -> Bool                            --criar esta função pois a eTerrenoOpaco só recebe Terreno e nós queremos que receba uma posição no mapa e verifique se está lá um terreno opaco
eTerrenoOpacoNoMapa (l, c) mapa = 
    case encontraPosicaoMatriz (l, c) mapa of
        Just t -> eTerrenoOpaco t                                        --devolve Just t se encontrar um terreno t nessa posição e passa a verificar se é opaco ou não 
        Nothing -> False                                                 -- devolve Nothing se a posição for inválida, fora do mapa 




--(a) i
direcaoAnterior :: Direcao -> Direcao 
direcaoAnterior Norte = Sul 
direcaoAnterior Sul = Norte 
direcaoAnterior Este = Oeste
direcaoAnterior Oeste = Este
direcaoAnterior Nordeste = Sudoeste
direcaoAnterior Sudoeste = Nordeste
direcaoAnterior Sudeste = Noroeste
direcaoAnterior Noroeste = Sudeste

posAnterior :: Direcao -> Posicao -> Posicao
posAnterior dir (l, c) = movePosicao (direcaoAnterior dir) (l, c)

disparoBazuca :: TipoArma -> Posicao -> Direcao -> Mapa -> Bool 
disparoBazuca arma (l, c) dir mapa = 
                                             arma == Bazuca && 
                                             ePosicaoMatrizValida (l, c) mapa && 
                                             ePosicaoMatrizValida posAnt mapa &&
                                             eTerrenoOpacoNoMapa (l, c) mapa &&
                                             not(eTerrenoOpacoNoMapa posAnt mapa)
 where 
    posAnt = posAnterior dir (l, c) 
 








