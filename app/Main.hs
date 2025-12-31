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
import Graphics.Gloss
import Graphics.Gloss (loadBMP)

janela :: Display
janela = InWindow "Worms" (1920, 1080) (0, 0)

fundo :: Color
fundo = white

fr :: Int
fr = 2

estado :: Estado 
estado = Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Magma,Magma,Grama,Grama,Grama,Grama,Grama,Grama,Nuvem,Nuvem,Nuvem,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar,Ar,Nuvem]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua,Agua,Agua,Agua,Terra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Agua,Pedra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Pedra]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (5,6), explodeBarril = False}
        ,Barril {posicaoBarril = (5,19), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (5,3), vidaMinhoca = Viva 100, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (5,12), vidaMinhoca = Viva 100, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ]
    }

estado2 :: Estado 
estado2 = Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Grama,Grama,Grama,Grama,Grama,Grama,Grama,Grama,Nuvem,Nuvem,Nuvem,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar,Ar,Nuvem]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua,Agua,Agua,Agua,Terra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Agua,Pedra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Pedra]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (5,6), explodeBarril = False}
        ,Barril {posicaoBarril = (5,19), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (5,3), vidaMinhoca = Viva 100, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (5,12), vidaMinhoca = Viva 100, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ]
    }

estado3 :: Estado
estado3 = Estado
    { mapaEstado =
        [[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ,[Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra]
        ,[Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra]
        ,[Pedra,Ar,Ar,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Nuvem,Nuvem,Ar,Ar,Pedra]
        ,[Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra]
        ,[Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra]
        ,[Pedra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Pedra,Pedra,Ar,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Pedra]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Pedra]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Pedra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ]
    , objetosEstado = 
        [Barril {posicaoBarril = (6, 8), explodeBarril = False}
        ,Barril {posicaoBarril = (6, 11), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (5, 2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 50, bazucaMinhoca = 2, minaMinhoca = 5, dinamiteMinhoca = 1, excaliburMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (5, 17), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 50, bazucaMinhoca = 2, minaMinhoca = 5, dinamiteMinhoca = 1, excaliburMinhoca = 0}
        ]
    }

estado4 :: Estado
estado4 = Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Terra,Terra,Ar,Ar,Ar,Ar,Terra,Terra,Terra,Ar,Ar]
        ,[Ar,Ar,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Terra,Terra,Ar,Ar,Ar,Ar,Terra,Terra,Terra,Ar, Ar]
        ,[Ar,Ar,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Terra,Terra,Ar,Ar,Ar,Ar,Pedra,Pedra,Pedra,Ar,Ar]
        ,[Agua,Agua,Pedra,Pedra,Pedra,Magma,Magma,Agua,Agua,Agua,Agua,Agua,Agua,Magma,Magma,Pedra,Pedra,Pedra,Agua,Agua]
        ,[Agua,Agua,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Pedra,Pedra,Pedra,Agua,Agua]
        ,[Agua,Agua,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Agua,Pedra,Pedra,Pedra,Agua,Agua]
        ]
    , objetosEstado = []
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2, 3), vidaMinhoca = Viva 100, jetpackMinhoca = 100, escavadoraMinhoca = 0, bazucaMinhoca = 5, minaMinhoca = 2, dinamiteMinhoca = 0, excaliburMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (2, 16), vidaMinhoca = Viva 100, jetpackMinhoca = 100, escavadoraMinhoca = 0, bazucaMinhoca = 5, minaMinhoca = 2, dinamiteMinhoca = 0, excaliburMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (2, 10), vidaMinhoca = Viva 100, jetpackMinhoca = 100, escavadoraMinhoca = 0, bazucaMinhoca = 10, minaMinhoca = 5, dinamiteMinhoca = 2, excaliburMinhoca = 0}
        ]
    }

estado5 :: Estado
estado5 = Estado
    { mapaEstado =
        [ 
         [Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Pedra]
        ,[Pedra,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Terra,Pedra]
        ,[Pedra,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Terra,Pedra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra]
        ,[Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra]
        ]
    , objetosEstado = 
        [ 
          Barril {posicaoBarril = (2, 2), explodeBarril = False}
        , Barril {posicaoBarril = (2, 10), explodeBarril = False}
        , Barril {posicaoBarril = (2, 17), explodeBarril = False}
        ]
    , minhocasEstado =
        [ 
          Minhoca {posicaoMinhoca = Just (5, 2), vidaMinhoca = Viva 100, jetpackMinhoca = 0, escavadoraMinhoca = 20, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5, excaliburMinhoca = 0}
        , Minhoca {posicaoMinhoca = Just (5, 10), vidaMinhoca = Viva 100, jetpackMinhoca = 0, escavadoraMinhoca = 20, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5, excaliburMinhoca = 0}
        , Minhoca {posicaoMinhoca = Just (5, 17), vidaMinhoca = Viva 100, jetpackMinhoca = 0, escavadoraMinhoca = 20, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5, excaliburMinhoca = 0}
        ]
    }

estado6 :: Estado
estado6 = Estado
    { mapaEstado =
        [ 
         [Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Grama,Grama,Grama,Grama,Grama,Grama,Grama,Ar,Ar,Ar,Ar,Ar,Ar,Grama,Grama,Grama,Grama,Grama,Grama,Grama]
        ,[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Terra,Terra,Terra,Terra,Terra,Terra,Terra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Agua,Agua,Agua,Agua,Agua,Agua,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ]
    , objetosEstado = 
        [ 
          Barril {posicaoBarril = (2, 9), explodeBarril = False}
        , Barril {posicaoBarril = (5, 6), explodeBarril = False}
        , Barril {posicaoBarril = (5, 14), explodeBarril = False}
        ]
    , minhocasEstado =
        [ 
          Minhoca {posicaoMinhoca = Just (5, 1), vidaMinhoca = Viva 100, jetpackMinhoca = 50, escavadoraMinhoca = 0, bazucaMinhoca = 99, minaMinhoca = 5, dinamiteMinhoca = 1, excaliburMinhoca = 1}
        , Minhoca {posicaoMinhoca = Just (2, 10), vidaMinhoca = Viva 100, jetpackMinhoca = 50, escavadoraMinhoca = 0, bazucaMinhoca = 99, minaMinhoca = 5, dinamiteMinhoca = 1, excaliburMinhoca = 1}
        , Minhoca {posicaoMinhoca = Just (5, 18), vidaMinhoca = Viva 100, jetpackMinhoca = 50, escavadoraMinhoca = 0, bazucaMinhoca = 99, minaMinhoca = 5, dinamiteMinhoca = 1, excaliburMinhoca = 1}
        ]
    }

estado7 :: Estado
estado7 = Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Nuvem,Nuvem,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Ar,Ar]
        ,[Pedra,Pedra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Pedra,Pedra,Ar,Ar]
        ,[Magma,Magma,Magma,Ar,Ar,Ar,Ar,Ar,Ar,Magma,Magma,Ar,Ar,Ar,Ar,Ar,Magma,Magma,Magma,Magma]
        ,[Magma,Magma,Magma,Magma,Ar,Ar,Ar,Ar,Magma,Magma,Magma,Magma,Ar,Ar,Ar,Magma,Magma,Magma,Magma,Magma]
        ,[Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma,Magma]
        ,[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]
        ]
    , objetosEstado = []
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2, 8), vidaMinhoca = Viva 100, jetpackMinhoca = 20, escavadoraMinhoca = 0, bazucaMinhoca = 10, minaMinhoca = 0, dinamiteMinhoca = 10, excaliburMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3, 1), vidaMinhoca = Viva 100, jetpackMinhoca = 40, escavadoraMinhoca = 0, bazucaMinhoca = 10, minaMinhoca = 0, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (3, 16), vidaMinhoca = Viva 100, jetpackMinhoca = 40, escavadoraMinhoca = 0, bazucaMinhoca = 10, minaMinhoca = 0, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (1, 14), vidaMinhoca = Viva 100, jetpackMinhoca = 40, escavadoraMinhoca = 0, bazucaMinhoca = 10, minaMinhoca = 0, dinamiteMinhoca = 10, excaliburMinhoca = 0}
        ]
    }

listaMapas :: [Estado]
listaMapas = [estado, estado2, estado3, estado4, estado5, estado6, estado7]

-- | Função principal que invoca o Gloss para correr o jogo.
main :: IO ()
main = do
  
  imgTerra <- loadBMP "app/assets/terra.bmp"
  imgGrama <- loadBMP "app/assets/grama.bmp"
  imgPedra <- loadBMP "app/assets/pedra.bmp"
  imgMagma <- loadBMP "app/assets/magma.bmp"
  imgAgua <- loadBMP "app/assets/agua.bmp"
  imgNuvem <- loadBMP "app/assets/nuvem.bmp"
  imgMinhocaDireita <- loadBMP "app/assets/m_direita.bmp"  
  imgMinhocaEsquerda <- loadBMP "app/assets/m_esquerda.bmp" 
  imgMinhocaSaltarD <- loadBMP "app/assets/m_saltar_d.bmp"
  imgMinhocaSaltarE <- loadBMP "app/assets/m_saltar_e.bmp"
  imgBarril <- loadBMP "app/assets/barril.bmp"
  imgBarrilExplode <- loadBMP "app/assets/barrilExplode.bmp"
  imgMina <- loadBMP "app/assets/mina.bmp"
  imgDinamite <- loadBMP "app/assets/dinamite.bmp"
  imgMissil <- loadBMP "app/assets/bazuca.bmp"
  imgJetPackD <- loadBMP "app/assets/m_jetpackD.bmp"
  imgJetPackE <- loadBMP "app/assets/m_jetpackE.bmp"  
  imgEscavadoraD <- loadBMP "app/assets/m_escavadoraD.bmp"
  imgEscavadoraE <- loadBMP "app/assets/m_escavadoraE.bmp"
  imgBazucaD <- loadBMP "app/assets/m_bazucaD.bmp"
  imgBazucaE <- loadBMP "app/assets/m_bazucaE.bmp"
  imgMinhocaMina <- loadBMP "app/assets/m_mina.bmp"
  imgMinhocaDinamite <- loadBMP "app/assets/m_dinamite.bmp"
  imgLapide <- loadBMP "app/assets/lapide.bmp"
  imgExplosao <- loadBMP "app/assets/explosao.bmp"
  imgMinhocaQueimarD <- loadBMP "app/assets/m_queimarD.bmp"
  imgMinhocaQueimarE <- loadBMP "app/assets/m_queimarE.bmp"
  imgEspada <- loadBMP "app/assets/espada.bmp"
  imgCorte <- loadBMP "app/assets/corte.bmp"
  imgMinhocaExcalibur <- loadBMP "app/assets/m_excalibur.bmp"
  barraVerde <- loadBMP "app/assets/barraVerde.bmp"
  barraAmarela <- loadBMP "app/assets/barraAmarela.bmp"
  barraLaranja <- loadBMP "app/assets/barraLaranja.bmp"
  barraVermelha <- loadBMP "app/assets/barraVermelha.bmp"
  barraMorta <- loadBMP "app/assets/barraMorta.bmp"
  m1 <- loadBMP "app/assets/mapa1.bmp"
  m2 <- loadBMP "app/assets/mapa2.bmp"
  m3 <- loadBMP "app/assets/mapa3.bmp"
  m4 <- loadBMP "app/assets/mapa4.bmp"
  m5 <- loadBMP "app/assets/mapa5.bmp"
  m6 <- loadBMP "app/assets/mapa6.bmp"
  m7 <- loadBMP "app/assets/mapa7.bmp"

  let listaImagens = [m1, m2, m3, m4, m5, m6, m7]

  let meusAssets = Assets {    
      imagemTerra = imgTerra, 
      imagemGrama = imgGrama,  
      imagemPedra = imgPedra,
      imagemMagma = imgMagma, 
      imagemAgua = imgAgua,
      imagemNuvem = imgNuvem,     
      imagemMinhocaDireita = imgMinhocaDireita,
      imagemMinhocaEsquerda = imgMinhocaEsquerda,
      imagemMinhocaSaltarD = imgMinhocaSaltarD,
      imagemMinhocaSaltarE = imgMinhocaSaltarE,
      imagemBarril = imgBarril,
      imagemBarrilExplode = imgBarrilExplode, 
      imagemMina = imgMina, 
      imagemDinamite = imgDinamite,
      imagemMissil = imgMissil,  
      imagemMinhocaComJetPackD = imgJetPackD, 
      imagemMinhocaComJetPackE = imgJetPackE,
      imagemMinhocaComEscavadoraD = imgEscavadoraD, 
      imagemMinhocaComEscavadoraE = imgEscavadoraE, 
      imagemMinhocaComBazucaD = imgBazucaD,
      imagemMinhocaComBazucaE = imgBazucaE,
      imagemMinhocaComMina = imgMinhocaMina,
      imagemMinhocaComDinamite = imgMinhocaDinamite,
      imagemLapide = imgLapide,
      imagemExplosao = imgExplosao,
      imagemMinhocaQueimarD = imgMinhocaQueimarD,
      imagemMinhocaQueimarE = imgMinhocaQueimarE,
      imagemEspadaItem = imgEspada,      
      imagemCorte = imgCorte,       
      imagemMinhocaExcalibur = imgMinhocaExcalibur, 
      barraVerde = barraVerde, 
      barraAmarela = barraAmarela, 
      barraLaranja = barraLaranja, 
      barraVermelha = barraVermelha, 
      barraMorta = barraMorta,
      imagensMapas = listaImagens

  }

  let direcoesIniciais = replicate (length (minhocasEstado estado)) Este 
  play janela fundo fr 
       (Worms (head listaMapas) meusAssets 0 Nothing direcoesIniciais 0 Nothing [] MenuPrincipal listaMapas 0) 
       desenha reageEventos reageTempo