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
    objetosEstado = [
      Barril (5, 4) False, 
      Disparo (4, 7) Norte Mina Nothing 0 
    ],
    minhocasEstado = [
      Minhoca (Just (5, 1)) (Viva 100) 0 0 0 0 0, 
      Minhoca (Just (6, 7)) (Viva 67) 0 0 0 0 0
    ]           
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  putStrLn "Welcome to Worms!"

  imgAr <- loadBMP "assets/ar.bmp"
  imgTerra <- loadBMP "assets/terra.bmp"
  imgPedra <- loadBMP "assets/pedra.bmp"
  imgAgua  <- loadBMP "assets/agua.bmp"
  imgBarril <- loadBMP "assets/barril.bmp"
  imgMina <- loadBMP "assets/mina-bmp"

  let meusAssets = Assets {
    imagemAr = imgAr, 
    imagemTerra = imgTerra, 
    imagemPedra = imgPedra, 
    imagemAgua = imgAgua,
    imagemBarril = imgBarril,
    imagemMina = imgMina 
  }



  play janela fundo fr (Worms estado meusAssets) desenha reageEventos reageTempo

