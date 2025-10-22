{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1\/LP1 em 2025\/26.
-}
module Tarefa1 where

import Labs2025
import Tarefa0_2025 (eTerrenoOpaco)

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.



-------------------------------------------------
--FUNÇÃO PRINCIPAL 
-------------------------------------------------

validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhoca) =  undefined    --Depois aqui continuas a meter "&& e as funções que fores defenindo agora para os objetos e minhoca"






-------------------------------------------------
--VALIDAÇÃO MAPA
-------------------------------------------------
mapaValido :: Mapa -> Bool
mapaValido mapa = not (null mapa) && eMatrizValida mapa 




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
 
--barrilValido :: Objeto -> Estado -> Bool 







