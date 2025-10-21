{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1\/LP1 em 2025\/26.
-}
module Tarefa1 where

import Labs2025

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhoca) =  undefined    --Depois aqui continuas a meter "&& e as funções que fores defenindo agora para os objetos e minhoca"






-------------------------------------------------
--MAPA
-------------------------------------------------
mapaValido :: Mapa -> Bool
mapaValido mapa = not (null mapa) && eMatrizValida mapa 




-------------------------------------------------
--OBJETOS 
-------------------------------------------------
posValida :: Posicao -> Mapa -> Bool
posValida _ [] = False 
posValida (l, c) mapa = ePosicaoMatrizValida (l, c) mapa


{-posicaoOpaca :: Posicao -> Mapa -> Bool 
posicaoOpaca (l, c) mapa = 
    case encontraPosicaoMatriz (l, c) mapa of 
        Just t -> eTerrenoOpaco t
        _ -> False 
-}









