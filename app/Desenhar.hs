module Desenhar where

import Graphics.Gloss
import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Tarefa2
import Data.Maybe 

desenha :: Worms -> Picture
desenha worms = Pictures [
    desenhaMapa (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaObjetos (objetosEstado (wEstado worms)) (mapaEstado (wEstado worms)) (wAssets worms),
    desenhaMinhocas 
        (minhocasEstado (wEstado worms)) 
        (wDirecoes worms) 
        (wMinhocaAtiva worms) 
        (wArmaASerUtilizada worms) 
        (wTimerAcao worms) 
        (wDirecaoAcao worms) 
        (wEstado worms)      
        (wAssets worms),
    desenhaInterface worms,
    desenhaExplosoes (wExplosoes worms) (mapaEstado (wEstado worms)) (wAssets worms)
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

desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Int -> Maybe Direcao -> Estado -> Assets -> Picture
desenhaMinhocas minhocas direcoes indiceAtivo armaSelecionada timer direcaoTiro estado assets =
    Pictures [desenhaMinhoca m d (i == indiceAtivo) armaSelecionada timer direcaoTiro estado assets
             | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

desenhaMinhoca :: Minhoca -> Direcao -> Bool -> Maybe TipoArma -> Int -> Maybe Direcao -> Estado -> Assets -> Picture
desenhaMinhoca minhoca direcaoLado ativa armaSelecionada timer direcaoTiro estado assets = case posicaoMinhoca minhoca of
    Nothing -> Blank
    Just (l, c) ->
        let (x, y) = coordenadasElemento (mapaEstado estado) (l, c)
            esq = direcaoLado `elem` [Oeste, Noroeste, Sudoeste]
            
            imgBase = if esq then imagemMinhocaEsquerda assets 
                      else imagemMinhocaDireita assets
            imgSalto = if esq then imagemMinhocaSaltarE assets 
                       else imagemMinhocaSaltarD assets

            imagemAcao = case armaSelecionada of
                Just Bazuca -> 
                    let dirFinal = fromMaybe direcaoLado direcaoTiro 
                        angulo = direcaoParaAngulo dirFinal
                        imgBazuca = if esq then imagemMinhocaComBazucaE assets 
                                    else imagemMinhocaComBazucaD assets
                        anguloFinal = if esq then angulo + 180 else angulo
                    in Rotate anguloFinal imgBazuca

                Just Escavadora -> if esq then imagemMinhocaComEscavadoraE assets 
                                   else imagemMinhocaComEscavadoraD assets

                Just Jetpack -> if esq then imagemMinhocaComJetPackE assets 
                                else imagemMinhocaComJetPackD assets

                Just Dinamite -> imagemMinhocaComDinamite assets 

                Just Mina -> imagemMinhocaComMina assets 

                _ -> imgBase

            imagemFinal = case vidaMinhoca minhoca of
                Morta -> imagemLapide assets
                Viva _ ->
                    if ativa && isJust armaSelecionada && timer > 0 then imagemAcao
                    else if minhocaNoAr minhoca estado then imgSalto
                    else imgBase

        in Translate x y imagemFinal

desenhaObjetos :: [Objeto] -> Mapa -> Assets -> Picture
desenhaObjetos objetos mapa assets = Pictures [desenhaObjeto o mapa assets | o <- objetos]

desenhaObjeto :: Objeto -> Mapa -> Assets -> Picture
desenhaObjeto (Barril pos explode) mapa assets =
    let (x, y) = coordenadasElemento mapa pos
    in Translate x y $ if explode then imagemBarrilExplode assets else imagemBarril assets 
desenhaObjeto (Disparo pos dir tipo tempo dono) mapa assets =
    let (x, y) = coordenadasElemento mapa pos
        anguloBase = direcaoParaAngulo dir
    in case tipo of
        Bazuca ->
            Translate x y $ Rotate anguloBase $ imagemMissil assets
        Mina ->
            let anguloMina = anguloBase + 90
            in Translate x y $ Rotate anguloMina $ imagemMina assets   
        Dinamite ->
            let anguloDinamite = anguloBase + 90
            in Translate x y $ Rotate anguloDinamite $ imagemDinamite assets 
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

desenhaExplosoes :: [(Posicao, Int)] -> Mapa -> Assets -> Picture
desenhaExplosoes explosoes mapa assets = 
    Pictures [desenhaExplosao pos t mapa assets | (pos, t) <- explosoes]

desenhaExplosao :: Posicao -> Int -> Mapa -> Assets -> Picture
desenhaExplosao pos t mapa assets =
    let (x, y) = coordenadasElemento mapa pos
        alpha = fromIntegral t / 10.0 
    in Translate x y $ Color (makeColor 1.0 1.0 1.0 alpha) $ imagemExplosao assets


desenhaInterface :: Worms -> Picture
desenhaInterface worms = Pictures [
    Translate posX (posY - (fromIntegral i * 55)) (desenhaBarra m armaParaEstaMinhoca assets)
    | (i, m) <- zip [0..] listaMinhocas,
      let armaParaEstaMinhoca = if i == indiceAtivo then armaAtual else Nothing
    ]
    where
        listaMinhocas = minhocasEstado (wEstado worms)
        indiceAtivo = wMinhocaAtiva worms     -- <--- Índice da minhoca que está a jogar agora
        armaAtual = wArmaASerUtilizada worms  -- <--- Arma que o jogador escolheu
        
        assets = wAssets worms
        mapa = mapaEstado (wEstado worms)
        
        (x, y) = coordenadasElemento mapa (0, 0)
        
        posX = x + 150 
        posY = y - 70


desenhaBarra :: Minhoca -> Maybe TipoArma -> Assets -> Picture
desenhaBarra m arma assets = Pictures [ desenhoVida, desenhoIcone, desenhoQtd]
    where
        
        vidaAtual = case vidaMinhoca m of
            Viva v -> v
            Morta  -> 0

        
        imgVida = case vidaAtual of
            v | v > 75 -> barraVerde assets    -- Verde se > 75
            v | v > 50 -> barraAmarela assets  -- Amarela se > 50
            v | v > 25 -> barraLaranja assets  -- Laranja se > 25
            v | v > 0 ->  barraVermelha assets -- Vermelha se < 25 
            v | v == 0 -> barraMorta assets    -- Morta 

        textoMunicoes = obterMunicoes m arma
        imgArma = imagemDaArma arma assets

        --fundo = Color (makeColorI 0 0 0 150) $ rectangleSolid 300 50

        
        desenhoVida = Translate 0 0 $ Scale 1.0 1.0 imgVida 

       
        desenhoIcone = Translate 170 48 $ Scale 0.6 0.6 imgArma

        desenhoQtd = Translate 200 38 $ Scale 0.12 0.12 $ Color yellow $ Text textoMunicoes

imagemDaArma :: Maybe TipoArma -> Assets -> Picture
imagemDaArma Nothing _ = Blank  
imagemDaArma (Just arma) assets = case arma of
    Bazuca -> imagemMissil assets   
    Mina -> imagemMina assets     
    Dinamite -> imagemDinamite assets   
    Jetpack -> imagemMinhocaComJetPackD assets 
    Escavadora -> imagemMinhocaComEscavadoraD assets 
    _ -> Blank

obterMunicoes :: Minhoca -> Maybe TipoArma -> String
obterMunicoes _ Nothing = "" 
obterMunicoes m (Just arma) = case arma of
    Bazuca     -> show (bazucaMinhoca m)
    Mina       -> show (minaMinhoca m)
    Dinamite   -> show (dinamiteMinhoca m)
    Jetpack    -> show (jetpackMinhoca m)
    Escavadora -> show (escavadoraMinhoca m)


