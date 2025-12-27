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
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua]
        ]
    , objetosEstado = []
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  
  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
  imgAgua <- loadBMP "app/assets/agua.bmp"
  imgMinhocaDireita <- loadBMP "app/assets/m_direita.bmp"  
  imgMinhocaEsquerda <- loadBMP "app/assets/m_esquerda.bmp" 
  imgMinhocaSaltarD <- loadBMP "app/assets/m_saltar_d.bmp"
  imgMinhocaSaltarE <- loadBMP "app/assets/m_saltar_e.bmp"
  imgBarril <- loadBMP "app/assets/barril.bmp"
  imgMina <- loadBMP "app/assets/mina.bmp"
  imgDinamite <- loadBMP "app/assets/dinamite.bmp"
  imgMissil <- loadBMP "app/assets/bazuca.bmp"
  imgJetPack <- loadBMP "app/assets/m_jetpack.bmp"
  imgEscavadora <- loadBMP "app/assets/m_escavadora.bmp"
  imgBazuca <- loadBMP "app/assets/m_bazuca.bmp"

  let meusAssets = Assets {    
      imagemTerra = imgTerra,   
      imagemPedra = imgPedra, 
      imagemAgua = imgAgua,     
      imagemMinhocaDireita = imgMinhocaDireita,
      imagemMinhocaEsquerda = imgMinhocaEsquerda,
      imagemMinhocaSaltarD = imgMinhocaSaltarD,
      imagemMinhocaSaltarE = imgMinhocaSaltarE,
      imagemBarril = imgBarril, 
      imagemMina = imgMina, 
      imagemDinamite = imgDinamite,
      imagemMissil = imgMissil,  
      imagemMinhocaComJetPack = imgJetPack, 
      imagemMinhocaComEscavadora = imgEscavadora, 
      imagemMinhocaComBazuca = imgBazuca 
  }

  let direcoesIniciais = replicate (length (minhocasEstado estado)) Este 
  play janela fundo fr (Worms estado meusAssets 0 direcoesIniciais Nothing 0.0 0 0) desenha reageEventos reageTempo