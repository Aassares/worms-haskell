module Worms where

import Graphics.Gloss

import Labs2025

data Assets = Assets {
      imagemTerra :: Picture
    , imagemPedra :: Picture 
    , imagemAgua ::Picture
    , imagemBarril :: Picture 
    , imagemMina :: Picture 
    , imagemDinamite :: Picture 
    , imagemMissil :: Picture 
    , imagemMinhocaComJetPack :: Picture 
    , imagemMinhocaComEscavadora :: Picture 
    , imagemMinhocaComBazucaD :: Picture 
    , imagemMinhocaComBazucaE :: Picture 
    , imagemMinhocaDireita :: Picture 
    , imagemMinhocaEsquerda :: Picture 
    , imagemMinhocaSaltarD :: Picture 
    , imagemMinhocaSaltarE :: Picture 
    , imagemLapide :: Picture
    , imagemExplosao :: Picture
    }

data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets, 
    wMinhocaAtiva :: Int,
    wDirecoes :: [Direcao], 
    wArmaASerUtilizada :: Maybe TipoArma
  }