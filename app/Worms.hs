module Worms where

import Graphics.Gloss

import Labs2025

data Assets = Assets {
      imagemTerra :: Picture
    , imagemPedra :: Picture 
    , imagemBarril :: Picture 
    , imagemMina :: Picture 
    , imagemDinamite :: Picture 
    , imagemMissil :: Picture 
    , imagemMinhocaComJetPack :: Picture 
    , imagemMinhocaComEscavadora :: Picture 
    , imagemMinhocaComBazuca :: Picture 
    , imagemMinhocaDireita :: Picture 
    , imagemMinhocaEsquerda :: Picture 
    , imagemMinhocaSaltar :: Picture 
    }

data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets, 
    wMinhocaAtiva :: Int,
    wDirecoes :: [Direcao], 
    wArmaASerUtilizada :: Maybe TipoArma
  }