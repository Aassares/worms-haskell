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
    eObjetosValidos objetos mapa

-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.
--a)

eObjetosValidos :: [Objetos] -> Mapa -> Bool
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





-------------------------------------------------
--VALIDAÇÃO OBJETOS 
-------------------------------------------------






objetoValido :: Objeto -> Estado -> Bool
objetoValido obj@(Barril {}) e = barrilValido obj e
objetoValido obj@(Disparo {}) e = disparoValido obj e




disparoValido :: Objeto -> Estado -> Bool
disparoValido (Disparo pos dir arma tempo dono) e = 
    posValida arma dir pos (mapaEstado e) &&
    armaValida arma &&
    tempoValido arma tempo && 
    donoValido dono e &&
    not (minhocaTemDisparo arma dono (objetosEstado e))
disparoValido _ _ = False 



-- (a)


posValida :: TipoArma -> Direcao -> Posicao -> Matriz Terreno -> Bool
posValida arma dir (l, c) mapa = 
    ePosicaoMatrizValida (l, c) mapa && 
    (not(eTerrenoOpacoNoMapa (l, c) mapa)
     || disparoBazuca arma (l ,c) dir mapa)
                                            
                                                   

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


-- (b)

barrilValido :: Objeto -> Estado -> Bool 
barrilValido (Barril pos _) e = ePosicaoMatrizValida pos (mapaEstado e) &&
                                not (eTerrenoOpacoNoMapa pos (mapaEstado e)) &&
                                ePosicaoMinhocaLivre pos (minhocasEstado e) &&
                                ePosicaoBarrilLivre pos (objetosEstado e)
barrilValido _ _ = False 


posicaoLivre :: TipoArma -> Posicao -> Estado -> Bool
posicaoLivre Mina p estado = ePosicaoBarrilLivre p (objetosEstado estado)         -- (ii)
posicaoLivre Dinamite p estado = ePosicaoBarrilLivre p (objetosEstado estado)     -- (ii)
posicaoLivre _ _ _ = True                     -- (iii) qualquer objeto não requer validação adicional 

-- (c)
-- (i)
armaValida Jetpack = False       
armaValida Escavadora = False 
armaValida _ = True 


-- (ii)

tempoValido :: TipoArma -> Maybe Ticks -> Bool
tempoValido Bazuca Nothing = True                -- a bauca nunca tem um tempo associado 
tempoValido Mina Nothing = True                  --uma mina pode ser colocado e posta a explodir logo, sem tempo definido
tempoValido Mina (Just t) = t >= 0 && t <= 2   
tempoValido Dinamite (Just t) = t >= 0 && t <= 4
tempoValido _ Nothing = True 
tempoValido _ _ = False 


-- (iii)

donoValido n e = eIndiceListaValido n (minhocasEstado e) &&
                 (vidaMinhoca (minhocasEstado e !! n) /= Morta)






------------------------------------------------------
--VALIDAÇÃO MINHOCA
------------------------------------------------------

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



