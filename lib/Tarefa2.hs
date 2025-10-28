{-|
Module      : Tarefa2
Description : Efetuar jogadas.

Módulo para a realização da Tarefa 2 de LI1\/LP1 em 2025\/26.
-}
module Tarefa2 where

import Labs2025
import Tarefa0_2025 
{-
-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca na lista de minhocas, uma jogada, um estado e retorna um novo estado em que essa minhoca efetuou essa jogada.
efetuaJogada :: NumMinhoca -> Jogada -> Estado -> Estado
efetuaJogada n j e = undefined


-----------------------------------------------------------
--FUNÇÕES AUXILIARES 
-----------------------------------------------------------

minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca e = case posicaoMinhoca minhoca of
    Nothing -> False
    Just (l, c) -> terrenoAtual == Just Ar && arEmBaixo
     where
        mapa = mapaEstado e
        terrenoAtual = encontraPosicaoMatriz (l, c) mapa
        arEmBaixo = ePosicaoEstadoLivre (movePosicao Sul (l,c)) e       -- se movermos uma posição para Sul, vai verificar a posição em baixo se está livre 



minhocaNaAgua :: Minhoca -> Estado -> Bool
minhocaNaAgua minhoca e = case posicaoMinhoca minhoca of
    Nothing -> False
    Just (l, c) -> terrenoAtual == Just Agua
     where
        mapa = mapaEstado e
        terrenoAtual = encontraPosicaoMatriz (l, c) mapa


-------------------------------------------------
--VALIDAÇÃO OBJETOS 
-------------------------------------------------

validarObjetosestado :: Estado -> Bool
validarObjetosestado (Estado _ objs _ ) = validaObjetos e objs


estaViva :: Minhoca -> Bool
estaViva minhoca = case vidaMinhoca minhoca of
    Viva _ -> True
    Morta -> False


morreNaAgua :: Minhoca -> Posicao -> Minhoca
morreNaAgua (Minhoca p vida j e b m d) pos =
    Minhoca (Just pos) Morta j e b m d


------------------------------------------------------
--MOVIMENTAR 
------------------------------------------------------

subida :: Direcao -> Bool
subida x = x `elem` [Norte, Nordeste, Noroeste]


atualizarEstadoMinhoca :: NumMinhoca -> Minhoca -> Estado -> Estado
atualizarEstadoMinhoca n minhoca (Estado mapa objs minhocas) =
    Estado mapa objs (atualizaIndiceLista n minhoca minhocas)


moverMinhoca :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
moverMinhoca n (Minhoca p vida j es b m d) novaPos = atualizarEstadoMinhoca n (Minhoca (Just novaPos) vida j es b m d)
-}