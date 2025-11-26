module Main where
import Labs2025
import Tarefa0_2025
import Tarefa1
import Tarefa2
import Magic

{--
mapaOk :: Mapa
mapaOk =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

mapaAgua :: Mapa
mapaAgua =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Agua,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

estadoBase :: Estado
estadoBase = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]
    }

estadoMinhocaNoAr :: Estado
estadoMinhocaNoAr = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


estadoMinhocaMorta :: Estado
estadoMinhocaMorta = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Morta, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

    
estadoMinhocaSemPosicao :: Estado
estadoMinhocaSemPosicao = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


estadoMinhocaContraBarril :: Estado
estadoMinhocaContraBarril = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaEmcimaDeBarril :: Estado
estadoMinhocaEmcimaDeBarril = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaContraParede :: Estado
estadoMinhocaContraParede = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaNaBordaDoMapa1 :: Estado
estadoMinhocaNaBordaDoMapa1 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaNaBordaDoMapa2 :: Estado
estadoMinhocaNaBordaDoMapa2 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (0,0), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaSemMunicao :: Estado
estadoMinhocaSemMunicao = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 0, escavadoraMinhoca = 0, bazucaMinhoca = 0, minaMinhoca = 0, dinamiteMinhoca = 0}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaComDisparoAtivo :: Estado
estadoMinhocaComDisparoAtivo = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocasJuntas :: Estado
estadoMinhocasJuntas = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaPertoDeParede :: Estado
estadoMinhocaPertoDeParede = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaPertoDeAgua :: Estado
estadoMinhocaPertoDeAgua = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

estadoMinhocaComDisparosAtivos :: Estado
estadoMinhocaComDisparosAtivos = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 4, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

minhocaSemPosicao :: Estado
minhocaSemPosicao = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado =
        [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}]}

minhocaMorreAgua :: Estado
minhocaMorreAgua = Estado {mapaEstado = mapaAgua, objetosEstado = [], minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2, 1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}]}

minhocaNoArr :: Estado
minhocaNoArr = Estado {mapaEstado = mapaAgua, objetosEstado = [], minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1, 2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}]}

estadoVazio :: Estado
estadoVazio = Estado {mapaEstado = mapaAgua, objetosEstado = [], minhocasEstado = []}

mapaAguaFlutuante :: Mapa
mapaAguaFlutuante =
        [[Ar,Ar,Ar,Ar]
        ,[Ar,Agua,Ar,Ar]  
        ,[Ar,Ar,Ar,Ar] 
        ,[Terra,Terra,Terra,Terra]
        ]

estadoSaltoNaAgua :: Estado
estadoSaltoNaAgua = Estado {mapaEstado = mapaAguaFlutuante, objetosEstado = []
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ]
    }

testesTarefa2 :: [(NumMinhoca, Jogada, Estado)]
testesTarefa2 = [
    (0, Move Este, estadoBase),
    (0, Move Oeste, estadoBase),
    (0, Move Norte, estadoBase),
    (0, Move Nordeste, estadoBase),
    (0, Move Sul, estadoBase),
    (1, Move Este, estadoBase),
    (1, Move Oeste, estadoBase),
    (1, Move Norte, estadoBase),
    (1, Move Sul, estadoBase),
    (0, Move Este, estadoMinhocaNoAr),
    (0, Move Oeste, estadoMinhocaNoAr),
    (0, Move Norte, estadoMinhocaNoAr),
    (0, Move Sul, estadoMinhocaNoAr),
    (0, Move Nordeste, estadoMinhocaNoAr),
    (0, Move Noroeste, estadoMinhocaNoAr),
    (0, Move Oeste, estadoMinhocaMorta),
    (0, Move Norte, estadoMinhocaMorta),
    (0, Move Oeste, estadoMinhocaSemPosicao),
    (0, Move Norte, estadoMinhocaSemPosicao),
    (0, Move Este, estadoMinhocaNaBordaDoMapa1),
    (0, Move Oeste, estadoMinhocaNaBordaDoMapa1),
    (0, Move Norte, estadoMinhocaNaBordaDoMapa1),
    (0, Move Este, estadoMinhocaNaBordaDoMapa2),
    (0, Move Norte, estadoMinhocaNaBordaDoMapa2),
    (0, Move Este, estadoMinhocasJuntas),
    (1, Move Oeste, estadoMinhocasJuntas),
    (0, Move Oeste, estadoMinhocaContraBarril),
    (0, Move Sul, estadoMinhocaEmcimaDeBarril),
    (1, Move Este, estadoMinhocaContraParede),
    (1, Move Oeste, estadoMinhocaContraParede),
    (0, Move Noroeste, estadoMinhocaPertoDeAgua),
    (0, Move Sudoeste, estadoMinhocaPertoDeAgua),
    (0, Dispara Bazuca Este, estadoMinhocaMorta),
    (0, Dispara Jetpack Norte, estadoMinhocaMorta),
    (0, Dispara Mina Sul, estadoMinhocaSemPosicao),
    (0, Dispara Escavadora Oeste, estadoMinhocaSemPosicao),
    (0, Dispara Jetpack Este, estadoMinhocaSemMunicao),
    (0, Dispara Escavadora Sul, estadoMinhocaSemMunicao),
    (0, Dispara Bazuca Este, estadoMinhocaSemMunicao),
    (1, Dispara Mina Este, estadoMinhocaSemMunicao),
    (0, Dispara Dinamite Este, estadoMinhocaSemMunicao),
    (0, Dispara Bazuca Este, estadoMinhocaComDisparoAtivo),
    (0, Dispara Mina Este, estadoMinhocaComDisparoAtivo),
    (0, Dispara Mina Este, estadoMinhocaComDisparosAtivos),
    (1, Dispara Dinamite Sul, estadoMinhocaComDisparosAtivos),
    (1, Dispara Bazuca Norte, estadoMinhocaComDisparosAtivos),
    (0, Dispara Jetpack Este, estadoBase),
    (0, Dispara Jetpack Sul, estadoBase),
    (1, Dispara Jetpack Este, estadoMinhocaPertoDeAgua),
    (0, Dispara Jetpack Oeste, estadoMinhocaNaBordaDoMapa1),
    (0, Dispara Escavadora Oeste, estadoMinhocaPertoDeParede),
    (0, Dispara Escavadora Norte, estadoMinhocaPertoDeParede),
    (0, Dispara Escavadora Sul, estadoMinhocaPertoDeParede),
    (0, Dispara Escavadora Sudoeste, estadoMinhocasJuntas),
    (0, Dispara Escavadora Este, estadoMinhocasJuntas),
    (0, Dispara Escavadora Oeste, estadoMinhocaContraBarril),
    (0, Dispara Bazuca Este, estadoBase),
    (0, Dispara Bazuca Norte, estadoMinhocaNaBordaDoMapa2),
    (0, Dispara Mina Este, estadoMinhocaEmcimaDeBarril),
    (0, Dispara Dinamite Este, estadoMinhocaContraBarril),
    (0, Dispara Mina Sul, estadoMinhocaEmcimaDeBarril),
    (0, Dispara Dinamite Sul, estadoMinhocaEmcimaDeBarril),
    (0, Dispara Mina Sul, estadoBase),
    (1, Dispara Dinamite Oeste, estadoBase),
    (0, Dispara Mina Este, estadoMinhocasJuntas),
    (1, Dispara Dinamite Oeste, estadoMinhocasJuntas),
    (0, Dispara Mina Oeste, estadoMinhocaNaBordaDoMapa1),
    (1, Dispara Dinamite Sul, estadoMinhocaContraBarril),
    (99, Dispara Jetpack Este, estadoBase),
    (0, Move Norte, minhocaSemPosicao),
    (0, Move Este, minhocaMorreAgua),
    (0, Move Norte, minhocaNoArr),
    (0, Move Norte, estadoVazio),
    (0, Move Norte, estadoSaltoNaAgua)
    ]

--}

testesTarefa2 :: [(NumMinhoca,Jogada,Estado)]
testesTarefa2 = [(0,Move Este,Estado {mapaEstado = [[Terra,Terra],[Terra,Terra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Jetpack Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Jetpack Nordeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Jetpack Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Jetpack Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Jetpack Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Nordeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Sul,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Sudeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (7,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Mina Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Mina Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Barril {posicaoBarril = (7,4), explodeBarril = False},Barril {posicaoBarril = (6,2), explodeBarril = False}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Dinamite Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Nordeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,3), direcaoDisparo = Nordeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Nordeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Agua,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Terra,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (5,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (7,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 0, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(3,Dispara Bazuca Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Agua,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Escavadora Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Mina Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Dinamite Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Barril {posicaoBarril = (7,3), explodeBarril = False}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (7,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Oeste,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Dispara Bazuca Norte,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}),(0,Move Este,Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]})]

dataTarefa2 :: IO TaskData
dataTarefa2 = do
    let ins = testesTarefa2
    outs <- mapM (runTest . (\(n, j, e) -> efetuaJogada n j e)) ins
    return $ T2 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa2