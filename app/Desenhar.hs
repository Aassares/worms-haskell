module Desenhar where

import Graphics.Gloss
import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Tarefa2

-- | Função principal de desenho que organiza as camadas (Layers)
desenha :: Worms -> Picture
desenha worms = Pictures [
    desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaObjetos (objetosEstado (wEstado worms)) (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaMinhocas (minhocasEstado (wEstado worms)) (wDirecoes worms) (wMinhocaAtiva worms) (wArmaASerUtilizada worms) (wTicksAtaque worms) (wEstado worms) (wAssets worms)
    ]

tamanhoBloco :: Float
tamanhoBloco = 70

desenhaMapa :: Mapa -> Assets -> Picture
desenhaMapa mapa assets = Pictures [desenhaElemento mapa l c terreno assets |
                            (l, linha) <- zip [0..] mapa,
                            (c, terreno) <- zip [0..] linha
                            ]

desenhaElemento :: Mapa -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento mapa linha coluna terreno assets =
    Translate x y (imagemTerreno terreno)
    where
        (x, y) = coordenadasElemento mapa (linha, coluna)
        imagemTerreno Ar = Color (makeColorI 0 150 244 180) (rectangleSolid tamanhoBloco tamanhoBloco)
        imagemTerreno Terra = imagemTerra assets
        imagemTerreno Pedra = imagemPedra assets
        imagemTerreno Agua = imagemAgua assets

desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Float -> Estado -> Assets -> Picture
desenhaMinhocas minhocas direcoes indiceAtivo armaSelecionada ticks estado assets =
    Pictures [desenhaMinhoca m d (i == indiceAtivo) armaSelecionada ticks estado assets 
             | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Bool -> Maybe TipoArma -> Float -> Estado -> Assets -> Picture
desenhaMinhoca minhoca direcao ativa armaSelecionada ticksAtaque estado assets = case posicaoMinhoca minhoca of
    Nothing -> Blank
    Just (l, c) ->
        let (x, y) = coordenadasElemento (mapaEstado estado) (l, c)

            noAr = minhocaNoAr minhoca estado

            imgBase

                | noAr = if direcao `elem` [Oeste, Noroeste, Sudoeste]
                         then imagemMinhocaSaltarE assets 
                         else imagemMinhocaSaltarD assets 
            
                | ativa && ticksAtaque > 0 = case armaSelecionada of
                    Just Jetpack -> imagemMinhocaComJetPack assets
                    Just Escavadora -> imagemMinhocaComEscavadora assets
                    Just Bazuca -> imagemMinhocaComBazuca assets
                    Just Mina -> imagemMina assets 
                    Just Dinamite -> imagemDinamite assets 
                    Nothing -> if direcao `elem` [Oeste, Noroeste, Sudoeste]
                               then imagemMinhocaEsquerda assets
                               else imagemMinhocaDireita assets
           
                | otherwise = if direcao `elem` [Oeste, Noroeste, Sudoeste]
                              then imagemMinhocaEsquerda assets
                              else imagemMinhocaDireita assets

            marcador = if ativa then Translate 0 50 (Color white (Polygon [(0,0), (10,10), (-10,10)])) else Blank
        in Translate x y (Pictures [imgBase, marcador])

desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [desenhaObjeto o mapa assets | o <- objetos]

desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture
desenhaObjeto (Barril (l, c) explode) mapa assets =
    let (x, y) = coordenadasElemento mapa (l, c)
        img = if explode then Color red (Circle 20) else imagemBarril assets
    in Translate x y img
desenhaObjeto (Disparo (l, c) _ tipo _ _) mapa assets =
    let (x, y) = coordenadasElemento mapa (l, c)
        img = case tipo of
            Mina -> imagemMina assets
            Dinamite -> imagemDinamite assets
            Bazuca -> imagemMissil assets
            _ -> Blank
    in Translate x y img

coordenadasElemento :: Mapa -> (Int, Int) -> (Float, Float)
coordenadasElemento mapa (linha, coluna) = (x, y)
     where
        (nLinhas, nColunas) = dimensaoMatriz mapa

        larguraTotal = fromIntegral nColunas * tamanhoBloco
        alturaTotal = fromIntegral nLinhas  * tamanhoBloco

        startX = -(larguraTotal / 2) + (tamanhoBloco / 2)
        startY = (alturaTotal / 2) - (tamanhoBloco / 2)

        x = startX + fromIntegral coluna * tamanhoBloco
        y = startY - fromIntegral linha  * tamanhoBloco
