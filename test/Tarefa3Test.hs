module Main where
    
import Labs2025
import Tarefa3
import Tarefa0_2025
import Tarefa0_geral
import Magic
import Labs2025 (Objeto(Barril, posicaoBarril, explodeBarril))

{--
mapaBase :: Mapa
mapaBase = 
    [[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Ar, Ar, Ar, Ar, Ar, Ar, Ar]
    ,[Pedra, Pedra, Ar, Ar, Ar, Ar, Ar]
    ,[Pedra, Pedra, Terra, Agua, Agua, Ar, Ar]
    ,[Pedra, Pedra, Terra, Agua, Agua, Agua, Ar]
    ]



estado0 :: Estado 
estado0 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado1 :: Estado 
estado1 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,5), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado2 :: Estado 
estado2 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,5), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado3 :: Estado 
estado3 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado4 :: Estado 
estado4 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado5 :: Estado 
estado5 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado6 :: Estado 
estado6 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (3,4), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado7 :: Estado 
estado7 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (5,6), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado8 :: Estado 
estado8 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado9 :: Estado 
estado9 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado10 :: Estado 
estado10 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado11 :: Estado 
estado11 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

estado12 :: Estado 
estado12 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [], 
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }



estado13 :: Estado 
estado13 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Barril {posicaoBarril = (3, 2), explodeBarril = True}], 
    minhocasEstado = []
    }
    
estado14 :: Estado 
estado14 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (1, 3), direcaoDisparo = Este, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0},
                     Disparo {posicaoDisparo = (1, 5), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 1}
                     ],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
                      ]
    }

estado15 :: Estado 
estado15 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (4, 1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado16 :: Estado 
estado16 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Barril {posicaoBarril = (4, 4), explodeBarril = False},
                     Barril {posicaoBarril = (1, 2), explodeBarril = False},
                     Barril {posicaoBarril = (2, 0), explodeBarril = False},
                     Barril {posicaoBarril = (3, 2), explodeBarril = False}
                    ],
    minhocasEstado = []
    }

estado17 :: Estado 
estado17 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 5), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado18 :: Estado 
estado18 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 6), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado19 :: Estado 
estado19 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 4), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado20 :: Estado 
estado20 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 4), direcaoDisparo = Oeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado21 :: Estado 
estado21 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 4), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado22 :: Estado 
estado22 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 4), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado23 :: Estado 
estado23 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (1, 2), direcaoDisparo = Nordeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0},
                     Disparo {posicaoDisparo = (1, 5), direcaoDisparo = Noroeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 1}
    ],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
                    ]              
    }

estado24 :: Estado 
estado24 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (1, 2), direcaoDisparo = Sudeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0},
                     Disparo {posicaoDisparo = (1, 5), direcaoDisparo = Sudoeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 1}
    ],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
                    ]              
    }

estado25 :: Estado 
estado25 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 4), direcaoDisparo = Sul, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado26 :: Estado 
estado26 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (4, 3), direcaoDisparo = Noroeste, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado27 :: Estado 
estado27 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (5, 3), direcaoDisparo = Sudeste, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]              
    }

estado28 :: Estado 
estado28 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (1, 0), direcaoDisparo = Sul, tipoDisparo = Mina, tempoDisparo = Just 2, donoDisparo = 0},
                     Disparo {posicaoDisparo = (2, 2), direcaoDisparo = Sudoeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 1}
    ],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
                    ]              
    }

estado29 :: Estado 
estado29 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (2, 1), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0},
                     Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 1}
    ],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (1,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
                    ]              
    }

estado30 :: Estado 
estado30 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 3), direcaoDisparo = Sudoeste, tipoDisparo = Dinamite, tempoDisparo = Just 2, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]           
    }

estado31 :: Estado 
estado31 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado32 :: Estado 
estado32 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado33 :: Estado 
estado33 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (2,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado34 :: Estado 
estado34 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (2,3), vidaMinhoca = Viva 20, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado35 :: Estado 
estado35 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Disparo {posicaoDisparo = (3, 2), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (2,3), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado36 :: Estado 
estado36 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},
                      Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
    ]           
    }

estado37 :: Estado 
estado37 = Estado {
    mapaEstado = mapaBase, 
    objetosEstado = [Barril {posicaoBarril = (2, 0), explodeBarril = False}],
    minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]
    }

testesTarefa3 :: [Estado]
testesTarefa3 = 
    [estado0, 
     estado1,
     estado2, 
     estado3,
     estado4,
     estado5,
     estado6,
     estado7,
     estado8,
     estado9,
     estado10,
     estado11,
     estado12,
     estado13,
     estado14,
     estado15,
     estado16,
     estado17,
     estado18,
     estado19,
     estado20,
     estado21,
     estado22,
     estado23,
     estado24,
     estado25,
     estado26,
     estado27,
     estado28,
     estado29,
     estado30,
     estado31,
     estado32,
     estado33,
     estado34,
     estado35,
     estado36,
     estado37
    ]

--}

testesTarefa3 :: [Estado]
testesTarefa3 = [Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar],[Ar,Terra,Ar,Ar,Ar],[Terra,Terra,Terra,Ar,Ar],[Pedra,Pedra,Pedra,Ar,Agua]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 62},Minhoca {posicaoMinhoca = Just (3,4), vidaMinhoca = Viva 0, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 62}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Agua,Agua],[Pedra,Pedra,Pedra,Agua,Agua]], objetosEstado = [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Nordeste, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 1},Disparo {posicaoDisparo = (1,3), direcaoDisparo = Nordeste, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,1), vidaMinhoca = Viva 100, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10},Minhoca {posicaoMinhoca = Just (2,3), vidaMinhoca = Viva 1, jetpackMinhoca = 10, escavadoraMinhoca = 10, bazucaMinhoca = 10, minaMinhoca = 10, dinamiteMinhoca = 10}]},Estado {mapaEstado = [[Terra,Terra,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Pedra,Pedra,Pedra,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Pedra,Terra,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]], objetosEstado = [Disparo {posicaoDisparo = (2,1), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0},Barril {posicaoBarril = (2,2), explodeBarril = True},Barril {posicaoBarril = (2,3), explodeBarril = False}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 20, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Terra,Terra],[Terra,Ar]], objetosEstado = [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Oeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar],[Ar,Ar]], objetosEstado = [Disparo {posicaoDisparo = (0,0), direcaoDisparo = Noroeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar],[Ar,Ar]], objetosEstado = [Disparo {posicaoDisparo = (1,0), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar],[Ar,Pedra,Pedra,Ar],[Terra,Terra,Terra,Terra]], objetosEstado = [Disparo {posicaoDisparo = (1,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,1), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (1,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar],[Ar,Ar,Ar],[Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (0,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar],[Ar,Ar,Ar],[Ar,Ar,Ar],[Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (2,2), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (2,1), vidaMinhoca = Viva 50, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1},Minhoca {posicaoMinhoca = Just (0,0), vidaMinhoca = Viva 90, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (1,2), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0},Barril {posicaoBarril = (1,2), explodeBarril = False}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (1,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Agua,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Pedra,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,5), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (0,0), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Barril {posicaoBarril = (6,2), explodeBarril = False}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Barril {posicaoBarril = (7,2), explodeBarril = False}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,2), direcaoDisparo = Nordeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (5,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,2), direcaoDisparo = Nordeste, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (4,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (0,9), direcaoDisparo = Este, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,3), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (7,2), direcaoDisparo = Este, tipoDisparo = Mina, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Sul, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Nordeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Sudeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Oeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Noroeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (4,2), direcaoDisparo = Sudoeste, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Terra,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (2,2), direcaoDisparo = Este, tipoDisparo = Dinamite, tempoDisparo = Just 3, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 0, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (6,2), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Just 0, donoDisparo = 0}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Barril {posicaoBarril = (6,2), explodeBarril = True}], minhocasEstado = [Minhoca {posicaoMinhoca = Just (6,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [Disparo {posicaoDisparo = (7,9), direcaoDisparo = Este, tipoDisparo = Mina, tempoDisparo = Just 4, donoDisparo = 0}], minhocasEstado = []},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Agua,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (7,3), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]},Estado {mapaEstado = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar],[Terra,Terra,Terra,Agua,Terra,Terra,Terra,Terra,Terra,Terra],[Pedra,Pedra,Pedra,Agua,Pedra,Pedra,Pedra,Pedra,Pedra,Pedra]], objetosEstado = [], minhocasEstado = [Minhoca {posicaoMinhoca = Just (8,3), vidaMinhoca = Morta, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}]}]

dataTarefa3 :: IO TaskData
dataTarefa3 = do
    let ins = testesTarefa3
    outs <- mapM (runTest . avancaEstado) ins
    return $ T3 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa3

