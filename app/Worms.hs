{-|
Module      : Worms
Description : Definição do estado global para a interface Gloss.

Este módulo contém os tipos de dados necessários para gerir a aplicação, 
incluindo imagens, cenas e o estado estendido do jogo.
-}
module Worms where

import Graphics.Gloss

import Labs2025

-- | Armazena todos os recursos gráficos (BMP) carregados no arranque.
data Assets = Assets {
      imagemTerra :: Picture
    , imagemGrama :: Picture 
    , imagemPedra :: Picture 
    , imagemMagma :: Picture 
    , imagemAgua :: Picture
    , imagemNuvem :: Picture
    , imagemBarril :: Picture 
    , imagemBarrilExplode :: Picture 
    , imagemMina :: Picture 
    , imagemDinamite :: Picture 
    , imagemMissil :: Picture 
    , imagemMinhocaComJetPackD :: Picture 
    , imagemMinhocaComJetPackE :: Picture 
    , imagemMinhocaComEscavadoraD :: Picture 
    , imagemMinhocaComEscavadoraE :: Picture 
    , imagemMinhocaComBazucaD :: Picture 
    , imagemMinhocaComBazucaE :: Picture
    , imagemMinhocaComMina :: Picture
    , imagemMinhocaComDinamite :: Picture
    , imagemMinhocaDireita :: Picture 
    , imagemMinhocaEsquerda :: Picture 
    , imagemMinhocaSaltarD :: Picture 
    , imagemMinhocaSaltarE :: Picture 
    , imagemLapide :: Picture
    , imagemExplosao :: Picture
    , imagemMinhocaQueimarD :: Picture
    , imagemMinhocaQueimarE :: Picture
    , imagemEspadaItem :: Picture      
    , imagemCorte :: Picture        
    , imagemMinhocaExcalibur :: Picture 
    , barraVerde :: Picture 
    , barraAmarela :: Picture 
    , barraLaranja :: Picture 
    , barraVermelha :: Picture 
    , barraMorta :: Picture 
    , imagensMapas :: [Picture]
    , imagemTitulo :: Picture
    }

-- | Define as diferentes telas/estados da interface.
data Cena = MenuPrincipal | SelecaoMapa | EmJogo | Controles | Creditos
            deriving (Eq)

-- | O estado global que o Gloss manipula em cada frame.
data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets, 
    wMinhocaAtiva :: Int,
    wArmaASerUtilizada :: Maybe TipoArma,
    wDirecoes :: [Direcao],
    wTimerAcao :: Int,
    wDirecaoAcao :: Maybe Direcao,
    wExplosoes :: [(Posicao, Int)],
    wCena :: Cena, 
    wListaMapas :: [Estado],
    wIndiceMapa :: Int 
  }