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
    , imagemDinamite :: Picture 
    , imagemMissil :: Picture 
    , imagemMinhocaComJetPack :: Picture 
    , imagemMinhocaComEscavadora :: Picture 
    , imagemMinhocaComBazuca :: Picture 
    , imagemMinhocaDireita :: Picture 
    , imagemMinhocaEsquerda :: Picture 
    , imagemMinhocaSaltar :: Picture 
    }

-- | Estado do jogo no Gloss.
data Worms = Worms {
    wEstado :: Estado,
    wAssets :: Assets, 
    wMinhocaAtiva :: Int,
    wDirecoes :: [Direcao], 
    wArmaASerUtilizada :: Maybe TipoArma
    }



