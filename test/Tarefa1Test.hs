module Main where

import Labs2025
import Tarefa1
import Magic

-- cabal clean && rm -rf t1-feedback.tix
-- cabal run --enable-coverage t1-feedback
-- ./runhpc.sh t1-feedback

-- | Definir aqui os testes do grupo para a Tarefa 1
testesTarefa1 :: [Estado]
testesTarefa1 = [
    Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (4,2), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,4), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

    Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

    Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,0), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

    Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (4,2), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }

    Estado
    { mapaEstado =
        [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Pedra,Terra,Terra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ,[Pedra,Pedra,Pedra,Terra,Terra,Terra,Terra,Agua,Agua,Agua]
        ]
    , objetosEstado =
        [Barril {posicaoBarril = (4,2), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]
    }



]

dataTarefa1 :: IO TaskData
dataTarefa1 = do
    let ins = testesTarefa1
    outs <- mapM (runTest . validaEstado) ins
    return $ T1 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa1
