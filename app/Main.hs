module Main where

import Graphics.Gloss

import Desenhar
import Eventos
import Worms
import Tempo
import Labs2025
import Tarefa1
import Tarefa2
import Tarefa3
import Graphics.Gloss (loadBMP, Picture (Blank))

janela :: Display
janela = InWindow "Worms" (1920, 1080) (0, 0)

fundo :: Color
fundo = white

fr :: Int
fr = 60

estado :: Estado 
estado = Estado {
    mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Terra,Terra,Terra]
        ,[Ar,Ar,Pedra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Pedra]
        ,[Ar,Ar,Ar,Ar,Ar,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua,Terra,Terra,Terra,Terra,Terra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Pedra,Pedra,Pedra,Pedra,Pedra]
        ],
    objetosEstado = [
      Barril (5, 4) False
    ],
    minhocasEstado = [
    ]           
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do

  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
  imgAgua <- loadBMP "app/assets/agua.bmp"
  imgAr <- loadBMP "app/assets/ar.bmp"
  imgBarril <- loadBMP "app/assets/barril.bmp"

  let meusAssets = Assets {
      imagemAr = imgAr,      
      imagemTerra = imgTerra,   
      imagemPedra = imgPedra,      
      imagemAgua = imgAgua,
      imagemBarril = imgBarril 
  }

  let direcoesIniciais = replicate (length (minhocasEstado estado)) Este 
  play janela fundo fr (Worms estado meusAssets 0 direcoesIniciais Nothing) desenha reageEventos reageTempo
