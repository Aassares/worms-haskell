module Desenhar where

import Graphics.Gloss
import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Tarefa2
import Data.Maybe (isJust)

desenha :: Worms -> Picture
desenha worms = Pictures [
    desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaObjetos (objetosEstado (wEstado worms)) (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaMinhocas (minhocasEstado (wEstado worms)) (wDirecoes worms) (wMinhocaAtiva worms) (wArmaASerUtilizada worms) (wEstado worms) (wAssets worms), desenhaInterface worms
    ]

tamanhoBloco :: Float
tamanhoBloco = 70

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

desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Estado -> Assets -> Picture
desenhaMinhocas minhocas direcoes indiceAtivo armaSelecionada estado assets =
    Pictures [desenhaMinhoca m d (i == indiceAtivo) armaSelecionada estado assets
             | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Bool -> Maybe TipoArma -> Estado -> Assets -> Picture
desenhaMinhoca minhoca direcao ativa armaSelecionada estado assets = case posicaoMinhoca minhoca of
    Nothing -> Blank
    Just (l, c) ->
        let (x, y) = coordenadasElemento (mapaEstado estado) (l, c)
            esq = direcao `elem` [Oeste, Noroeste, Sudoeste]

            imgBase = if esq then imagemMinhocaEsquerda assets else imagemMinhocaDireita assets
            imgSalto = if esq then imagemMinhocaSaltarE assets else imagemMinhocaSaltarD assets

            imagemAcao = case armaSelecionada of
                Just Jetpack    -> imagemMinhocaComJetPack assets
                Just Bazuca     -> if esq then imagemMinhocaComBazucaE assets else imagemMinhocaComBazucaD assets
                Just Escavadora -> imagemMinhocaComEscavadora assets

                Just Mina       -> Pictures [imgBase, Translate (if esq then -20 else 20) 0 (Scale 0.5 0.5 (imagemMina assets))]
                Just Dinamite   -> Pictures [imgBase, Translate (if esq then -20 else 20) 0 (Scale 0.5 0.5 (imagemDinamite assets))]
                Nothing         -> imgBase

            imagemFinal = case vidaMinhoca minhoca of
                Morta -> imagemLapide assets
                Viva _ ->
                    if minhocaNoAr minhoca estado
                    then imgSalto

                    else if ativa && isJust armaSelecionada
                         then imagemAcao
                         else imgBase

            marcador = if ativa && (vidaMinhoca minhoca /= Morta)
                       then Translate 0 55 (Color white (Polygon [(0,0), (7,7), (-7,7)]))
                       else Blank

        in Translate x y (Pictures [imagemFinal, marcador])

desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [desenhaObjeto o mapa assets | o <- objetos]

desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture
desenhaObjeto (Barril pos explode) mapa assets =
    let (x, y) = coordenadasElemento mapa pos
    in Translate x y $ imagemBarril assets
desenhaObjeto (Disparo pos dir tipo tempo dono) mapa assets =
    let (x, y) = coordenadasElemento mapa pos
    in case tipo of
        Bazuca ->
            let angulo = direcaoParaAngulo dir
            in Translate x y $ Rotate angulo $ imagemMissil assets
        Mina ->
            Translate x y $ imagemMina assets
        Dinamite ->
            Translate x y $ imagemDinamite assets
        _ -> Blank

direcaoParaAngulo :: Direcao -> Float
direcaoParaAngulo Este = 0
direcaoParaAngulo Nordeste = -45
direcaoParaAngulo Norte = -90
direcaoParaAngulo Noroeste = -135
direcaoParaAngulo Oeste = 180
direcaoParaAngulo Sudoeste = 135
direcaoParaAngulo Sul = 90
direcaoParaAngulo Sudeste = 45

desenhaInterface :: Worms -> Picture
desenhaInterface worms = Translate (-200) 185 $ Pictures [fundo, informacao]
    where
        estadoAtual = wEstado worms
        minhoca = minhocasEstado estadoAtual !! wMinhocaAtiva worms
        assets = wAssets worms
        armaAtual = wArmaASerUtilizada worms 

        textoVida = case vidaMinhoca minhoca of
            Viva v -> "VIDA: " ++ show v
            Morta  -> "MORTA"

        textoMunicoes = obterMunicoes minhoca armaAtual

        imgArma = imagemDaArma armaAtual assets

        fundo = Color (makeColorI 0 0 0 150) $ rectangleSolid 300 50

        desenhoTexto = Translate (-130) (-10) $ Scale 0.10 0.10 $ Color white $ Text textoVida

        desenhoIcone = Translate 80 0 $ Scale 0.7 0.7 imgArma

        desenhoQtd = Translate 100 (-15) $ Scale 0.15 0.15 $ Color yellow $ Text textoMunicoes

        informacao = Pictures [desenhoTexto, desenhoIcone, desenhoQtd]

imagemDaArma :: Maybe TipoArma -> Assets -> Picture
imagemDaArma Nothing _ = Blank  
imagemDaArma (Just arma) assets = case arma of
    Bazuca -> imagemMissil assets   
    Mina -> imagemMina assets     
    Dinamite -> imagemDinamite assets   
    Jetpack -> imagemMinhocaComJetPack assets 
    Escavadora -> imagemMinhocaComEscavadora assets 
    _ -> Blank


obterMunicoes :: Minhoca -> Maybe TipoArma -> String
obterMunicoes _ Nothing = "" 
obterMunicoes m (Just arma) = case arma of
    Bazuca     -> show (bazucaMinhoca m)
    Mina       -> show (minaMinhoca m)
    Dinamite   -> show (dinamiteMinhoca m)
    Jetpack    -> show (jetpackMinhoca m)
    Escavadora -> show (escavadoraMinhoca m)