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
      Barril (5, 2) False
    ],
    minhocasEstado = [
        Minhoca (Just (6, 0)) (Viva 100) 10 10 10 10 10, -- Jogador 1 (Esquerda)
        Minhoca (Just (6, 13)) (Viva 100) 10 10 10 10 10
    ]           
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  
  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
  imgAgua <- loadBMP "app/assets/agua.bmp"
  imgBarril <- loadBMP "app/assets/barril.bmp"
  imgMina <- loadBMP "app/assets/mina.bmp"
  imgDinamite <- loadBMP "app/assets/dinamite.bmp"
  imgMissil <- loadBMP "app/assets/bazuca.bmp"
  imgJetPack <- loadBMP "app/assets/m_jetpack.bmp"
  imgEscavadora <- loadBMP "app/assets/m_escavadora.bmp"
  imgBazuca <- loadBMP "app/assets/m_bazuca.bmp"
  imgMinhocaDireita <- loadBMP "app/assets/mover_direita.bmp"
  imgMinhocaEsquerda <- loadBMP "app/assets/mover_esquerda.bmp"
  imgMinhocaSaltar <- loadBMP "app/assets/minhoca_saltar"
  


  let meusAssets = Assets {    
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

  let direcoesIniciais = replicate (length (minhocasEstado estado)) Este 
  play janela fundo fr (Worms estado meusAssets 0 direcoesIniciais Nothing) desenha reageEventos reageTempo
