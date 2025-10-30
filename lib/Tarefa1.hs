{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use notElem" #-}
{-# HLINT ignore "Eta reduce" #-}
{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1\/LP1 em 2025\/26.
-}
module Tarefa1 where
import Labs2025
import Tarefa0_2025
import Labs2025 (Objeto (Disparo, Barril), Estado (Estado, objetosEstado, minhocasEstado), NumMinhoca, Minhoca, TipoArma)
import Data.Bool (Bool (True))
import Tarefa0_geral (eIndiceListaValido)
import Tarefa0_2025 (ePosicaoDisparoLivre)

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetosValidos objetos mapa && 
    ePosObjetoValido objetos (Estado mapa objetos minhocas) &&
    eDisparosValidos objetos minhocas &&
    eMinhocasValidas minhocas (Estado mapa objetos minhocas)

-- Mapa --
--1.

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

-- Objetos -- 
--2.

--a)

eObjetosValidos :: [Objeto] -> Mapa -> Bool
eObjetosValidos [] _ = True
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

ePosObjetoValido :: [Objeto] -> Estado -> Bool
ePosObjetoValido [] _ = True
ePosObjetoValido (x:xs) estado = posObjetoValido x estado && ePosObjetoValido xs estado

posObjetoValido :: Objeto -> Estado -> Bool
posObjetoValido (Barril pos _) estado = ePosicaoBarrilLivre pos (objetosEstado estado) && ePosicaoMinhocaLivre pos (minhocasEstado estado) && ePosicaoDisparoLivre pos (objetosEstado estado)
posObjetoValido (Disparo pos _ tipo _ _) estado =
    case tipo of 
        Mina -> ePosicaoBarrilLivre pos (objetosEstado estado)
        Dinamite -> ePosicaoBarrilLivre pos (objetosEstado estado)
        _ -> True


--c) 

eDisparosValidos :: [Objeto] -> [Minhoca] -> Bool
eDisparosValidos objetos minhocas = disparosUnicos objetos && objetosIndValidos minhocas objetos

objetosIndValidos :: [Minhoca] -> [Objeto] -> Bool
objetosIndValidos minhocas (x:xs) 
    | validaDisparoIndividual minhocas x = objetosIndValidos minhocas xs 
    | otherwise = False

configDisparo :: Objeto -> Bool
configDisparo (Barril _ _) = True
configDisparo (Disparo _ _ tipo _ _) = not (tipo `elem` [Jetpack, Escavadora])

tempDisparo :: TipoArma -> Maybe Ticks -> Bool
tempDisparo Bazuca Nothing = True 
tempDisparo Bazuca (Just _) = False 
tempDisparo Mina Nothing = True
tempDisparo Mina (Just t) = t >= 0 && t <= 2
tempDisparo Dinamite (Just t) = t >= 0 && t <= 4
tempDisparo Dinamite Nothing = False 
tempDisparo _ _ = False

donoDisparoValido :: NumMinhoca -> [Minhoca] -> Bool
donoDisparoValido n minhocas = eIndiceListaValido n minhocas

paresUnicos :: Eq a => [a] -> Bool
paresUnicos [] = True
paresUnicos (x:xs) = not (x `elem` xs) && paresUnicos xs

donDisparo :: [Objeto] -> [(NumMinhoca, TipoArma)]
donDisparo [] = []
donDisparo (Barril _ _ :xs) = donDisparo xs
donDisparo (Disparo _ _ tipo _ dono:xs) = (dono, tipo) : donDisparo xs

disparosUnicos :: [Objeto] -> Bool
disparosUnicos objetos = paresUnicos (donDisparo objetos)

validaDisparoIndividual :: [Minhoca] -> Objeto -> Bool
validaDisparoIndividual _ (Barril _ _ ) = True 
validaDisparoIndividual minhocas d@(Disparo _ _ tipo tempo dono) = configDisparo d && tempDisparo tipo tempo && donoDisparoValido dono minhocas 


--3.

eMinhocasValidas :: [Minhoca] -> Estado -> Bool
eMinhocasValidas [] _ = True 
eMinhocasValidas (x:xs) estado = minhocaValida x estado && eMinhocasValidas xs estado

minhocaValida :: Minhoca -> Estado -> Bool
minhocaValida minhoca estado = posicaoValidaMinhoca && vidaValidaMinhoca && municoesValidasMinhoca

 where
    mapa = mapaEstado estado
    pos = posicaoMinhoca minhoca
    vida = vidaMinhoca minhoca
    objetos = objetosEstado estado
    minhocas = minhocasEstado estado

    posicaoValidaMinhoca = case pos of
       Nothing -> True
       Just p -> ePosicaoMatrizValida p mapa && ePosicaoMapaLivre p mapa && ePosicaoMinhocaLivre p minhocas && ePosicaoBarrilLivre p objetos && ePosicaoDisparoLivre p objetos

    terrenoAgua :: Posicao -> Mapa -> Bool
    terrenoAgua (l, c) mapa = case encontraPosicaoMatriz (l, c) mapa of
       Just Agua -> True
       _  -> False

    vidaValidaMinhoca = case (pos, vida) of
       (Nothing, Morta) -> True                  
       (Just p, Morta) -> terrenoAgua p mapa  
       (_, Viva v) -> v > 0 && v <= 100            

    municoesValidasMinhoca = jetpackMinhoca minhoca >= 0 && escavadoraMinhoca minhoca >= 0 && bazucaMinhoca minhoca >= 0 && minaMinhoca minhoca >= 0 && dinamiteMinhoca minhoca >= 0



