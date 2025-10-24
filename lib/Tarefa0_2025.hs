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
encontraQuantidadeArmaMinhoca Jetpack m = jetpackMinhoca m
encontraQuantidadeArmaMinhoca Escavadora m = escavadoraMinhoca m
encontraQuantidadeArmaMinhoca Bazuca m = bazucaMinhoca m
encontraQuantidadeArmaMinhoca Mina m = minaMinhoca m
encontraQuantidadeArmaMinhoca Dinamite m = dinamiteMinhoca m

-- | Atualiza a quantidade de munições disponíveis de uma minhoca para uma dada arma.
atualizaQuantidadeArmaMinhoca :: TipoArma -> Minhoca -> Int -> Minhoca
atualizaQuantidadeArmaMinhoca Jetpack m n = m { jetpackMinhoca = jetpackMinhoca m + n } 
atualizaQuantidadeArmaMinhoca Escavadora m n = m { escavadoraMinhoca = escavadoraMinhoca m + n }
atualizaQuantidadeArmaMinhoca Bazuca m n = m { bazucaMinhoca = bazucaMinhoca m + n }
atualizaQuantidadeArmaMinhoca Mina m n = m { minaMinhoca = minaMinhoca m + n }
atualizaQuantidadeArmaMinhoca Dinamite m n = m { dinamiteMinhoca = dinamiteMinhoca m + n }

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
ePosicaoMinhocaLivre pos [] = True
ePosicaoMinhocaLivre pos (h:t)
    | posicaoMinhoca h == Just pos = False
    | otherwise = ePosicaoMinhocaLivre pos t

-- | Verifica se não existe um barril na posição dada.
ePosicaoBarrilLivre :: Posicao -> [Objeto] -> Bool
ePosicaoBarrilLivre _ [] = True
ePosicaoBarrilLivre pos (Barril p _:t)
    | pos == p = False
    | otherwise = ePosicaoBarrilLivre pos t
ePosicaoBarrilLivre pos (_:t) = ePosicaoBarrilLivre pos t

-- | Verifica se não existe um disparo na posição dada.
ePosicaoDisparoLivre :: Posicao -> [Objeto] -> Bool
ePosicaoDisparoLivre _ [] = True
ePosicaoDisparoLivre pos (Disparo p _ _ _ _ :t)
    | pos == p = False
    | otherwise = ePosicaoDisparoLivre pos t
ePosicaoDisparoLivre pos (_:t) = ePosicaoDisparoLivre pos t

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
destroiPosicao pos mapa =
    case encontraPosicaoMatriz pos mapa of 
        Just Terra -> atualizaPosicaoMatriz pos Ar mapa
        _ -> mapa

-- | Adiciona um novo objeto a um estado.
--
-- __NB__: A posição onde é inserido não é relevante.
adicionaObjeto :: Objeto -> Estado -> Estado
adicionaObjeto obj (Estado mapa objetos minhocas) = Estado mapa (obj:objetos) minhocas









