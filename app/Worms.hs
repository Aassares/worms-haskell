{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use newtype instead of data" #-}

module Worms where

import Labs2025
import Graphics.Gloss (Picture)

-- | Estado do jogo no Gloss.
data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets
    }

data Assets = Assets {
    texturaTerra :: Picture,
    texturaPedra :: Picture,
    texturaAgua :: Picture,
    texturaAr :: Picture
    }

