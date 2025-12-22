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

  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
  imgAgua <- loadBMP "app/assets/agua.bmp"
  imgMinhocaDireita <- loadBMP "app/assets/m_direita.bmp"
  imgMinhocaEsquerda <- loadBMP "app/assets/m_esquerda.bmp"
  imgMinhocaSaltar <- loadBMP "app/assets/m_saltar.bmp"
  imgBarril <- loadBMP "app/assets/barril.bmp"
  imgMina <- loadBMP "app/assets/mina.bmp"
  imgDinamite <- loadBMP "app/assets/dinamite.bmp"
  imgMissil <- loadBMP "app/assets/bazuca.bmp"
  imgJetPack <- loadBMP "app/assets/m_jetpack.bmp"
  imgEscavadora <- loadBMP "app/assets/m_escavadora.bmp"
  imgBazuca <- loadBMP "app/assets/m_bazuca.bmp"





  let meusAssets = Assets {
      imagemAr = Blank,      
      imagemTerra = imgTerra,   
      imagemPedra = imgPedra,      
      imagemAgua = imgAgua,
      imagemMinhocaDireita = imgMinhocaDireita,
      imagemMinhocaEsquerda = imgMinhocaEsquerda,
      imagemMinhocaSaltar = imgMinhocaSaltar,
      imagemBarril = imgBarril, 
      imagemMina = imgMina, 
      imagemDinamite = imgDinamite,
      imagemMissil = imgMissil,  
      imagemMinhocaComJetPack = imgJetPack, 
      imagemMinhocaComEscavadora = imgEscavadora, 
      imagemMinhocaComBazuca = imgBazuca 
  }

  let direcoesIniciais = replicate (length(minhocasEstado estado)) Este 

  play janela fundo fr (Worms estado meusAssets 0 direcoesIniciais Nothing) desenha reageEventos reageTempo

