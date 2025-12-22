module Worms where

import Labs2025
import Graphics.Gloss

data Assets = Assets {
      imagemAr :: Picture,
      imagemTerra :: Picture,
      imagemPedra :: Picture,
      imagemAgua :: Picture,
      imagemBarril :: Picture 
    }

data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets, 
    wMinhocaAtiva :: Int,
    wDirecoes :: [Direcao], 
    wArmaASerUtilizada :: Maybe TipoArma
  }