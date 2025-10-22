{-|
Module      : Tarefa0_2025
Description : Funções auxiliares.

Módulo que define funções auxiliares que serão úteis na resolução do trabalho prático de LI1/LP1 em 2025/26.
-}

-- | Este módulo define funções auxiliares para manipulação de estados, mapas, minhocas e objetos.
module Tarefa0_2025 where

import Labs2025

-- | Retorna a quantidade de munições disponíveis de uma minhoca para uma dada arma.
encontraQuantidadeArmaMinhoca :: TipoArma -> Minhoca -> Int
encontraQuantidadeArmaMinhoca  Jetpack m = jetpackMinhoca m
encontraQuantidadeArmaMinhoca  Escavadora m = escavadoraMinhoca m
encontraQuantidadeArmaMinhoca  Bazuca m = bazucaMinhoca m
encontraQuantidadeArmaMinhoca  Mina m = minaMinhoca m
encontraQuantidadeArmaMinhoca  Dinamite m = dinamiteMinhoca m

-- | Atualiza a quantidade de munições disponíveis de uma minhoca para uma dada arma.
atualizaQuantidadeArmaMinhoca :: TipoArma -> Minhoca -> Int -> Minhoca
atualizaQuantidadeArmaMinhoca Jetpack m n = m { jetpackMinhoca = jetpackMinhoca m + n }
atualizaQuantidadeArmaMinhoca Escavadora m n = m { escavadoraMinhoca = jetpackMinhoca m + n }
atualizaQuantidadeArmaMinhoca Bazuca m n = m { bazucaMinhoca = jetpackMinhoca m + n }
atualizaQuantidadeArmaMinhoca Mina m n = m { minaMinhoca = jetpackMinhoca m + n }
atualizaQuantidadeArmaMinhoca Dinamite m n = m { dinamiteMinhoca = jetpackMinhoca m + n }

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
ePosicaoMapaLivre (l, c) mapa
    | ePosicaoMatrizValida (l, c) mapa =
        let Just t = encontraPosicaoMatriz (l, c) mapa
        in not (eTerrenoOpaco t)
    | otherwise = False

-- | Verifica se uma posição do estado está livre, i.e., pode ser ocupada por um objeto ou minhoca.
--
-- __NB:__ Uma posição está livre se o mapa estiver livre e se não estiver já uma minhoca ou um barril nessa posição.
ePosicaoEstadoLivre :: Posicao -> Estado -> Bool
ePosicaoEstadoLivre (l, c) e =
    ePosicaoMapaLivre (l, c) (mapaEstado e) &&
    ePosicaoMinhocaLivre (l, c) (minhocasEstado e) &&
    ePosicaoBarrilLivre (l, c) (objetosEstado e) &&
    ePosicaoDisparoLivre (l, c) (objetosEstado e)

-- | Verifica se não existe uma minhoca na posição dada.
ePosicaoMinhocaLivre :: Posicao -> [Minhoca] -> Bool
ePosicaoMinhocaLivre (l, c) [] = True
ePosicaoMinhocaLivre (l, c) (h:t)
    | posicaoMinhoca h == Just (l, c) = False
    | otherwise = ePosicaoMinhocaLivre (l, c) t

-- | Verifica se não existe um barril na posição dada.
ePosicaoBarrilLivre :: Posicao -> [Objeto] -> Bool
ePosicaoBarrilLivre (l, c) [] = True
ePosicaoBarrilLivre (l, c) (h:t)
    | posicaoBarril h == (l, c) = False
    | otherwise = ePosicaoBarrilLivre (l, c) t

-- | Verifica se não existe um disparo na posição dada.
ePosicaoDisparoLivre :: Posicao -> [Objeto] -> Bool
ePosicaoDisparoLivre (l, c) [] = True
ePosicaoDisparoLivre (l, c) (h:t)
    | posicaoDisparo h == (l, c) = False
    | otherwise = ePosicaoDisparoLivre (l, c) t

-- | Verifica se numa lista de objetos já existe um disparo feito para uma dada arma por uma dada minhoca.
minhocaTemDisparo :: TipoArma -> NumMinhoca -> [Objeto] -> Bool
minhocaTemDisparo _ _ [] = False
minhocaTemDisparo arma n (Disparo _ _ t _ d:objs)                                     --Fazemos uma recursiva onde os elementos são do tipo objeto, mas nós só queremos disparo, por isso só vamos procurar disparo. Mas o disparo tem 5 merdas diferentes, então 
    | t == arma && d == n = True                                                      --cada elemento é do tipo disparo mais as 5 cenas do disparo, mas neste caso só nos interessa o tipo da arma do disparo e o utilizador que disparou 
    | otherwise = minhocaTemDisparo arma n objs                                                               --Nestas 3 linhas é basicamente se o 1º elemento for Disparo, se for, testa o tipoDisparo e o donoDisparo e vê se são iguais, senão dá False
minhocaTemDisparo arma n (x:xs) = minhocaTemDisparo arma n xs                         --Esta linha é uma recursiva que caso o elemento da lista não for Disparo, ele caga e passa a testar o próximo 


minhocaTemDisparo arma n (Disparo _ _ t _ d:objs)                                     
    | t == arma && d == n = True                                                      
    | otherwise = minhocaTemDisparo arma n objs
minhocaTemDisparo arma n (x:xs) = minhocaTemDisparo arma n xs                                                  

-- | Destrói uma dada posição no mapa (tipicamente como consequência de uma explosão).
--
-- __NB__: Só terrenos @Terra@ podem ser destruídos.
destroiPosicao :: Posicao -> Mapa -> Mapa
destroiPosicao (l, c) mapa
    | encontraPosicaoMatriz (l, c) mapa == Just Terra = atualizaPosicaoMatriz (l, c) Ar mapa
    | otherwise = mapa

-- | Adiciona um novo objeto a um estado.
--
-- __NB__: A posição onde é inserido não é relevante. (a alterar)
adicionaObjeto :: Objeto -> Estado -> Estado

adicionaObjeto obj (Estado mapa objs mins) = Estado { mapaEstado = mapa, objetosEstado = (obj : objs), minhocasEstado = mins }

adicionaObjeto obj e = e {objetosEstado = objetosEstado e ++ [obj]}


-- Tipos de dados --

m :: [[Terreno]]
m = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Pedra,Pedra,Agua,Agua,Agua]
    ]

o1 :: Objeto
o1 = Barril { posicaoBarril = (3,0), explodeBarril = False }
o2 :: Objeto
o2 = Disparo { posicaoDisparo = (3,3), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0 }
os :: [Objeto]
os = [o1,o2]
m1 :: Minhoca
m1 = Minhoca { posicaoMinhoca = Just (3,4), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1 }
m2 :: Minhoca
m2 = Minhoca { posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1 }
ms :: [Minhoca]
ms = [m1,m2]






