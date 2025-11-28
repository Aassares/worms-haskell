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

  imgTerra <- loadBMP "app/imagens/terra.bmp"
  imgPedra <- loadBMP "app/imagens/pedra.bmp"
  imgAgua <- loadBMP "app/imagens/agua.bmp"
  imgAr <- loadBMP "app/imagens/ar.bmp"

  let assets = Assets {
    texturaTerra = imgTerra,
    texturaPedra = imgPedra,
    texturaAgua = imgAgua,
    texturaAr = imgAr
  }

  play janela fundo fr (Worms estado assets) desenha reageEventos reageTempo
  where
    it = Worms {}
