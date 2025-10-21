{-|
Module      : Tarefa0_2025
Description : Funções auxiliares.

Módulo que define funções auxiliares que serão úteis na resolução do trabalho prático de LI1\/LP1 em 2025\/26.
-}

-- | Este módulo 
module Tarefa0_2025 where
    
import Labs2025
import GHC.Generics (M1(M1))

-- | Retorna a quantidade de munições disponíveis de uma minhoca para uma dada arma.
encontraQuantidadeArmaMinhoca :: TipoArma -> Minhoca -> Int
encontraQuantidadeArmaMinhoca Jetpack minhoca = jetpackMinhoca minhoca 
encontraQuantidadeArmaMinhoca Escavadora minhoca = escavadoraMinhoca minhoca
encontraQuantidadeArmaMinhoca Bazuca minhoca = bazucaMinhoca minhoca 
encontraQuantidadeArmaMinhoca Mina minhoca = minaMinhoca minhoca
encontraQuantidadeArmaMinhoca Dinamite minhoca = dinamiteMinhoca minhoca 



-- | Atualia a quantidade de munições disponíveis de uma minhoca para uma dada arma.
atualizaQuantidadeArmaMinhoca :: TipoArma -> Minhoca -> Int -> Minhoca
atualizaQuantidadeArmaMinhoca Jetpack minhoca n = minhoca {jetpackMinhoca = jetpackMinhoca minhoca + n}
atualizaQuantidadeArmaMinhoca Escavadora minhoca n = minhoca {escavadoraMinhoca = escavadoraMinhoca minhoca + n} 
atualizaQuantidadeArmaMinhoca Bazuca minhoca n = minhoca {bazucaMinhoca = bazucaMinhoca minhoca + n} 
atualizaQuantidadeArmaMinhoca Mina minhoca n = minhoca {minaMinhoca = minaMinhoca minhoca + n}
atualizaQuantidadeArmaMinhoca Dinamite minhoca n = minhoca {dinamiteMinhoca = dinamiteMinhoca minhoca + n} 

-- | Verifica se um tipo de terreno é destrutível, i.e., pode ser destruído por explosões.
--
-- __NB:__ Apenas @Terra@ é destrutível.
eTerrenoDestrutivel :: Terreno -> Bool
eTerrenoDestrutivel Ar = False
eTerrenoDestrutivel Agua = False
eTerrenoDestrutivel Terra = True
eTerrenoDestrutivel Pedra = False


-- | Verifica se um tipo de terreno é opaco, i.e., não permite que objetos ou minhocas se encontrem por cima dele.
--
-- __NB:__ Apenas @Terra@ ou @Pedra@ são opacos.
eTerrenoOpaco :: Terreno -> Bool
eTerrenoOpaco Ar = False
eTerrenoOpaco Agua = False
eTerrenoOpaco Terra = True
eTerrenoOpaco Pedra = True

-- | Verifica se uma posição do mapa está livre, i.e., pode ser ocupada por um objeto ou minhoca.
--
-- __NB:__ Uma posição está livre se não contiver um terreno opaco.
ePosicaoMapaLivre :: Posicao -> Mapa -> Bool
ePosicaoMapaLivre (m, n) matriz
    | ePosicaoMatrizValida (m, n) matriz = 
        let Just t = encontraPosicaoMatriz (m, n) matriz  
        in not (eTerrenoOpaco t)
    | otherwise = False 

-- | Verifica se uma posição do estado está livre, i.e., pode ser ocupada por um objeto ou minhoca.
--
-- __NB:__ Uma posição está livre se o mapa estiver livre e se não estiver já uma minhoca ou um barril nessa posição.

ePosicaoEstadoLivre :: Posicao -> Estado -> Bool
ePosicaoEstadoLivre (m, n) e = ePosicaoMapaLivre (m, n) (mapaEstado e) && (ePosicaoMinhocaLivre (m, n) (minhocasEstado e)) && (ePosicaoBarrilLivre (m, n) (objetosEstado e)) && (ePosicaoDisparoLivre (m, n) (objetosEstado e))



ePosicaoMinhocaLivre :: Posicao -> [Minhoca] -> Bool
ePosicaoMinhocaLivre (x, y) [] = True 
ePosicaoMinhocaLivre (x, y) (h:t)
    | posicaoMinhoca h == Just (x, y) = False 
    | otherwise = ePosicaoMinhocaLivre (x, y) t 

ePosicaoBarrilLivre :: Posicao -> [Objeto] -> Bool
ePosicaoBarrilLivre (x, y) [] = True 
ePosicaoBarrilLivre (x, y) (h:t) 
    | posicaoBarril h == (x, y) = False 
    | otherwise = ePosicaoBarrilLivre (x, y) t


ePosicaoDisparoLivre :: Posicao -> [Objeto] -> Bool
ePosicaoDisparoLivre (x, y) [] = True 
ePosicaoDisparoLivre (x, y) (h:t) 
    | posicaoDisparo h == (x, y) = False 
    | otherwise = ePosicaoDisparoLivre (x, y) t





-- | Verifica se numa lista de objetos já existe um disparo feito para uma dada arma por uma dada minhoca.
minhocaTemDisparo :: TipoArma -> NumMinhoca -> [Objeto] -> Bool
minhocaTemDisparo _ _ [] = False
minhocaTemDisparo arma n (Disparo _ _ t _ d:objs)                                     --Fazemos uma recursiva onde os elementos são do tipo objeto, mas nós só queremos disparo, por isso só vamos procurar disparo. Mas o disparo tem 5 merdas diferentes, então 
    | t == arma && d == n = True                                                      --cada elemento é do tipo disparo mais as 5 cenas do disparo, mas neste caso só nos interessa o tipo da arma do disparo e o utilizador que disparou 
    | otherwise = False                                                               --Nestas 3 linhas é basicamente se o 1º elemento for Disparo, se for, testa o tipoDisparo e o donoDisparo e vê se são iguais, senão dá False
minhocaTemDisparo arma n (x:xs) = minhocaTemDisparo arma n xs                         --Esta linha é uma recursiva que caso o elemento da lista não for Disparo, ele caga e passa a testar o próximo 


-- | Destrói uma dada posição no mapa (tipicamente como consequência de uma explosão).
--
-- __NB__: Só terrenos @Terra@ pode ser destruídos.
destroiPosicao :: Posicao -> Mapa -> Mapa
destroiPosicao (m, n) matriz
    | encontraPosicaoMatriz (m, n) matriz == Just Terra = atualizaPosicaoMatriz (m, n) Ar matriz               -- Primeiro, atraves da função encontraPosicaoMatriz verificamos se na posição que escolhemos está Terra, se sim, substituimos a Terra por Ar 
    | otherwise = matriz                                                                                       -- Senão, deixamos estar o mesmo mapa, nada se altera

-- Adiciona um novo objeto a um estado.
--
-- __NB__: A posição onde é inserido não é relevante.
adicionaObjeto :: Objeto -> Estado -> Estado
adicionaObjeto obj (Estado mapa objs mins) = Estado mapa (obj:objs) mins 



