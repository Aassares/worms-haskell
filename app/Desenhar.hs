module Desenhar where

import Graphics.Gloss

import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Graphics.Gloss (makeColor, rectangleSolid)

-- | Função que desenha o estado do jogo no Gloss.
desenha :: Worms -> Picture
desenha worms = Pictures [
    desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaMinhocas (minhocasEstado (wEstado worms)) (wDirecoes worms) (wMinhocaAtiva worms) (wArmaASerUtilizada worms) (mapaEstado (wEstado worms)) (wAssets worms), 
    desenhaObjetos (objetosEstado (wEstado worms)) (mapaEstado (wEstado worms)) (wAssets worms)
    ]

tamanhoBloco :: Float
tamanhoBloco = 70

desenhaMapa :: Mapa -> Assets -> Picture
desenhaMapa mapa assets = Pictures [desenhaElemento mapa l c terreno assets | 
                            (l, linha) <- zip [0..] mapa, 
                            (c, terreno) <- zip [0..] linha
                            ]
               -- where
                 --   dimensao = dimensaoMatriz mapa

desenhaElemento :: Mapa -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento mapa linha coluna terreno assets =
    Translate x y (imagemTerreno terreno)
    where
        (x, y) = coordenadasElemento mapa (linha, coluna)

        imagemTerreno :: Terreno -> Picture
        imagemTerreno Ar = Blank
        imagemTerreno Terra = imagemTerra assets
        imagemTerreno Pedra = imagemPedra assets 
        imagemTerreno Agua = imagemAgua assets 


desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Mapa -> Assets -> Picture 
desenhaMinhocas minhocas direcoes indiceAtivo armaSelecionada mapa assets = 
    Pictures [desenhaMinhoca m d (i == indiceAtivo) armaSelecionada mapa assets | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Bool -> Maybe TipoArma -> Mapa -> Assets -> Picture 
desenhaMinhoca minhoca direcao ativa armaSelecionada mapa assets = case posicaoMinhoca minhoca of 
    Nothing -> Blank 
    Just (l, c) -> 
        let (x, y) = coordenadasElemento mapa (l, c) 
            imgBase 
                | not ativa = if direcao == Oeste then imagemMinhocaEsquerda assets else imagemMinhocaDireita assets
                | otherwise = case armaSelecionada of
                    Just Jetpack    -> imagemMinhocaComJetPack assets
                    Just Escavadora -> imagemMinhocaComEscavadora assets
                    Just Bazuca     -> imagemMinhocaComBazuca assets
                    -- Se não tiver arma especial ou for outra, usa a normal virada para o lado certo
                    _               -> if direcao == Oeste || direcao == Noroeste || direcao == Sudoeste
                                       then imagemMinhocaEsquerda assets 
                                       else imagemMinhocaDireita assets
            
            marcador = if ativa then Translate 0 50 (Color green (Polygon [(0,0), (10,10), (-10,10)])) else Blank
      
            
        in 
            Translate x y (Pictures [imgBase, marcador])


estaNoAr :: Posicao -> Mapa -> Bool 
estaNoAr (l, c) mapa = 
    case encontraPosicaoMatriz (l + 1,c) mapa of 
        Just Ar -> True 
        Just Agua -> True
        Nothing -> True 
        _ -> False 

{--
escolheDirecao :: Direcao -> Assets -> Picture 
escolheDirecao d assets | d == Oeste || d == Noroeste || d == Sudoeste = imagemMinhocaEsquerda assets
                        | otherwise = imagemMinhocaDireita assets 
--}

desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [desenhaObjeto o mapa assets | o <- objetos]


desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture 
desenhaObjeto (Barril (l, c) explode) mapa assets = 
    let (x, y) = coordenadasElemento mapa (l, c) 
        img = if explode then color red (Circle 20) else imagemBarril assets
    in 
        Translate x y img 

desenhaObjeto (Disparo (l, c) dir tipo _ _) mapa assets = 
    let (x, y) = coordenadasElemento mapa (l, c) 
        img = case tipo of
            Bazuca   -> imagemMissil assets -- Roda a imagem se necessário com 'Rotate'
            Mina     -> imagemMina assets
            Dinamite -> imagemDinamite assets
            _        -> Circle 10 -- Fallback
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
