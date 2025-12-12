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
                where
                    dimensao = dimensaoMatriz mapa

desenhaElemento :: Mapa -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento mapa linha coluna terreno assets =
    Translate x y (imagemTerreno terreno)
    where
        (x, y) = coordenadasElemento mapa (linha, coluna)

        imagemTerreno :: Terreno -> Picture
        imagemTerreno Ar = imagemAr assets
        imagemTerreno Terra = imagemTerra assets
        imagemTerreno Pedra = imagemPedra assets 
        imagemTerreno Agua = imagemAgua assets 

---------------------------------------------------------------------------------------------------------------------------------------------------------------------
desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Mapa -> Assets -> Picture 
desenhaMinhocas minhocas direcoes indiceAtivo armaSelecionada mapa assets = Pictures [desenhaMinhoca m d (i == indiceAtivo) armaSelecionada mapa assets | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Bool -> Maybe TipoArma -> Mapa -> Assets -> Picture 
desenhaMinhoca minhoca direcao ativa armaSelecionada mapa assets = case posicaoMinhoca minhoca of 
    Nothing -> Blank 
    Just (l, c) -> 
        let (x, y) = coordenadasElemento mapa (l, c) 
            img =    if ativa then case armaSelecionada of 
                                  Just Jetpack -> imagemMinhocaComJetPack assets
                                  Just Escavadora -> imagemMinhocaComEscavadora assets 
                                  _ -> imagemNormal 
                     else imagemNormal 
                
            imagemNormal = if estaNoAr (l, c) mapa
                  then imagemMinhocaSaltar assets 
                  else escolheDirecao direcao assets 
        in Translate x y img


estaNoAr :: Posicao -> Mapa -> Bool 
estaNoAr (l, c) mapa = 
    case encontraPosicaoMatriz (l + 1,c) mapa of 
        Just Ar -> True 
        Just Agua -> True
        Nothing -> True 
        _ -> False 


escolheDirecao :: Direcao -> Assets -> Picture 
escolheDirecao d assets | d == Oeste || d == Noroeste || d == Sudoeste = imagemMinhocaEsquerda assets
                        | otherwise = imagemMinhocaDireita assets 

-------------------------------------------------------------------------------------------------------------------------------------------------------------------

desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [desenhaObjeto o mapa assets | o <- objetos]

desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture 
desenhaObjeto (Barril (l, c) explode) mapa assets = 
    let (x, y) = coordenadasElemento mapa (l, c) 
        img = if explode then color red (Circle 20) else imagemBarril assets
    in 
        Translate x y img 
desenhaObjeto (Disparo (l, c) _ tp _ _) mapa assets = 
    let (x, y) = coordenadasElemento mapa (l, c) 
        img = case tp of 
            Mina -> imagemMina assets 
            _ -> undefined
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
