{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use foldl" #-}

{-|
Module      : Tarefa0_geral
Description : Funções auxiliares gerais.

Módulo que define funções genéricas sobre listas e matrizes.
-}

module Tarefa0_geral where

-- * Tipos de dados

-- | Uma matriz é um conjunto de elementos a duas dimensões.
--
-- Em notação matemática, é geralmente representada por:
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/matriz.png>>
type Matriz a = [[a]]

-- | Uma posição numa matriz é dada como um par (/linha/,/coluna/).
-- As coordenadas são dois números naturais e começam com (0,0) no canto superior esquerdo, com as linhas incrementando para baixo e as colunas incrementando para a direita.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/posicaomatriz.png>>
type Posicao = (Int,Int)

-- | A dimensão de uma matrix dada como um par (/número de linhas/,/número de colunas/).
type Dimensao = (Int,Int)

-- | Uma direção é dada pela rosa dos ventos. Ou seja, os 4 pontos cardeais e os 4 pontos colaterais.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/rosadosventos.jpg>>
data Direcao = Norte | Nordeste | Este | Sudeste | Sul | Sudoeste | Oeste | Noroeste
    deriving (Eq,Ord,Show,Read,Enum)


-- * Funções não-recursivas.

-- | Verifica se o indice pertence à lista.
eIndiceListaValido :: Int -> [a] -> Bool
eIndiceListaValido i l = i >= 0 && i <= length l - 1


-- | Calcula a dimensão de uma matriz.
--
-- __NB:__ Note que não existem matrizes de dimensão /m * 0/ ou /0 * n/, e que qualquer matriz vazia deve ter dimensão /0 * 0/.
dimensaoMatriz :: Matriz a -> Dimensao
dimensaoMatriz [] = (0, 0)
dimensaoMatriz matriz = (length matriz, length (head matriz))


-- | Verifica se a posição pertence à matriz.
ePosicaoMatrizValida :: Posicao -> Matriz a -> Bool 
ePosicaoMatrizValida _ [] = False
ePosicaoMatrizValida (l, c) matriz = eIndiceListaValido l matriz && eIndiceListaValido c (head matriz)


-- | Move uma posição uma unidade no sentido de uma direção.
movePosicao :: Direcao -> Posicao -> Posicao
movePosicao d (l, c)
    | d == Norte = (l - 1, c)
    | d == Nordeste = (l - 1, c + 1)
    | d == Este = (l, c + 1)
    | d == Sudeste = (l + 1, c + 1)
    | d == Sul = (l + 1, c)
    | d == Sudoeste = (l + 1, c - 1)
    | d == Oeste = (l, c - 1)
    | d == Noroeste = (l - 1, c - 1)


-- | Versão da função 'movePosicao' que garante que o movimento não se desloca para fora de uma janela.
--
-- __NB:__ Considere uma janela retangular com origem no canto superior esquerdo definida como uma matriz. A função recebe a dimensão da janela.
movePosicaoJanela :: Dimensao -> Direcao -> Posicao -> Posicao
movePosicaoJanela (linhas, colunas) d (l, c) =
    let (nl, nc) = movePosicao d (l, c)
        nl' = max 0 (min (linhas - 1) nl)
        nc' = max 0 (min (colunas - 1) nc)
    in (nl', nc')


-- | Converte uma posição no referencial em que a origem é no canto superior esquerdo da janela numa posição em que a origem passa a estar no centro da janela.
--
-- __NB:__ Considere posições válidas. Efetue arredondamentos como achar necessário.
origemAoCentro :: Dimensao -> Posicao -> Posicao
origemAoCentro (linhas, colunas) (l ,c) = (l - linhas `div` 2, c - colunas `div` 2) 


-- | Roda um par (posição,direção) 45° para a direita.
--
-- __NB:__ Vendo um par (posição,direção) como um vetor, cria um novo vetor deste com a próxima direção da rosa dos ventos rodando para a direita.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/rodaposicaodirecao.png>>
rodaPosicaoDirecao :: (Posicao,Direcao) -> (Posicao,Direcao)
rodaPosicaoDirecao ((l, c), Norte) = ((l - 1, c), Nordeste) 
rodaPosicaoDirecao ((l, c), Nordeste) = ((l - 1, c + 1), Este)
rodaPosicaoDirecao ((l, c), Este) = ((l, c + 1), Sudeste)
rodaPosicaoDirecao ((l, c), Sudeste) = ((l + 1, c + 1), Sul)
rodaPosicaoDirecao ((l, c), Sul) = ((l + 1, c), Sudoeste)   
rodaPosicaoDirecao ((l, c), Sudoeste) = ((l + 1, c - 1), Oeste)
rodaPosicaoDirecao ((l, c), Oeste) = ((l, c - 1), Noroeste)
rodaPosicaoDirecao ((l, c), Noroeste) = ((l - 1, c - 1), Norte)


-- * Funções recursivas.

-- | Devolve o elemento num dado índice de uma lista.
--
-- __NB:__ Retorna @Nothing@ se o índice não existir.
encontraIndiceLista :: Int -> [a] -> Maybe a
encontraIndiceLista i l = if eIndiceListaValido i l
                          then Just (l !! i)
                          else Nothing


-- | Modifica um elemento num dado índice.
--
-- __NB:__ Devolve a própria lista se o elemento não existir.
atualizaIndiceLista :: Int -> a -> [a] -> [a]
atualizaIndiceLista 0 n (x:xs) = n:xs
atualizaIndiceLista i n (x:xs) = x : atualizaIndiceLista (i-1) n xs
atualizaIndiceLista _ _ [] = []


-- | Devolve o elemento numa dada posição de uma matriz.
--
-- __NB:__ Retorna @Nothing@ se a posição não existir.
encontraPosicaoMatriz :: Posicao -> Matriz a -> Maybe a
encontraPosicaoMatriz (l, c) matriz
    | ePosicaoMatrizValida (l, c) matriz = 
        let t = matriz !! l 
        in Just (t !! c)
    | otherwise = Nothing


-- | Modifica um elemento numa dada posição de uma matriz.
--
-- __NB:__ Devolve a própria matriz se o elemento não existir.
atualizaPosicaoMatriz :: Posicao -> a -> Matriz a -> Matriz a
atualizaPosicaoMatriz _ _ [] = []
atualizaPosicaoMatriz (l, c) n matriz =
    case encontraIndiceLista l matriz of 
        Just t -> 
            let t' = atualizaIndiceLista c n t 
            in atualizaIndiceLista l t' matriz
        Nothing -> matriz


-- | Aplica uma sequência de movimentações a uma posição, pela ordem em que ocorrem na lista.
moveDirecoesPosicao :: [Direcao] -> Posicao -> Posicao
moveDirecoesPosicao [] pos = pos
moveDirecoesPosicao (x:xs) pos = moveDirecoesPosicao xs (movePosicao x pos)


-- | Aplica a mesma movimentação a uma lista de posições.
moveDirecaoPosicoes :: Direcao -> [Posicao] -> [Posicao]
moveDirecaoPosicoes _ [] = []
moveDirecaoPosicoes d (x:xs) = movePosicao d x : moveDirecaoPosicoes d xs


-- | Verifica se uma matriz é válida, no sentido em que modela um rectângulo.
--
-- __NB:__ Todas as linhas devem ter o mesmo número de colunas. 
eMatrizValida :: Matriz a -> Bool
eMatrizValida [] = True 
eMatrizValida [_] = True 
eMatrizValida (x:y:xs) = length x == length y && eMatrizValida (y:xs)



