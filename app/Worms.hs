{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use newtype instead of data" #-}

module Worms where

import Labs2025
import Graphics.Gloss



data Assets = Assets {
      imagemAr :: Picture
    , imagemTerra :: Picture
    , imagemPedra :: Picture 
    , imagemAgua :: Picture
    , imagemBarril :: Picture 
    , imagemMina :: Picture 
    }

-- | Estado do jogo no Gloss.
data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets
    }



