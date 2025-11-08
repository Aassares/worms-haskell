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

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetosValidos objetos (Estado mapa objetos minhocas) && 
    eDisparosValidos objetos minhocas &&
    eMinhocasValidas minhocas (Estado mapa objetos minhocas)

mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido mapa = eMatrizValida mapa

eObjetosValidos :: [Objeto] -> Estado -> Bool
eObjetosValidos [] _ = True
eObjetosValidos (x:xs) estado = (objetoValido x (mapaEstado estado) && posObjetoValido x estado) && eObjetosValidos xs estado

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

removeElemento :: Eq a => a -> [a] -> [a]
removeElemento _ [] = []
removeElemento e (x:xs)
    | e == x = xs
    | otherwise = x : removeElemento e xs

posObjetoValido :: Objeto -> Estado -> Bool
posObjetoValido barril@(Barril pos _) estado = 
    let outrosObjetos = removeElemento barril (objetosEstado estado)
    in ePosicaoBarrilLivre pos outrosObjetos && ePosicaoMinhocaLivre pos (minhocasEstado estado) 
posObjetoValido (Disparo pos _ tipo _ _) estado =
    case tipo of 
        Mina -> ePosicaoBarrilLivre pos (objetosEstado estado)
        Dinamite -> ePosicaoBarrilLivre pos (objetosEstado estado)
        _ -> True

eDisparosValidos :: [Objeto] -> [Minhoca] -> Bool
eDisparosValidos objetos minhocas = disparosUnicos objetos && all (validaDisparoIndividual minhocas) objetos

validaDisparoIndividual :: [Minhoca] -> Objeto -> Bool
validaDisparoIndividual _ (Barril _ _ ) = True 
validaDisparoIndividual minhocas d@(Disparo _ _ tipo tempo dono) = 
    configDisparo d && 
    tempDisparo tipo tempo && 
    donoDisparoValido dono minhocas 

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
                            Just p ->
                                let posicoesOutrasMinhocas = 
                                        [pos | m <- removeElemento minhoca minhocas, Just pos <- [posicaoMinhoca m]] 
                                in  ePosicaoMatrizValida p mapa && 
                                    ePosicaoMapaLivre p mapa && 
                                    not (p `elem` posicoesOutrasMinhocas) && 
                                    ePosicaoBarrilLivre p objetos 

    terrenoAgua :: Posicao -> Mapa -> Bool
    terrenoAgua pos mapa = case encontraPosicaoMatriz pos mapa of
       Just Agua -> True 
       _  -> False

    vidaValidaMinhoca = case (pos, vida) of
        (Nothing, Morta) -> True
        (Nothing, Viva _) -> False
        (Just p, Morta) -> True                   
        (Just p, Viva v) -> 
            let vidaOK = v >= 0 && v <= 100
            in vidaOK && not (terrenoAgua p mapa)            

    municoesValidasMinhoca = 
        jetpackMinhoca minhoca >= 0 && 
        escavadoraMinhoca minhoca >= 0 && 
        bazucaMinhoca minhoca >= 0 && 
        minaMinhoca minhoca >= 0 && 
        dinamiteMinhoca minhoca >= 0



