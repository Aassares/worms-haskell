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
    mapaEstado = [ [Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
                  ,[Terra,Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar]
                  ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua]
        ], 
    objetosEstado = [],
    minhocasEstado = []           
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  putStrLn "Welcome to Worms!"

  imgAr <- loadBMP "assets/ar.bmp"
  imgTerra <- loadBMP "assets/terra.bmp"
  imgPedra <- loadBMP "assets/pedra.bmp"
  imgAgua  <- loadBMP "assets/agua.bmp"

  let meusAssets = Assets {
    imagemAr = imgAr, 
    imagemTerra = imgTerra, 
    imagemPedra = imgPedra, 
    imagemAgua = imgAgua
  }



  play janela fundo fr (Worms estado meusAssets) desenha reageEventos reageTempo

