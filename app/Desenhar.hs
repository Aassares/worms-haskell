module Desenhar where

import Graphics.Gloss
import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Tarefa2
import Data.Maybe 
import Tarefa0_geral (encontraPosicaoMatriz, movePosicao)

desenha :: Worms -> Picture
desenha worms = case wCena worms of
    MenuPrincipal -> desenhaMenu (wAssets worms)
    
    SelecaoMapa   -> desenhaSelecao worms
    
    EmJogo        -> 
        let estado = wEstado worms
            mapa = mapaEstado estado
            assets = wAssets worms
            dim = dimensaoMatriz mapa 
        in Pictures [
            desenhaMapa mapa dim assets,
            desenhaObjetos (objetosEstado estado) dim assets,
            desenhaMinhocas (minhocasEstado estado) (wDirecoes worms) (wMinhocaAtiva worms) 
                            (wArmaASerUtilizada worms) (wTimerAcao worms) 
                            (wDirecaoAcao worms) estado dim assets,
            desenhaExplosoes (wExplosoes worms) dim assets,
            desenhaInterface worms 
        ]

tamanhoBloco :: Float
tamanhoBloco = 70

coordenadasElemento :: Dimensao -> (Int, Int) -> (Float, Float)
coordenadasElemento (nLinhas, nColunas) (linha, coluna) = (x, y)
     where
        larguraTotal = fromIntegral nColunas * tamanhoBloco
        alturaTotal = fromIntegral nLinhas  * tamanhoBloco

        startX = -(larguraTotal / 2) + (tamanhoBloco / 2)
        startY = (alturaTotal / 2) - (tamanhoBloco / 2)

        x = startX + fromIntegral coluna * tamanhoBloco
        y = startY - fromIntegral linha  * tamanhoBloco

desenhaMapa :: Mapa -> Dimensao -> Assets -> Picture
desenhaMapa mapa dim assets = Pictures [desenhaElemento dim l c terreno assets |
                            (l, linha) <- zip [0..] mapa,
                            (c, terreno) <- zip [0..] linha]

desenhaElemento :: Dimensao -> Int -> Int -> Terreno -> Assets -> Picture
desenhaElemento dim linha coluna terreno assets =
    Translate x y (img terreno)
    where
        (x, y) = coordenadasElemento dim (linha, coluna)
        img Ar = Color (makeColorI 0 150 244 180) (rectangleSolid tamanhoBloco tamanhoBloco)
        img Terra = imagemTerra assets
        img Grama = imagemGrama assets 
        img Pedra = imagemPedra assets
        img Magma = imagemMagma assets
        img Agua = imagemAgua assets
        img Nuvem = imagemNuvem assets

desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Int -> Maybe Direcao -> Estado -> Dimensao -> Assets -> Picture
desenhaMinhocas minhocas direcoes indiceAtivo arma timer dirAcao estado dim assets =
    Pictures [desenhaMinhoca m d i (i == indiceAtivo) arma timer dirAcao estado dim assets
             | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Int -> Bool -> Maybe TipoArma -> Int -> Maybe Direcao -> Estado -> Dimensao -> Assets -> Picture
desenhaMinhoca minhoca direcaoLado indice ativa armaSel timer dirTiro estado dim assets = 
    case posicaoMinhoca minhoca of
        Nothing -> Blank
        Just pos -> 
            let (x, y) = coordenadasElemento dim pos
                esq = direcaoLado `elem` [Oeste, Noroeste, Sudoeste]
                imagemBase = case vidaMinhoca minhoca of
                    Morta -> imagemLapide assets
                    Viva _ -> decideImagemMinhoca esq ativa armaSel timer dirTiro minhoca estado assets
                
                marcador = if minhocaViva minhoca 
                           then Translate 0 50 $ desenhaGema indice ativa 
                           else Blank
                           
            in Translate x y $ Pictures [imagemBase, marcador]

decideImagemMinhoca :: Bool -> Bool -> Maybe TipoArma -> Int -> Maybe Direcao -> Minhoca -> Estado -> Assets -> Picture
decideImagemMinhoca esq ativa armaSel timer dirTiro minhoca estado assets
    | magmaInf = if esq then imagemMinhocaQueimarE assets else imagemMinhocaQueimarD assets 

    | ativa && isJust armaSel && timer > 0 = 
        let arma = fromJust armaSel
            dir = fromMaybe (if esq then Oeste else Este) dirTiro
            miraEsq = if dir `elem` [Norte, Sul] then esq 
                      else dir `elem` [Oeste, Noroeste, Sudoeste]
            anguloBase = direcaoParaAngulo dir
            angulo = if dir `elem` [Norte, Sul] 
                     then (if miraEsq then -anguloBase else anguloBase) 
                     else 0

        in case arma of
            Bazuca -> Rotate angulo (if miraEsq then imagemMinhocaComBazucaE assets else imagemMinhocaComBazucaD assets)
            Jetpack -> if miraEsq then imagemMinhocaComJetPackE assets else imagemMinhocaComJetPackD assets
            Escavadora -> if miraEsq then imagemMinhocaComEscavadoraE assets else imagemMinhocaComEscavadoraD assets
            Mina -> imagemMinhocaComMina assets
            Dinamite -> imagemMinhocaComDinamite assets
            Excalibur -> imagemMinhocaExcalibur assets 

    | minhocaNoAr minhoca estado = if esq then imagemMinhocaSaltarE assets else imagemMinhocaSaltarD assets

    | otherwise = if esq then imagemMinhocaEsquerda assets else imagemMinhocaDireita assets

    where magmaInf = case posicaoMinhoca minhoca of 
                        Nothing -> False 
                        Just pos -> encontraPosicaoMatriz (movePosicao Sul pos) (mapaEstado estado) == Just Magma 

desenhaObjetos :: [Objeto] -> Dimensao -> Assets -> Picture
desenhaObjetos objetos dim assets = Pictures [desenhaObjeto o dim assets | o <- objetos]

desenhaObjeto :: Objeto -> Dimensao -> Assets -> Picture
desenhaObjeto (Barril pos explode) dim assets =
    let (x, y) = coordenadasElemento dim pos
    in Translate x y $ if explode then imagemBarrilExplode assets else imagemBarril assets 
desenhaObjeto (Disparo pos dir tipo _ _) dim assets =
    let (x, y) = coordenadasElemento dim pos
        angulo = direcaoParaAngulo dir
    in case tipo of
        Bazuca -> Translate x y $ Rotate angulo $ imagemMissil assets
        Mina -> Translate x y $ Rotate (angulo + 90) $ imagemMina assets   
        Dinamite -> Translate x y $ Rotate (angulo + 90) $ imagemDinamite assets 
        Excalibur -> Translate x y $ Rotate angulo $ imagemCorte assets
        _ -> Blank
desenhaObjeto (ItemEspada pos) dim assets =
    let (x, y) = coordenadasElemento dim pos
    in Translate x y (imagemEspadaItem assets)

direcaoParaAngulo :: Direcao -> Float
direcaoParaAngulo Este = 0
direcaoParaAngulo Nordeste = -45
direcaoParaAngulo Norte = -90
direcaoParaAngulo Noroeste = -135
direcaoParaAngulo Oeste = 180
direcaoParaAngulo Sudoeste = 135
direcaoParaAngulo Sul = 90
direcaoParaAngulo Sudeste = 45

desenhaExplosoes :: [(Posicao, Int)] -> Dimensao -> Assets -> Picture
desenhaExplosoes explosoes dim assets = 
    Pictures [desenhaExplosao pos t dim assets | (pos, t) <- explosoes]

desenhaExplosao :: Posicao -> Int -> Dimensao -> Assets -> Picture
desenhaExplosao pos t dim assets =
    let (x, y) = coordenadasElemento dim pos
        alpha = fromIntegral t / 10.0 
    in Translate x y $ Color (makeColor 1.0 1.0 1.0 alpha) $ imagemExplosao assets

corDaMinhoca :: Int -> Color
corDaMinhoca 0 = red
corDaMinhoca 1 = azure
corDaMinhoca 2 = orange
corDaMinhoca 3 = green
corDaMinhoca _ = white

desenhaGema :: Int -> Bool -> Picture
desenhaGema indice ativa = Pictures [
    if ativa then Color (withAlpha 0.3 white) $ thickCircle 0 15 else Blank,
    Color (if ativa then white else (corDaMinhoca indice)) $ Rotate 45 $ rectangleWire 14 14,
    Color (corDaMinhoca indice) $ Rotate 45 $ rectangleSolid 10 10,
    Translate 2 2 $ Color (withAlpha 0.6 white) $ rectangleSolid 3 3
    ]

desenhaInterface :: Worms -> Picture
desenhaInterface worms = Pictures [
    Translate posX (posY - (fromIntegral i * 35)) (desenhaBarra i m (i == indiceAtivo) armaParaEstaMinhoca assets)
    | (i, m) <- zip [0..] listaMinhocas,
      let armaParaEstaMinhoca = if i == indiceAtivo then armaAtual else Nothing
    ]
    where
        listaMinhocas = minhocasEstado (wEstado worms) 
        indiceAtivo = wMinhocaAtiva worms    
        armaAtual = wArmaASerUtilizada worms 
        assets = wAssets worms
        mapa = mapaEstado (wEstado worms)
        dimensao = dimensaoMatriz mapa 
        (x, y) = coordenadasElemento dimensao (0, 0) 
        posX = x + 100 
        posY = y - 50

desenhaBarra :: Int -> Minhoca -> Bool -> Maybe TipoArma -> Assets -> Picture
desenhaBarra indice m ativa arma assets = Pictures [
    Translate (-70) 0 $ desenhaGema indice ativa, 
    desenhoVida, 
    desenhoIcone, 
    desenhoQtd
    ]
    where
        vidaAtual = case vidaMinhoca m of
            Viva v -> fromIntegral v
            Morta -> 0
        
        corVida | vidaAtual > 75 = green
                | vidaAtual > 50 = yellow
                | vidaAtual > 25 = orange
                | vidaAtual > 0  = red
                | otherwise = greyN 0.5
        
        desenhoVida = Pictures [
                Color black (rectangleWire 104 14),
                Translate ((vidaAtual - 100) / 2 ) 0 $ Color corVida (rectangleSolid vidaAtual 10)
            ]

        textoMunicoes = obterMunicoes m arma
        imgArma = imagemDaArma arma assets
        desenhoIcone = Translate 80 0 $ Scale 0.4 0.4 imgArma
        desenhoQtd = Translate 110 (-5) $ Scale 0.15 0.15 $ Color white $ Text textoMunicoes

imagemDaArma :: Maybe TipoArma -> Assets -> Picture
imagemDaArma Nothing _ = Blank  
imagemDaArma (Just arma) assets = case arma of
    Bazuca -> imagemMinhocaComBazucaD assets   
    Mina -> imagemMinhocaComMina assets     
    Dinamite -> imagemMinhocaComDinamite assets   
    Jetpack -> imagemMinhocaComJetPackD assets 
    Escavadora -> imagemMinhocaComEscavadoraD assets
    Excalibur -> imagemMinhocaExcalibur assets 

obterMunicoes :: Minhoca -> Maybe TipoArma -> String
obterMunicoes _ Nothing = "" 
obterMunicoes m (Just arma) = case arma of
    Bazuca -> show (bazucaMinhoca m)
    Mina -> show (minaMinhoca m)
    Dinamite -> show (dinamiteMinhoca m)
    Jetpack -> show (jetpackMinhoca m)
    Escavadora -> show (escavadoraMinhoca m)
    Excalibur -> show (excaliburMinhoca m)

desenhaMenu :: Assets -> Picture
desenhaMenu assets = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    Translate (-350) 100 $ Scale 0.6 0.6 $ Color white $ Text "Wormy",
    Translate (-300) (-50) $ Scale 0.3 0.3 $ Color white $ Text "Press Enter...",
    Translate 0 (-200) $ Scale 3 3 $ desenhaGema 0 True
    ]

desenhaSelecao :: Worms -> Picture
desenhaSelecao worms = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    
    Translate 0 350 $ Scale 0.5 0.5 $ Color white $ Text "SELECT MAP",

    Pictures [ desenhaThumbnail (listaImagens !! i) i (wIndiceMapa worms) 
             | i <- [0 .. 6] ] -- Faz isto para os 7 mapas (índices 0 a 6)
    ,
    Translate 0 (-350) $ Scale 0.2 0.2 $ Color white $ Text "Use Arrows to Navigate / Enter to Select"
    ]
    where
        listaImagens = imagensMapas (wAssets worms)

-- Função auxiliar que calcula a posição de cada mapa
desenhaThumbnail :: Picture -> Int -> Int -> Picture
desenhaThumbnail img indice indiceSelecionado = 
    Translate posX posY $ Pictures [moldura, imagem]
    where
        -- Lógica de Posicionamento (Grelha 3 em cima, 4 em baixo)
        (posX, posY) 
            | indice < 3 =  -- LINHA DE CIMA (3 Mapas)
                let largura = 400 
                    inicioX = -400 
                in (inicioX + (fromIntegral indice * largura), 100)
            
            | otherwise =   -- LINHA DE BAIXO (4 Mapas)
                let iBaixo = indice - 3 
                    largura = 350
                    inicioX = -525 
                in (inicioX + (fromIntegral iBaixo * largura), -150)

        -- Se este for o mapa selecionado, desenha moldura Amarela, senão Branca transparente
        moldura = if indice == indiceSelecionado
                  then Color yellow $ rectangleSolid 320 180 -- Moldura de destaque
                  else Color (withAlpha 0.2 white) $ rectangleSolid 310 170

        imagem = Scale 0.27 0.27 img