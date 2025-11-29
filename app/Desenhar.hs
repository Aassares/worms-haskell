module Desenhar where

import Graphics.Gloss

import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral

-- | Função que desenha o estado do jogo no Gloss.
desenha :: Worms -> Picture
desenha worms = Pictures [
    desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms), 
    desenhaMinhocas (minhocasEstado (wEstado worms)) (mapaEstado (wEstado worms)), 
    desenhaObjetos (objetosEstado (wEstado worms)) (mapaEstado (wEstado worms)) (wAssets worms)
    ]

tamanhoBloco :: Float
tamanhoBloco = 50

desenhaMapa :: Mapa -> Assets -> Picture
desenhaMapa mapa assets = Pictures [desenhaElemento mapa l c terreno assets | 
                            (l, linha) <- zip [0..] mapa, 
                            (c, terreno) <- zip [0..] linha
                            ]
                where
                    dimensao = dimensaoMatriz mapa

desenhaElemento :: Mapa -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento mapa linha coluna terreno assets =
    Translate x y (imagemTerreno terreno)
    where
        (x, y) = coordenadasBloco mapa (linha, coluna)

        imagemTerreno :: Terreno -> Picture
        imagemTerreno Ar = imagemAr assets
        imagemTerreno Terra = imagemTerra assets
        imagemTerreno Pedra = imagemPedra assets 
        imagemTerreno Agua = imagemAgua assets 

desenhaMinhocas :: [Minhoca] -> Mapa -> Picture 
desenhaMinhocas minhocas mapa = Pictures [ desenhaMinhoca m mapa | m <- minhocas]

desenhaMinhoca :: Minhoca -> Mapa -> Picture 
desenhaMinhoca minhoca mapa = case posicaoMinhoca minhoca of 
    Nothing -> Blank 
    Just (l, c) -> 
        let (x, y) = coordenadasBloco mapa (l, c) 
        in Translate x y (color blue (Circle 20)) --meter aqui o que for a imagem da minhoca, agora fica uma coisa qualquer


desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [ desenhaObjeto o mapa assets | o <- objetos]

desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture 
desenhaObjeto (Barril (l, c) explode) mapa assets = 
    let (x, y) = coordenadasBloco mapa (l, c) 
        img = if explode then color red (Circle 20) else imagemBarril assets
    in 
        Translate x y img 
desenhaObjeto (Disparo (l, c) _ tp _ _) mapa assets = 
    let (x, y) = coordenadasBloco mapa (l, c) 
        img = case tp of 
            Mina -> imagemMina assets 
            _ -> undefined--outros tiros, temos de por as imagens 
    in Translate x y img 


coordenadasBloco :: Mapa -> (Int, Int) -> (Float, Float)
coordenadasBloco mapa (linha, coluna) = (x, y) 
     where 
        (nLinhas, nColunas) = dimensaoMatriz mapa
        larguraTotal = fromIntegral nColunas * tamanhoBloco
        alturaTotal = fromIntegral nLinhas  * tamanhoBloco

        startX = -(larguraTotal / 2) + (tamanhoBloco / 2)
        startY = (alturaTotal / 2) - (tamanhoBloco / 2)

        x = startX + fromIntegral coluna * tamanhoBloco
        y = startY - fromIntegral linha  * tamanhoBloco
