module Worms where

import Graphics.Gloss

import Labs2025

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
    }
    
data Cena = MenuPrincipal | SelecaoMapa | EmJogo | Controles | Creditos
            deriving (Eq)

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