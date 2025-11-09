{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use foldl" #-}
{-# HLINT ignore "Use camelCase" #-}

module Main where
import Labs2025
import Tarefa1
import Tarefa2
import Magic
import Labs2025 (Estado (mapaEstado, objetosEstado, minhocasEstado), Objeto (tempoDisparo, Disparo, posicaoBarril, posicaoDisparo, direcaoDisparo, tipoDisparo, donoDisparo), TipoArma (Jetpack), Minhoca (Minhoca, posicaoMinhoca, vidaMinhoca, jetpackMinhoca, escavadoraMinhoca, bazucaMinhoca, minaMinhoca, dinamiteMinhoca))

mapaOk :: Mapa
mapaOk =
        [[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Ar,Ar,Ar,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Ar,Ar,Ar]
        ,[Terra,Terra,Terra,Pedra,Agua,Agua]
        ]

mapaBase :: Mapa
mapaBase = 
    [[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Pedra, Pedra, Ar, Ar, Ar, Ar, Ar]
    ,[Pedra, Pedra, Terra, Agua, Agua, Ar, Ar]
    ,[Pedra, Pedra, Terra, Agua, Agua, Agua, Ar]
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

-- Original: estadoValido1
estado0 :: Estado
estado0 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido1 (mapaVazio)
estado1 :: Estado
estado1 = Estado {mapaEstado = mapaVazio, objetosEstado = [], minhocasEstado = []} 

-- Original: estadoInvalido3 (Disparo fora do mapa)
estado2 :: Estado
estado2 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,-1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido2 (Bazuca em Terra, pos anterior Ar)
estado3 :: Estado
estado3 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (3,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido4 (Bazuca em Terra, pos anterior Terra)
estado4 :: Estado
estado4 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (3,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido5 (Barril em Terra)
estado5 :: Estado
estado5 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (3,0), explodeBarril = False} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido6 (Barril em Pedra)
estado6 :: Estado
estado6 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (4,3), explodeBarril = False} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido7 (Dois disparos Bazuca do mesmo dono)
estado7 :: Estado
estado7 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoValido3 (Disparos diferentes, mesmo dono)
estado8 :: Estado
estado8 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido4 (Disparos diferentes, mesmo dono)
estado9 :: Estado
estado9 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido5 (Disparos diferentes, donos diferentes)
estado10 :: Estado
estado10 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido_MinaSemTempo
estado11 :: Estado
estado11 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido9 (Dinamite com tempo Nothing)
estado12 :: Estado
estado12 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Nothing, donoDisparo = 0} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido10 (Mina sobre Barril)
estado13 :: Estado
estado13 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido11 (Dinamite sobre Barril)
estado14 :: Estado
estado14 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido6 (Bazuca sobre Barril - permitido)
estado15 :: Estado
estado15 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,0), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido12 (Dois Barris na mesma Posição)
estado16 :: Estado
estado16 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido13 (Barril sobre Minhoca)
estado17 :: Estado
estado17 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoValido7
estado18 :: Estado
estado18 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,4), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido14 (Minhoca sobre Barril)
estado19 :: Estado
estado19 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,4), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoValido8
estado20 :: Estado
estado20 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,3), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido9 (Barril em Agua)
estado21 :: Estado
estado21 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (4,5), explodeBarril = False} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}


-- Original: estadoInvalido27 (Mina com tempo Just 3)
estado22 :: Estado
estado22 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 3, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido15 (Dinamite com tempo Just 8)
estado23 :: Estado
estado23 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 8, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,2), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido_BazucaExcecao (Bazuca em Pedra, pos anterior Ar)
estado24 :: Estado
estado24 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (4,3), direcaoDisparo = Sul, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1} 
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido17 (Disparo Jetpack)
estado25 :: Estado
estado25 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,3), direcaoDisparo = Norte, tipoDisparo = Jetpack, tempoDisparo = Nothing, donoDisparo = 0} 
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido18 (Minhocas sobrepostas)
estado26 :: Estado
estado26 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}

-- Original: estadoValido10 (Minhoca Morta em Agua)
estado27 :: Estado
estado27 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}

-- Original: estadoInvalido19 (Minhoca Viva em Agua)
estado28 :: Estado
estado28 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}

-- Original: estadoInvalido20 (Minhoca Viva 0 em Agua)
estado29 :: Estado
estado29 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}


-- Original: estadoValido_VidaZero
estado30 :: Estado
estado30 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,3), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}

-- Original: estadoValido12
estado31 :: Estado
estado31 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,4), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido21 (Minhoca fora do mapa, Viva)
estado32 :: Estado
estado32 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,-2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido22 (Vida > 100)
estado33 :: Estado
estado33 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 101, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido23 (Vida < 0)
estado34 :: Estado
estado34 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva (-1), jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido_MinhocaForaMapa (Minhoca fora do mapa, Morta)
estado35 :: Estado
estado35 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,1), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,-2), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoValido_MunicaoZero
estado36 :: Estado
estado36 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 0, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido_DisparoForaMapa
estado37 :: Estado
estado37 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (-1,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,4), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido25 (Mina sobre Minhoca)
estado38 :: Estado
estado38 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,3), direcaoDisparo = Este, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (3,5), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}
    
-- Original: estadoInvalido26 (Minhoca Viva 0 em Agua)
estado39 :: Estado
estado39 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Norte, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (3,3), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 1}
        ,Barril {posicaoBarril = (1,0), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ]}

-- Original: estadoValido15 (Minhoca Morta em Agua)
estado40 :: Estado
estado40 = Estado {mapaEstado = mapaOk, objetosEstado =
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
    
-- Original: estadoValido16
estado41 :: Estado
estado41 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,6), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1} 
        ,Barril {posicaoBarril = (1,0), explodeBarril = False}
        ,Barril {posicaoBarril = (0,5), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido_DisparosDuplicados
estado42 :: Estado
estado42 = Estado {mapaEstado = mapaOk,  objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,5), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ,Disparo {posicaoDisparo = (0,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (0,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0} 
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoInvalido_VidaZero2 (CORRIGIDO para Válido)
estado43 :: Estado
estado43 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (0,2), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (4,5), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 1}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (2,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 1}
        ,Disparo {posicaoDisparo = (1,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1} 
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoTempDisparoBazuca (Invalido)
estado44 :: Estado
estado44 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

-- Original: estadoTempDisparoJetpack (Invalido)
estado45 :: Estado
estado45 = Estado {mapaEstado = mapaOk, objetosEstado =
        [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Oeste, tipoDisparo = Jetpack, tempoDisparo = Just 1, donoDisparo = 0}
        ,Barril {posicaoBarril = (2,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ,Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]}

estado46 :: Estado 
estado46 = Estado {mapaEstado = mapaBase, objetosEstado = [], minhocasEstado =
        [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}

estado47 :: Estado 
estado47 = Estado {mapaEstado = mapaBase, objetosEstado = [], minhocasEstado =
        [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}

estado48 :: Estado 
estado48 = Estado {mapaEstado = mapaBase, 
                   objetosEstado = [Disparo {posicaoDisparo = (2, 1), direcaoDisparo = Norte, tipoDisparo = Jetpack, tempoDisparo = Just 1, donoDisparo = 0}],
                   minhocasEstado = [Minhoca {posicaoMinhoca = Just (1, 2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
                }

testesTarefa1 :: [Estado]
testesTarefa1 = [
     estado0
    ,estado1
    ,estado2
    ,estado3
    ,estado4
    ,estado5
    ,estado6
    ,estado7
    ,estado8
    ,estado9
    ,estado10
    ,estado11      
    ,estado12
    ,estado13
    ,estado14
    ,estado15
    ,estado16
    ,estado17
    ,estado18
    ,estado19
    ,estado20
    ,estado21
    ,estado22
    ,estado23
    ,estado24    
    ,estado25
    ,estado26
    ,estado27
    ,estado28
    ,estado29
    ,estado30       
    ,estado31
    ,estado32
    ,estado33
    ,estado34
    ,estado35 
    ,estado36      
    ,estado37 
    ,estado38
    ,estado39
    ,estado40
    ,estado41                
    ,estado42 
    ,estado43
    ,estado44 
    ,estado45 
    ,estado46  
    ,estado47 
    ,estado48
    ]

dataTarefa1 :: IO TaskData
dataTarefa1 = do
    let testesMapasInvalidos = [Estado mapaInvalido [] [], Estado mapaInvalido2 [] []]
    let ins = testesTarefa1 ++ testesMapasInvalidos
    outs <- mapM (runTest . validaEstado) ins
    return $ T1 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa1