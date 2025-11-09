{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use isNothing" #-}
{-|
Module      : Tarefa3
Description : Avançar tempo do jogo.

Módulo para a realização da Tarefa 3 de LI1\/LP1 em 2025\/26.
-}

module Tarefa3 where

import Data.Either

import Labs2025
import Data.Bool (Bool(False))
import GHC.Base (undefined)
import Tarefa0_2025
import Labs2025 (Objeto(Barril, Disparo), Estado (Estado, minhocasEstado), Minhoca (vidaMinhoca), VidaMinhoca (Morta))
import Data.Maybe (Maybe(Nothing))
import Tarefa0_geral (movePosicao)
import Tarefa0_2025 (ePosicaoMinhocaLivre)

type Dano = Int
type Danos = [(Posicao,Dano)]

-- | Função principal da Tarefa 3. Avanço o estado do jogo um tick.
avancaEstado :: Estado -> Estado
avancaEstado e@(Estado mapa objetos minhocas) = foldr aplicaDanos e' danoss
    where
    minhocas' = map (uncurry $ avancaMinhoca e) (zip [0..] minhocas)
    (objetos',danoss) = partitionEithers $ map (uncurry $ avancaObjeto e) (zip [0..] objetos)
    e' = Estado mapa objetos' minhocas'


avancaMinhoca :: Estado -> NumMinhoca -> Minhoca -> Minhoca
avancaMinhoca _ _ m@(Minhoca {posicaoMinhoca = Nothing}) = m
avancaMinhoca estado _ m@(Minhoca {posicaoMinhoca = Just pos, vidaMinhoca = _}) =
    let mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        minhocaDepois = case terrenoAtual of
                Just Ar -> aplicaGravidade estado m pos
                Just Agua -> aplicaGravidade estado m pos
                Just Terra -> m
                Just Pedra -> m
    in case vidaMinhoca minhocaDepois of
        Viva v | v <= 0 -> minhocaDepois {vidaMinhoca = Morta}
        _ -> minhocaDepois

aplicaGravidade :: Estado -> Minhoca -> Posicao -> Minhoca
aplicaGravidade estado minhoca posicao =
    let mapa = mapaEstado estado
        posInferior = movePosicao Sul posicao
        terrenoInferior = encontraPosicaoMatriz posInferior mapa
    in case terrenoInferior of
        Nothing -> minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta}
        Just Agua -> minhoca {posicaoMinhoca = Just posInferior, vidaMinhoca = Morta}
        Just Ar -> minhoca {posicaoMinhoca = Just posInferior}
        _ -> minhoca

-- | Para um dado estado, dado o índice de um objeto na lista de objetos e o estado desse objeto, retorna o novo estado do objeto no próximo tick ou, caso o objeto expluda, uma lista de posições afetadas com o dano associado.
avancaObjeto :: Estado -> NumObjeto -> Objeto -> Either Objeto Danos
avancaObjeto estado numObj o@(Barril pos explode)
    | explode = Right (calculaAreaDano pos 5)
    | otherwise =
        let mapa = mapaEstado estado
            posInferior = movePosicao Sul pos
            terrenoInferior = encontraPosicaoMatriz posInferior mapa
        in case terrenoInferior of
            Just Ar -> Left (Barril pos True)
            Just Agua -> Left (Barril pos True)
            _ -> Left o

avancaObjeto estado numObj o@(Disparo pos dir arma tempo dono)
    | tempo == Just 0 = Right (calculaDanosExplosao pos arma)

    | arma == Bazuca =
        let mapa = mapaEstado estado
            novaPos = movePosicao dir pos
        in if not (ePosicaoMatrizValida novaPos mapa)
           then Right []
           else if not (ePosicaoEstadoLivre novaPos estado)
           then Right (calculaDanosExplosao novaPos arma)
           else Left (Disparo novaPos dir arma tempo dono)

    | arma == Dinamite || arma == Mina =
        let mapa = mapaEstado estado
            posInferior = movePosicao Sul pos
            terrenoInferior = encontraPosicaoMatriz posInferior mapa
            
            noChao = case terrenoInferior of
                Just Terra -> True
                Just Pedra -> True
                _ -> False
            cimaMinhoca = not (ePosicaoMinhocaLivre posInferior (minhocasEstado estado))
            suportado = noChao || cimaMinhoca
        
        in if arma == Dinamite
           then
               case dir of
                   Norte -> if suportado
                            then Left (Disparo pos Norte arma (decTempo tempo) dono) 
                            else Left (Disparo posInferior Norte arma (decTempo tempo) dono) 

                   Sul   -> if suportado
                            then Left (Disparo pos Norte arma (decTempo tempo) dono)
                            else Left (Disparo posInferior Norte arma (decTempo tempo) dono) 
                   
                   _     -> 
                       let (posFinal, novaDir) = 
                               case dir of
                                   Este -> let (posLateral, dirRodada) = rodaPosicaoDirecao (pos, dir)
                                           in (movePosicao Sul posLateral, dirRodada)

                                   Oeste -> let (posLateral, _) = rodaPosicaoDirecao (pos, dir)
                                            in (movePosicao Sul posLateral, Sudoeste)

                                   _ -> let (posF, dirRodada) = rodaPosicaoDirecao (pos, dir)
                                            dirF | dir == Noroeste = Oeste
                                                 | dir == Sudoeste = Sul
                                                 | otherwise = dirRodada
                                        in (posF, dirF)
                           
                       in let terrenoFinal = encontraPosicaoMatriz posFinal mapa
                              chaoFinal = case terrenoFinal of
                                              Just Terra -> True
                                              Just Pedra -> True
                                              _ -> False
                              minhocaFinal = not (ePosicaoMinhocaLivre posFinal (minhocasEstado estado))
                              finalSuportado = chaoFinal || minhocaFinal 
                          in if finalSuportado
                             then if suportado
                                  then Left (Disparo pos Norte arma (decTempo tempo) dono)
                                  else Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                             else Left (Disparo posFinal novaDir arma (decTempo tempo) dono)
           
           else 
               if suportado
               then 
                   if tempo == Nothing
                   then let areaAtivacao = map fst (calculaAreaDano pos 3)
                            minhocasInd = zip [0..] (minhocasEstado estado)
                        in if minhocaNaArea minhocasInd dono areaAtivacao
                           then Left (Disparo pos Norte arma (Just 2) dono)
                           else Left (Disparo pos Norte arma Nothing dono)
                   else
                       Left (Disparo pos Norte arma (decTempo tempo) dono)
               
               else 
                   if ePosicaoMatrizValida posInferior mapa
                   then Left (Disparo posInferior Norte arma (decTempo tempo) dono) 
                   else Right []
    
    | otherwise = Left (Disparo pos dir arma (decTempo tempo) dono)
     
calculaDanosExplosao :: Posicao -> TipoArma -> Danos
calculaDanosExplosao pos Bazuca = calculaAreaDano pos 5
calculaDanosExplosao pos Dinamite = calculaAreaDano pos 7
calculaDanosExplosao pos Mina = calculaAreaDano pos 3
calculaDanosExplosao _ _ = []

calculaAreaDano :: Posicao -> Int -> Danos
calculaAreaDano (l, c) diametro =
    let raio = diametro `div` 2
        deslocamentos = [(dl, dc) | dl <- [-raio..raio], dc <- [-raio..raio]]

        calculaDano :: (Int, Int) -> (Posicao, Dano)
        calculaDano (dl, dc) =
            let pos = (l + dl, c + dc)
                x = max (abs dl) (abs dc) + abs dl + abs dc
                dano = (diametro - x) * 10
            in (pos, dano)

    in filter (\(_, dano) -> dano > 0) (map calculaDano deslocamentos)

decTempo :: Maybe Ticks -> Maybe Ticks
decTempo Nothing = Nothing
decTempo (Just n) | n > 0 = Just (n - 1)
decTempo (Just 0) = Just 0

minhocaNaArea :: [(NumMinhoca, Minhoca)] -> NumMinhoca -> [Posicao] -> Bool
minhocaNaArea [] _ _ = False
minhocaNaArea ((i, m):ims) dono area =
    let naArea = case posicaoMinhoca m of
                    Nothing -> False
                    Just p -> p `elem` area
    in (i /= dono && naArea) || minhocaNaArea ims dono area

-- | Para uma lista de posições afetadas por uma explosão, recebe um estado e calcula o novo estado em que esses danos são aplicados.
aplicaDanos :: Danos -> Estado -> Estado
aplicaDanos danos e@(Estado mapa objetos minhocas) =
    let posicoesAfetadas = map fst danos
        mapa' = foldr destroiPosicao mapa posicoesAfetadas
        minhocas' = map (aplicaDanoMinhocas danos) minhocas
    in Estado mapa' objetos minhocas'

aplicaDanoMinhocas :: Danos -> Minhoca -> Minhoca
aplicaDanoMinhocas _ m@(Minhoca {vidaMinhoca = Morta}) = m
aplicaDanoMinhocas _ m@(Minhoca {posicaoMinhoca = Nothing}) = m
aplicaDanoMinhocas danos m@(Minhoca {posicaoMinhoca = Just pos, vidaMinhoca = Viva v}) =
    let danoTotal = sum [d | (p, d) <- danos, p == pos]
    in if danoTotal <= 0
        then m
        else let novaVida = v - danoTotal
             in if novaVida <= 0
                then m {vidaMinhoca = Morta}
                else m {vidaMinhoca = Viva novaVida}
