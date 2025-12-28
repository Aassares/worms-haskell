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
    desenhaMinhocas (minhocasEstado (wEstado worms)) (wDirecoes worms) (wMinhocaAtiva worms) (wArmaASerUtilizada worms) (wTicksAtaque worms) (wEstado worms) (wAssets worms), desenhaInterface worms 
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

-------------------------------------------------------------------------------

-- | Desenha a informação do jogo (Vida e Ícone da Arma)
desenhaInterface :: Worms -> Picture
desenhaInterface worms = Translate (-200) 185 $ Pictures [fundo, informacao]
    where
        -- 1. Dados da minhoca ativa
        estadoAtual = wEstado worms
        minhoca = (minhocasEstado estadoAtual) !! (wMinhocaAtiva worms)
        assets = wAssets worms
        
        -- 2. Texto da Vida
        textoVida = case vidaMinhoca minhoca of
            Viva v -> "Vida: " ++ show v
            Morta  -> "Morta"

        -- 3. Imagem da Arma Selecionada
        imgArma = imagemDaArma (wArmaASerUtilizada worms) assets

        -- 4. Layout (Fundo e Elementos)
        fundo = Color (makeColorI 0 0 0 150) $ rectangleSolid 300 50
        
        -- Desenhar o texto da vida à esquerda
        desenhoTexto = Translate (-130) (-10) $ Scale 0.2 0.2 $ Color white $ Text textoVida
        
        -- Desenhar o ícone da arma à direita (com escala reduzida para caber)
        desenhoIcone = Translate 80 0 $ Scale 0.7 0.7 imgArma

        informacao = Pictures [desenhoTexto, desenhoIcone]

-- | Função auxiliar que escolhe a imagem baseada na arma
imagemDaArma :: Maybe TipoArma -> Assets -> Picture
imagemDaArma Nothing _ = Blank  -- Se não houver arma, não mostra nada
imagemDaArma (Just arma) assets = case arma of
    Bazuca     -> imagemMissil assets      -- Usa o ícone do míssil/bazuca
    Mina       -> imagemMina assets        -- Usa o ícone da mina
    Dinamite   -> imagemDinamite assets    -- Usa o ícone da dinamite
    Jetpack    -> imagemMinhocaComJetPack assets -- Usa o sprite do jetpack
    Escavadora -> imagemMinhocaComEscavadora assets -- Usa o sprite da escavadora
    -- Se tiveres Teleporte ou outros, adiciona aqui
    _          -> Blank