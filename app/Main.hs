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
estado = Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (4,7), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,5), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,6), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,4), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  
  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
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
  imgMinhocaDireita <- loadBMP "app/assets/mover_direita.bmp"
  imgMinhocaEsquerda <- loadBMP "app/assets/mover_esquerda.bmp"
  imgMinhocaSaltar <- loadBMP "app/assets/minhoca_saltar"
  


  let meusAssets = Assets {    
      imagemTerra = imgTerra,   
      imagemPedra = imgPedra,      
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
