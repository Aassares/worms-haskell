{-|
Module      : Tarefa0_geral
Description : Funções auxiliares gerais.

Módulo que define funções genéricas sobre listas e matrizes.
-}

module Tarefa0_geral where

type Matriz a = [[a]]

-- | Uma posição numa matriz é dada como um par (/linha/,/colunha/).
-- As coordenadas são dois números naturais e começam com (0,0) no canto superior esquerdo, com as linhas incrementando para baixo e as colunas incrementando para a direita.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/posicaomatriz.png>>
type Posicao = (Int,Int)

-- | A dimensão de uma matrix dada como um par (/número de linhas/,/número de colunhas/).
type Dimensao = (Int,Int)

-- | Uma direção é dada pela rosa dos ventos. Ou seja, os 4 pontos cardeais e os 4 pontos colaterais.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/rosadosventos.jpg>>
data Direcao = Norte | Nordeste | Este | Sudeste | Sul | Sudoeste | Oeste | Noroeste
    deriving (Eq,Ord,Show,Read,Enum)

-- * Funções não-recursivas.

-- | Verifica se o indice pertence à lista.
eIndiceListaValido :: Int -> [a] -> Bool
eIndiceListaValido i a = i >= 0 && i < length a

-- | Calcula a dimensão de uma matriz.
--
-- __NB:__ Note que não existem matrizes de dimensão /m * 0/ ou /0 * n/, e que qualquer matriz vazia deve ter dimensão /0 * 0/.
dimensaoMatriz :: Matriz a -> Dimensao
dimensaoMatriz a = if length a == 0 then (0, 0)
                   else if length(head a) == 0 then (0, 0)
                        else (length a, length(head a))  --length a é o número de linhas da matriz
                                                         --length(head a) é o número de colunas da matriz

-- | Verifica se a posição pertence à matriz.
ePosicaoMatrizValida :: Posicao -> Matriz a -> Bool 
ePosicaoMatrizValida (m, n) a = m >= 0 && m < length a && n >= 0 && n < length(head a)

-- | Move uma posição uma unidade no sentido de uma direção.
movePosicao :: Direcao -> Posicao -> Posicao
movePosicao Norte (linha, coluna) = (linha - 1, coluna) 
movePosicao Sul (linha, coluna) = (linha + 1, coluna)
movePosicao Este (linha, coluna) = (linha, coluna + 1)
movePosicao Oeste (linha, coluna) = (linha, coluna - 1)
movePosicao Nordeste (linha, coluna) = (linha - 1, coluna + 1)
movePosicao Sudeste (linha, coluna) = (linha + 1, coluna + 1)
movePosicao Sudoeste (linha, coluna) = (linha + 1, coluna - 1)
movePosicao Noroeste (linha, coluna) = (linha - 1, coluna - 1)

-- | Versão da função 'movePosicao' que garante que o movimento não se desloca para fora de uma janela.
--
-- __NB:__ Considere uma janela retangular com origem no canto superior esquerdo definida como uma matriz. A função recebe a dimensao da janela.
movePosicaoJanela :: Dimensao -> Direcao -> Posicao -> Posicao
movePosicaoJanela (nLinhas, nColunas) d (l, c) = if l >= 0 && l < nLinhas && c >= 0 && c < nColunas then movePosicao d (l, c)
                                                 else (l, c)
                                                 


-- | Converte uma posição no referencial em que a origem é no canto superior esquerdo da janela numa posição em que a origem passa a estar no centro da janela.
--
-- __NB:__ Considere posições válidas. Efetue arredondamentos como achar necessário.
origemAoCentro :: Dimensao -> Posicao -> Posicao
origemAoCentro (nLinhas, nColunas) (l, c) = (l - (nLinhas `div` 2), c - (nColunas `div` 2)) 

-- | Roda um par (posição,direção) 45% para a direita.
--
-- __NB:__ Vendo um par (posição,direção) como um vector, cria um novo vetor do desto com a próxima direção da rosa dos ventos rodando para a direita.
--
-- <<https://haslab.github.io/Teaching/LI1/2526/img/rodaposicaodirecao.png>>
rodaPosicaoDirecao :: (Posicao,Direcao) -> (Posicao,Direcao)
rodaPosicaoDirecao (p, d) = (movePosicao d p, novaDirecao)
 where novaDirecao = rodaDireita d
       
       rodaDireita Norte = Nordeste
       rodaDireita Nordeste = Este
       rodaDireita Este = Sudeste
       rodaDireita Sudeste = Sul 
       rodaDireita Sul = Sudoeste 
       rodaDireita Sudoeste = Oeste 
       rodaDireita Oeste = Noroeste
       rodaDireita Nordeste = Norte 

-- * Funções recursivas.

-- | Devolve o elemento num dado índice de uma lista.
--
-- __NB:__ Retorna @Nothing@ se o índice não existir.
encontraIndiceLista :: Int -> [a] -> Maybe a
encontraIndiceLista n [] = Nothing
encontraIndiceLista 0 (x:xs) = Just x
encontraIndiceLista n (x:xs) = encontraIndiceLista (n-1) xs 



-- | Modifica um elemento num dado índice.
--
-- __NB:__ Devolve a própria lista se o elemento não existir.
atualizaIndiceLista :: Int -> a -> [a] -> [a]
atualizaIndiceLista n t [] = []
atualizaIndiceLista 0 t (x:xs) = t:xs 
atualizaIndiceLista n t (x:xs) = x : atualizaIndiceLista (n-1) t xs

 

-- | Devolve o elemento numa dada posição de uma matriz.
--
-- __NB:__ Retorna @Nothing@ se a posição não existir.
encontraPosicaoMatriz :: Posicao -> Matriz a -> Maybe a
encontraPosicaoMatriz (m, n) matriz 
    | ePosicaoMatrizValida (m, n) matriz =
        let l = matriz !! m
        in Just (l !! n)
    | otherwise = Nothing


-- | Modifica um elemento numa dada posição de uma matriz.
--
-- __NB:__ Devolve a própria matriz se o elemento não existir.
atualizaPosicaoMatriz :: Posicao -> a -> Matriz a -> Matriz a
atualizaPosicaoMatriz (_,_) _  [] = [] 
atualizaPosicaoMatriz (0, j) n (x:xs)
    |j < 0 || j >= length x = x:xs
    |otherwise = atualizaIndiceLista j n x:xs  
atualizaPosicaoMatriz (i, j) n (x:xs) = x : atualizaPosicaoMatriz (i - 1, j) n xs   

-- | Aplica uma sequência de movimentações a uma posição, pela ordem em que ocorrem na lista.
moveDirecoesPosicao :: [Direcao] -> Posicao -> Posicao
moveDirecoesPosicao [] p = p 
moveDirecaoPosicao (x:xs) p = moveDirecaoPosicao xs (movePosicao x p)  --primeiro mexe na posiçao da cabeça e so depois move nas restantes

-- | Aplica a mesma movimentação a uma lista de posições.
moveDirecaoPosicoes :: Direcao -> [Posicao] -> [Posicao]
moveDirecaoPosicoes d [] = []
moveDirecaoPosicoes d (x:xs) = movePosicao d x : moveDirecaoPosicoes d xs

-- | Verifica se uma matriz é válida, no sentido em que modela um rectângulo.
--
-- __NB:__ Todas as linhas devem ter o mesmo número de colunas. 
eMatrizValida :: Matriz a -> Bool
eMatrizValida [] = True 
eMatrizValida [_]  = True 
eMatrizValida (x:y:xs) = length x == length y && eMatrizValida (y:xs)          --verificar se o nº de linhas é o mesmo de colunas recursivamente 



