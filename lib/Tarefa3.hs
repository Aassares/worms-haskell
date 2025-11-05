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
import Labs2025 (Objeto(Barril))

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
avancaMinhoca _ _ m@(Minhoca {vidaMinhoca = Morta}) = m
avancaMinhoca estado _ m@(Minhoca {posicaoMinhoca = Just pos, vidaMinhoca = Viva v}) =
    let mapa = mapaEstado estado 
        terrenoAtual = encontraPosicaoMatriz pos mapa
    in case terrenoAtual of 
        Just Ar -> aplicaGravidade estado m pos 
        Just Agua -> aplicaGravidade estado m pos
        Just Terra -> m
        Just Pedra -> m 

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
    | explode = Right (calculaAreaDano pos 5 (5*10))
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
    | arma == Bazuca && not (ePosicaoEstadoLivre pos estado) = Right (calculaDanosExplosao pos arma)

    | arma == Bazuca =
        let mapa = mapaEstado estado
            novaPos = movePosicao dir pos 
        in if ePosicaoMatrizValida novaPos mapa
           then Left (Disparo novaPos dir arma tempo dono)
           else Right []
    
    | arma == Dinamite || arma == Mina = 
        let mapa = mapaEstado estado
            posInferior = movePosicao Sul pos
            terrenoInferior = encontraPosicaoMatriz posInferior mapa 
            noChao = case terrenoInferior of 
                Just Terra -> True 
                Just Pedra -> True 
                _ -> False
        in if noChao 
           then Left (Disparo pos Norte arma (decTempo tempo) dono)
           else 
            if arma == Dinamite
                then 
                    case dir of 
                        Norte -> Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                        Sul -> Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                        _ -> let (novaPos, novaDir) = rodaPosicaoDirecao (pos, dir)
                             in Left (Disparo novaPos novaDir arma (decTempo tempo) dono)
            else 
                if dir == Sul 
                then Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                else 
                    if tempo == Nothing
                    then let areaAtivacao = 


calculaDanosExplosao :: Posicao -> TipoArma -> Danos
calculaDanosExplosao pos Bazuca = calculaAreaDano pos 5 (5*10)
calculaDanosExplosao pos Dinamite = calculaAreaDano pos 7 (7*10)
calculaDanosExplosao pos Mina = calculaAreaDano pos 3 (2*10)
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
decTempo Nothing -> Nothing
decTempo (Just n) | n > 0 = Just (n - 1)
decTempo (Just 0) = Just 0


-- | Para uma lista de posições afetadas por uma explosão, recebe um estado e calcula o novo estado em que esses danos são aplicados.
aplicaDanos :: Danos -> Estado -> Estado
aplicaDanos ds e = undefined
