{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use foldl" #-}
{-# HLINT ignore "Use camelCase" #-}

module Main where
import Labs2025
import Tarefa1
import Tarefa2
import Magic

------------------------------------------------------------------------
-- MAPAS
------------------------------------------------------------------------

mapaOk :: Mapa
mapaOk =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

mapaVazio :: Mapa
mapaVazio = []

mapaInvalido :: Mapa
mapaInvalido =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar, Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

mapaInvalido2 :: Mapa
mapaInvalido2 =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua, Agua]
        ]

------------------------------------------------------------------------
-- ESTADOS
------------------------------------------------------------------------

estadoValido1 :: Estado
estadoValido1 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido1 :: Estado
estadoInvalido1 = Estado {mapaEstado = mapaVazio, objetosEstado = [], minhocasEstado = []} -- Inválido: mapa vazio

estadoInvalido3 :: Estado
estadoInvalido3 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,-1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: Posição de disparo fora do mapa
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido2 :: Estado
estadoValido2 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (3,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Válido: Posição de disparo (3,2) é Terra, mas anterior (3,3) é Ar (exceção da bazuca)
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido4 :: Estado
estadoInvalido4 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (3,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: Posição (3,1) e anterior (3,2) são Terra
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido5 :: Estado
estadoInvalido5 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (3,0), explodeBarril = False} -- Inválido: Barril em Terra
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido6 :: Estado
estadoInvalido6 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (4,3), explodeBarril = False} -- Inválido: Barril em Pedra
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido7 :: Estado
estadoInvalido7 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: 2 Bazucas do mesmo dono
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoValido3 :: Estado
estadoValido3 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido4 :: Estado
estadoValido4 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido5 :: Estado
estadoValido5 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido_MinaSemTempo :: Estado
estadoValido_MinaSemTempo = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0} -- Válido: Mina pode ter tempo Nothing
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido9 :: Estado
estadoInvalido9 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: Dinamite tem de ter Just tempo
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido10 :: Estado
estadoInvalido10 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0} -- Inválido: Mina sobrepõe-se a Barril
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido11 :: Estado
estadoInvalido11 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0} -- Inválido: Dinamite sobrepõe-se a Barril
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido6 :: Estado
estadoValido6 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Válido: Bazuca pode sobrepor-se a Barril (não é Mina/Dinamite)
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido12 :: Estado
estadoInvalido12 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False} -- Inválido: Dois barris na mesma posição
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido13 :: Estado
estadoInvalido13 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Minhoca sobrepõe-se a Barril
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoValido7 :: Estado
estadoValido7 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,4), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido14 :: Estado
estadoInvalido14 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,4), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Minhoca sobrepõe-se a Barril
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoValido8 :: Estado
estadoValido8 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,3), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido9 :: Estado
estadoValido9 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (4,5), explodeBarril = False} -- Válido: Barril em Água
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}


estadoInvalido27 :: Estado
estadoInvalido27 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 3, donoDisparo = 0} -- Inválido: Tempo da Mina > 2
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido15 :: Estado
estadoInvalido15 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 8, donoDisparo = 0} -- Inválido: Tempo da Dinamite > 4
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido_BazucaExcecao :: Estado
estadoValido_BazucaExcecao = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,3), direcaoDisparo = Sul, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1} -- Válido: Posição (4,3) é Pedra, mas anterior (3,3) é Ar (exceção da bazuca)
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido17 :: Estado
estadoInvalido17 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,3), direcaoDisparo = Norte, tipoDisparo = Jetpack, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: Disparo do tipo Jetpack
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido18 :: Estado
estadoInvalido18 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Minhocas sobrepostas
        ]}

estadoValido10 :: Estado
estadoValido10 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Válido: Minhoca Morta em Água
        ]}

estadoInvalido19 :: Estado
estadoInvalido19 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Minhoca Viva em Água
        ]}

estadoInvalido20 :: Estado
estadoInvalido20 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Viva 0 (e em Água)
        ]}


estadoValido_VidaZero :: Estado
estadoValido_VidaZero = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Viva 0 (deveria ser Morta)
        ]}

estadoValido12 :: Estado
estadoValido12 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,4), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido21 :: Estado
estadoInvalido21 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,-2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Posição da minhoca fora do mapa
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido22 :: Estado
estadoInvalido22 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 101, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Vida > 100
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido23 :: Estado
estadoInvalido23 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva (-1), jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Vida < 0
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido_MinhocaForaMapa :: Estado
estadoInvalido_MinhocaForaMapa = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,-2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Posição (mesmo que Morta) tem de ser válida
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoValido_MunicaoZero :: Estado
estadoValido_MunicaoZero = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 0, minaMinhoca = 1, dinamiteMinhoca = 1} -- Válido: Munição >= 0
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido_DisparoForaMapa :: Estado
estadoInvalido_DisparoForaMapa = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (-1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- Inválido: Posição de disparo fora do mapa
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido25 :: Estado
estadoInvalido25 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,3), direcaoDisparo = Este, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 1} -- Inválido: Mina em Posição (3,3) que não é livre (é Ar, mas tem Minhoca)
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoInvalido26 :: Estado
estadoInvalido26 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,3), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,0), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Viva 0 (e em Água)
        ]}

estadoValido15 :: Estado
estadoValido15 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,3), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,0), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
estadoValido16 :: Estado
estadoValido16 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,6), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1} -- Válido: Posição (4,6) está fora do mapa, mas a validação de bazuca na Tarefa1 não verifica limites, apenas se é livre ou se anterior é livre.
        ,Barril {posicaoBarril = (1,0), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido_DisparosDuplicados :: Estado
estadoInvalido_DisparosDuplicados = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,5), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ,Disparo {posicaoDisparo = (0,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (0,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0} -- Inválido: Duas Minas do dono 0
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estadoInvalido_VidaZero2 :: Estado
estadoInvalido_VidaZero2 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,5), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ,Disparo {posicaoDisparo = (1,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} -- Inválido: Viva 0
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- | Definir aqui os testes do grupo para a Tarefa 1
testesTarefa1 :: [Estado]
testesTarefa1 = [
     estadoValido1
    ,estadoInvalido1
    ,estadoInvalido3
    ,estadoValido2
    ,estadoInvalido4
    ,estadoInvalido5
    ,estadoInvalido6
    ,estadoInvalido7
    ,estadoValido3
    ,estadoValido4
    ,estadoValido5
    ,estadoValido_MinaSemTempo      
    ,estadoInvalido9
    ,estadoInvalido10
    ,estadoInvalido11
    ,estadoValido6
    ,estadoInvalido12
    ,estadoInvalido13
    ,estadoValido7
    ,estadoInvalido14
    ,estadoValido8
    ,estadoValido9
    ,estadoInvalido27
    ,estadoInvalido15
    ,estadoValido_BazucaExcecao    
    ,estadoInvalido17
    ,estadoInvalido18
    ,estadoValido10
    ,estadoInvalido19
    ,estadoInvalido20
    ,estadoValido_VidaZero       
    ,estadoValido12
    ,estadoInvalido21
    ,estadoInvalido22
    ,estadoInvalido23
    ,estadoInvalido_MinhocaForaMapa 
    ,estadoValido_MunicaoZero      
    ,estadoInvalido_DisparoForaMapa 
    ,estadoInvalido25
    ,estadoInvalido26
    ,estadoValido15
    ,estadoValido16                
    ,estadoInvalido_DisparosDuplicados 
    ,estadoInvalido_VidaZero2     
    ]

dataTarefa1 :: IO TaskData
dataTarefa1 = do
    let testesMapasInvalidos = [Estado mapaInvalido [] [], Estado mapaInvalido2 [] []]
    let ins = testesTarefa1 ++ testesMapasInvalidos
    outs <- mapM (runTest . validaEstado) ins
    return $ T1 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa1