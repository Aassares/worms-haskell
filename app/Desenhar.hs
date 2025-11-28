module Desenhar where

import Graphics.Gloss

import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral

-- | Função que desenha o estado do jogo no Gloss.
desenha :: Worms -> Picture
desenha worms = desenhaMapa (mapaEstado (wEstado worms))

tamanhoBloco :: Float 
tamanhoBloco = 50

desenhaMapa :: Mapa -> Picture
desenhaMapa mapa = Pictures [desenhaElemento dimensao l c terreno | 
                            (l, linha) <- zip [0..] mapa, 
                            (c, terreno) <- zip [0..] linha
                            ]
                where 
                    dimensao = dimensaoMatriz mapa

desenhaElemento :: Dimensao -> Int -> Int -> Terreno -> Picture
desenhaElemento dimensao linha coluna terreno =
    Translate x y (imagemTerreno terreno)
    where
        (lC, cC) = origemAoCentro dimensao (linha, coluna)

        x = fromIntegral cC * tamanhoBloco
        y = -(fromIntegral lC * tamanhoBloco)

        imagemTerreno :: Terreno -> Picture
        imagemTerreno Ar = Color cyan bloco
        imagemTerreno Terra = Color (makeColorI 139 69 19 255) bloco
        imagemTerreno Pedra = Color (greyN 0.5) bloco 
        imagemTerreno Agua = Color blue bloco 

        bloco :: Picture
        bloco = Polygon [(0,0), (tamanhoBloco, 0), (tamanhoBloco, tamanhoBloco), (0, tamanhoBloco)]