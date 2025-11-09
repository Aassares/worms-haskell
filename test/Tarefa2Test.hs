module Main where
import Labs2025
import Tarefa0_2025
import Tarefa1
import Tarefa2
import Magic


dataTarefa2 :: IO TaskData
dataTarefa2 = do
    let ins = testesTarefa2
    outs <- mapM (runTest . (\(n, j, e) -> efetuaJogada n j e)) ins
    return $ T2 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa2

mapaOk :: Mapa
mapaOk =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

---------------------------------------------------------------
--ESTADOS INICIAIS 
---------------------------------------------------------------

estadoBase = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]
    }

estadoMinhocaNoAr = Estado {mapaEstado = mapaOk, objetosEstado =     --minhoca 0 no ar 
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


estadoMinhocaMorta = Estado {mapaEstado = mapaOk, objetosEstado =     --minhoca 0 morta não se pode mover nem disparar 
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Morta, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

    
estadoMinhocaSemPosicao = Estado {mapaEstado = mapaOk, objetosEstado =        --minhoca 0 sem posição nao se pode mover nem disparar
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


estadoMinhocaContraBarril = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaEmcimaDeBarril = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaContraParede = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaNaBordaDoMapa1 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,0), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaNaBordaDoMapa2 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (0,0), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaSemMunicao = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 0, escavadoraMinhoca = 0, bazucaMinhoca = 0, minaMinhoca = 0, dinamiteMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaComDisparoAtivo = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


testesTarefa2 :: [(NumMinhoca, Jogada, Estado)]
testesTarefa2 = [
    
    --ESTADO BASE
    --VALIDOS
    (0, Move Este, estadoBase),
    (1, Move Este, estadoBase),
    (0, Move Oeste, estadoBase),
    (0, Move Norte, estadoBase),
    (1, Move Norte, estadoBase),
    (1, Move Oeste, estadoBase),
    --INVALIDOS
    (0, Move Sul, estadoBase),
    (1, Move Sul, estadoBase),

    --ESTADO MINHOCA NO AR
    --TODOS OS MOVIMENTOS SÃO INVALIDOS
    (0, Move Este, estadoMinhocaNoAr),
    (0, Move Norte, estadoMinhocaNoAr),

    --ESTADO MINHOCA MORTA
    (0, Move Oeste, estadoMinhocaMorta),
    (0, Move Norte, estadoMinhocaMorta),

    --ESTADO MINHOCA SEM POSICAO
    (0, Move Oeste, estadoMinhocaSemPosicao),
    (0, Move Norte, estadoMinhocaSemPosicao),

    --ESTADO MINHOCA CONTRA BARRIL
    (0, Move Este, estadoMinhocaContraBarril),
    (0, Move Sul, estadoMinhocaEmcimaDeBarril),
    (0, Dispara Mina Este, estadoMinhocaEmcimaDeBarril),
    (0, Dispara Mina Sul, estadoMinhocaEmcimaDeBarril),
    (1, Dispara Mina Este, estadoMinhocaContraBarril),
    (0, Dispara Dinamite Este, estadoMinhocaContraBarril),
    (1, Dispara Dinamite Sul, estadoMinhocaContraBarril),
    (0, Dispara Dinamite Sul, estadoMinhocaEmcimaDeBarril),

    --ESTADO MINHOCA CONTRA PAREDE DE TERRA
    (1, Move Este, estadoMinhocaContraParede),

    --ESTADO MINHOCA NA BORDA DO MAPA
    (0, Move Este, estadoMinhocaNaBordaDoMapa1),
    (0, Move Este, estadoMinhocaNaBordaDoMapa2),
    (0, Move Norte, estadoMinhocaNaBordaDoMapa2),

    --ESTADO MINHOCA SEM MUNICAO
    (0, Dispara Jetpack Este, estadoMinhocaSemMunicao),    
    (0, Dispara Escavadora Sul, estadoMinhocaSemMunicao),  
    (0, Dispara Bazuca Este, estadoMinhocaSemMunicao),    
    (0, Dispara Mina Este, estadoMinhocaSemMunicao),      
    (0, Dispara Dinamite Este, estadoMinhocaSemMunicao),

    --ESTADO MINHOCA COM DISPARO
    (0, Dispara Bazuca Este, estadoMinhocaComDisparoAtivo),
    (0, Dispara Mina Este, estadoMinhocaComDisparoAtivo)

    ]