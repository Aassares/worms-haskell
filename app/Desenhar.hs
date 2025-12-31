{-|
Module      : Desenhar
Description : Renderização gráfica do jogo utilizando a biblioteca Gloss.
Copyright   : (c) António Assares & César Barbosa, 2025

Este módulo é responsável por converter o estado interno do jogo (@Worms@) numa representação 
visual (@Picture@). Implementa as **Tarefas 5 e 6**, focando-se na experiência do utilizador.

== Racional da Tática do Bot (Tarefa 4)
A inteligência artificial (implementada em 'Tarefa4') utiliza uma __hierarquia de prioridades__ para decidir 
a melhor jogada em cada tick:

1. **Ataque a Barris**: Procura barris próximos de inimigos usando /raycasting/. Se um barril puder ser 
   detonado com a @Bazuca@ para causar dano em área, esta é a prioridade máxima.
2. **Combate Direto**: Dispara contra inimigos visíveis (até 30 unidades de distância).
3. **Escavação**: Usa a @Escavadora@ ou @Bazuca@ para destruir terreno e abrir caminho.
4. **Suicídio Tático**: Se uma minhoca estiver presa, o bot tenta movê-la para a @Agua@ ou para fora 
   do mapa, libertando o turno para unidades mais úteis.

== Funcionalidades da Interface (Tarefas 5 e 6)
A interface foi expandida com funcionalidades além do enunciado base para melhorar a imersão:

* **Sistema de Cenas**: Navegação entre @MenuPrincipal@, @SelecaoMapa@, @Controles@ e @Creditos@.
* **Feedback Dinâmico**: 
    * Barras de vida que mudam de cor (Verde -> Amarelo -> Laranja -> Vermelho).
    * Gemas coloridas sobre as minhocas para identificação rápida por índice.
* **Sprites de Estado**: Animações para saltar, queimar em @Magma@ e miras de armas.

=== Desafios Associados
* **Mapeamento de Coordenadas**: O cálculo em 'coordenadasElemento' foi essencial para transpor a matriz 
  do jogo para o referencial cartesiano do @Gloss@, onde (0,0) é o centro.
* **Persistência de Explosões**: Como a física remove objetos instantaneamente, o campo @wExplosoes@ 
  no record @Worms@ permite que o efeito visual dure vários frames.
-}
module Desenhar where

import Graphics.Gloss
import Worms
import Labs2025
import Tarefa0_2025
import Tarefa0_geral
import Tarefa2
import Data.Maybe
import Tarefa0_geral
import Graphics.Gloss (yellow, Picture (Translate))

-- | Função principal que seleciona o que desenhar com base na cena atual.
desenha :: Worms -> Picture
desenha worms = case wCena worms of
    MenuPrincipal -> desenhaMenu (wAssets worms)
    SelecaoMapa -> desenhaSelecao worms
    Controles -> desenhaControles (wAssets worms)
    Creditos -> desenhaCreditos (wAssets worms)
    EmJogo ->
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

-- | Tamanho em pixéis de cada bloco do mapa.
tamanhoBloco :: Float
tamanhoBloco = 70

-- | Converte uma posição (linha, coluna) da matriz em coordenadas (x, y) do Gloss.
--
-- === Exemplo de Cálculo:
-- @
-- x = startX + coluna * tamanhoBloco
-- y = startY - linha  * tamanhoBloco
-- @
coordenadasElemento :: Dimensao -> (Int, Int) -> (Float, Float)
coordenadasElemento (nLinhas, nColunas) (linha, coluna) = (x, y)
     where
        larguraTotal = fromIntegral nColunas * tamanhoBloco
        alturaTotal = fromIntegral nLinhas  * tamanhoBloco

        startX = -(larguraTotal / 2) + (tamanhoBloco / 2)
        startY = (alturaTotal / 2) - (tamanhoBloco / 2)

        x = startX + fromIntegral coluna * tamanhoBloco
        y = startY - fromIntegral linha  * tamanhoBloco

-- | Itera sobre a matriz do mapa e desenha cada célula de terreno.
desenhaMapa :: Mapa -> Dimensao -> Assets -> Picture
desenhaMapa mapa dim assets = Pictures [desenhaElemento dim l c terreno assets |
                            (l, linha) <- zip [0..] mapa,
                            (c, terreno) <- zip [0..] linha]

-- | Desenha um bloco de terreno específico na sua posição calculada.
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

-- | Desenha todas as minhocas presentes no estado.
desenhaMinhocas :: [Minhoca] -> [Direcao] -> Int -> Maybe TipoArma -> Int -> Maybe Direcao -> Estado -> Dimensao -> Assets -> Picture
desenhaMinhocas minhocas direcoes indiceAtivo arma timer dirAcao estado dim assets =
    Pictures [desenhaMinhoca m d i (i == indiceAtivo) arma timer dirAcao estado dim assets
             | ((m,d), i) <- zip (zip minhocas direcoes) [0..]]

-- | Desenha uma única minhoca, incluindo o sprite correto e a gema identificadora.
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

-- | Lógica heurística para decidir qual sprite a minhoca deve usar (queimar, saltar, mirar, etc).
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

-- | Renderiza a lista de objetos (Barris, Disparos e Itens).
desenhaObjetos :: [Objeto] -> Dimensao -> Assets -> Picture
desenhaObjetos objetos dim assets = Pictures [desenhaObjeto o dim assets | o <- objetos]

-- | Desenha um objeto individual, aplicando rotações se for um projétil.
desenhaObjeto :: Objeto -> Dimensao -> Assets -> Picture
desenhaObjeto (Barril pos explode) dim assets =
    let (x, y) = coordenadasElemento dim pos
    in Translate x y $ if explode then imagemBarrilExplode assets else imagemBarril assets
desenhaObjeto (Disparo pos dir tipo tempo _) dim assets =
    let (x, y) = coordenadasElemento dim pos
        angulo = direcaoParaAngulo dir
        
        imagemBase = case tipo of
            Bazuca -> Rotate angulo $ imagemMissil assets
            Mina -> Rotate (angulo + 90) $ imagemMina assets
            Dinamite -> Rotate (angulo + 90) $ imagemDinamite assets
            Excalibur -> Rotate angulo $ imagemCorte assets
            _ -> Blank

        desenhoTimer = case tempo of
            Just t -> Translate (-10) 25 $ Scale 0.12 0.12 $ Color red $ Text (show t)
            Nothing -> Blank 

    in Translate x y $ Pictures [imagemBase, desenhoTimer]
desenhaObjeto (ItemEspada pos) dim assets =
    let (x, y) = coordenadasElemento dim pos
    in Translate x y (imagemEspadaItem assets)

-- | Converte o tipo @Direcao@ para um valor em graus para a função @Rotate@ do Gloss.
direcaoParaAngulo :: Direcao -> Float
direcaoParaAngulo Este = 0
direcaoParaAngulo Nordeste = -45
direcaoParaAngulo Norte = -90
direcaoParaAngulo Noroeste = -135
direcaoParaAngulo Oeste = 180
direcaoParaAngulo Sudoeste = 135
direcaoParaAngulo Sul = 90
direcaoParaAngulo Sudeste = 45

-- | Desenha o rasto visual das explosões persistentes.
desenhaExplosoes :: [(Posicao, Int)] -> Dimensao -> Assets -> Picture
desenhaExplosoes explosoes dim assets =
    Pictures [desenhaExplosao pos t dim assets | (pos, t) <- explosoes]

-- | Desenha uma explosão individual com transparência baseada no tempo restante.
desenhaExplosao :: Posicao -> Int -> Dimensao -> Assets -> Picture
desenhaExplosao pos t dim assets =
    let (x, y) = coordenadasElemento dim pos
        alpha = fromIntegral t / 10.0
    in Translate x y $ Color (makeColor 1.0 1.0 1.0 alpha) $ imagemExplosao assets

-- | Mapeia o índice de uma minhoca para uma cor específica na UI.
corDaMinhoca :: Int -> Color
corDaMinhoca 0 = red
corDaMinhoca 1 = blue
corDaMinhoca 2 = green
corDaMinhoca 3 = orange
corDaMinhoca _ = white

-- | Desenha a gema de identificação (paralelogramo) que flutua sobre a minhoca.
desenhaGema :: Int -> Bool -> Picture
desenhaGema indice ativa = Pictures [
    if ativa then Color (withAlpha 0.3 white) $ thickCircle 0 15 else Blank,
    Color (if ativa then white else corDaMinhoca indice) $ Rotate 45 $ rectangleWire 14 14,
    Color (corDaMinhoca indice) $ Rotate 45 $ rectangleSolid 10 10,
    Translate 2 2 $ Color (withAlpha 0.6 white) $ rectangleSolid 3 3
    ]

-- | Desenha o HUD (Heads-Up Display) com as barras de vida e munições de todas as minhocas.
desenhaInterface :: Worms -> Picture
desenhaInterface worms = Pictures (
    [ Translate posX (posY - (fromIntegral i * 35)) (desenhaBarra i m (i == indiceAtivo) armaParaEstaMinhoca assets)
    | (i, m) <- zip [0..] listaMinhocas,
      let armaParaEstaMinhoca = if i == indiceAtivo then armaAtual else Nothing
    ] 
    ++ [Translate 600 (-500) $ Scale 0.15 0.15 $ Color black $ Text "Press [M] to return to Menu"]
    )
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

-- | Desenha a barra de vida individual e o ícone da arma selecionada para o HUD.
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

-- | Retorna o sprite da arma selecionada para visualização na interface.
imagemDaArma :: Maybe TipoArma -> Assets -> Picture
imagemDaArma Nothing _ = Blank
imagemDaArma (Just arma) assets = case arma of
    Bazuca -> imagemMinhocaComBazucaD assets
    Mina -> imagemMinhocaComMina assets
    Dinamite -> imagemMinhocaComDinamite assets
    Jetpack -> imagemMinhocaComJetPackD assets
    Escavadora -> imagemMinhocaComEscavadoraD assets
    Excalibur -> imagemMinhocaExcalibur assets

-- | Converte a quantidade de munição de uma minhoca numa string para o HUD.
obterMunicoes :: Minhoca -> Maybe TipoArma -> String
obterMunicoes _ Nothing = ""
obterMunicoes m (Just arma) = case arma of
    Bazuca -> show (bazucaMinhoca m)
    Mina -> show (minaMinhoca m)
    Dinamite -> show (dinamiteMinhoca m)
    Jetpack -> show (jetpackMinhoca m)
    Escavadora -> show (escavadoraMinhoca m)
    Excalibur -> show (excaliburMinhoca m)

-- | Desenha o ecrã do Menu Principal.
desenhaMenu :: Assets -> Picture
desenhaMenu assets = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    Translate (-250) 150 $ Scale 0.8 0.8 $ Color white $ Text "WORMYS",
    Translate (-200) 0 $ Scale 0.2 0.2 $ Color yellow $ Text "[Enter] Play Game",
    Translate (-200) (-60) $ Scale 0.2 0.2 $ Color cyan $ Text "[C] Controls",
    Translate (-200) (-120)$ Scale 0.2 0.2 $ Color cyan $ Text "[R] Credits",
    Translate 0 (-250) $ Scale 2 2 $ desenhaGema 0 True
    ]

-- | Desenha o ecrã de Seleção de Mapa com as miniaturas interativas.
desenhaSelecao :: Worms -> Picture
desenhaSelecao worms = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    Translate (-700) 300 $ Scale 0.5 0.5 $ Color white $ Text "Select the map:",
    Pictures [desenhaThumbnail (listaImagens !! i) i (wIndiceMapa worms) | i <- [0 .. 6]],
    Translate 0 (-350) $ Scale 0.2 0.2 $ Color white $ Text "Use Arrows [->] [<-] / Enter to Select",
    Translate 0 (-425) $ Scale 0.2 0.2 $ Color yellow $ Text "Press [M] to return to Menu"
    ]
    where
        listaImagens = imagensMapas (wAssets worms)

-- | Desenha uma miniatura individual no menu de seleção, destacando a selecionada.
desenhaThumbnail :: Picture -> Int -> Int -> Picture
desenhaThumbnail img indice indiceSelecionado =
    Translate posX posY $ Pictures [moldura, imagem]
    where
        (posX, posY)
            | indice < 3 =
                let largura = 400
                    inicioX = -400
                in (inicioX + (fromIntegral indice * largura), 100)

            | otherwise =
                let iBaixo = indice - 3
                    largura = 350
                    inicioX = -525
                in (inicioX + (fromIntegral iBaixo * largura), -150)

        moldura = if indice == indiceSelecionado
                  then Color yellow $ rectangleSolid 280 150
                  else Color (withAlpha 0.2 white) $ rectangleSolid 290 160

        imagem = Scale 0.27 0.27 img

-- | Desenha o ecrã de Controlos.
desenhaControles :: Assets -> Picture
desenhaControles assets = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    Translate (-100) 300 $ Scale 0.5 0.5 $ Color white $ Text "Controls",
    Translate (-500) 150 $ Scale 0.18 0.18 $ Color white $ Pictures [
        Translate 0 100 $ Text "W, A, S, D, Q, E, Z, C - Move / Aim",
        Translate 0 (-100) $ Text "2 to 7 - Select Weapon",
        Translate 0 (-300) $ Text "1 - Select Worm",
        Translate 0 (-500) $ Text "0 - Unequip Weapon",
        Translate 0 (-700) $ Text "M - Return to Menu",
        Translate 0 (-1000) $ Color yellow $ Text "Press [M] to return to Menu"
    ]
    ]

-- | Desenha o ecrã de Créditos.
desenhaCreditos :: Assets -> Picture
desenhaCreditos assets = Pictures [
    Color (makeColorI 20 20 30 255) $ rectangleSolid 2000 2000,
    Translate (-100) 300 $ Scale 0.5 0.5 $ Color white $ Text "Credits",
    Translate (-500) 150 $ Scale 0.18 0.18 $ Color white $ Pictures [
        Translate 0 100 $ Text "LI1/LP1 | 2025/2026",
        Translate 0 (-100) $ Text "Haskell & Gloss Engine",
        Translate 0 (-300) $ Text "Engenharia Informatica",
        Translate 0 (-500) $ Text "Developed by: Antonio Assares & Cesar Barbosa",
        Translate 0 (-800) $ Color yellow $ Text "Press [M] to return to Menu"
    ]
    ]