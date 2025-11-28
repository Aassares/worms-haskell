module Desenhar where

import Graphics.Gloss

import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral

-- | Função que desenha o estado do jogo no Gloss.
desenha :: Worms -> Picture
desenha worms = desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms)

tamanhoBloco :: Float
tamanhoBloco = 50

desenhaMapa :: Mapa -> Assets -> Picture
desenhaMapa mapa assets = Pictures [desenhaElemento dimensao l c terreno assets | 
                            (l, linha) <- zip [0..] mapa, 
                            (c, terreno) <- zip [0..] linha
                            ]
                where
                    dimensao = dimensaoMatriz mapa

desenhaElemento :: Dimensao -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento dimensao linha coluna terreno assets =
    Translate x y (imagemTerreno terreno)
    where
        larguraTotal = fromIntegral nColunas * tamanhoBloco
        alturaTotal = fromIntegral nLinhas  * tamanhoBloco

        startX = -(larguraTotal / 2)
        startY = alturaTotal / 2

        x = startX + (fromIntegral coluna * tamanhoBloco) + (tamanhoBloco / 2)
        y = startY - (fromIntegral linha  * tamanhoBloco) - (tamanhoBloco / 2)

        imagemTerreno :: Terreno -> Picture
        imagemTerreno Ar = imagemAr assets
        imagemTerreno Terra = imagemTerra assets
        imagemTerreno Pedra = imagemPedra assets 
        imagemTerreno Agua = imagemAgua assets 

       -- bloco :: Picture
       -- bloco = Polygon [(0,0), (tamanhoBloco, 0), (tamanhoBloco, tamanhoBloco), (0, tamanhoBloco)]
