{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use newtype instead of data" #-}

module Worms where

import Labs2025

-- | Estado do jogo no Gloss.
data Worms = Worms {
    wEstado :: Estado 
}
