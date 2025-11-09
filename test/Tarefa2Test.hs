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

-- Estado para testar colisões entre minhocas (Move e Dispara)
estadoMinhocasJuntas :: Estado
estadoMinhocasJuntas = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,1), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

-- Estado para testar a Escavadora contra diferentes tipos de terreno
estadoMinhocaPertoDeParede :: Estado
estadoMinhocaPertoDeParede = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,3), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

-- Estado para testar movimento para Água e saltos diagonais
estadoMinhocaPertoDeAgua :: Estado
estadoMinhocaPertoDeAgua = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,3), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}

-- Estado para testar múltiplos disparos ativos [cite: 128]
estadoMinhocaComDisparosAtivos :: Estado
estadoMinhocaComDisparosAtivos = Estado {mapaEstado = mapaOk, objetosEstado =
        [Barril {posicaoBarril = (3,0), explodeBarril = False}
        ,Disparo {posicaoDisparo = (1,1), direcaoDisparo = Norte, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = 0}
        ,Disparo {posicaoDisparo = (1,2), direcaoDisparo = Norte, tipoDisparo = Dinamite, tempoDisparo = Just 4, donoDisparo = 1}
        ]
    , minhocasEstado =
        [Minhoca {posicaoMinhoca = Just (3,2), vidaMinhoca = Viva 100, jetpackMinhoca = 5, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 5, dinamiteMinhoca = 5}
        ,Minhoca {posicaoMinhoca = Just (4,5), vidaMinhoca = Viva 100, jetpackMinhoca = 6, escavadoraMinhoca = 5, bazucaMinhoca = 5, minaMinhoca = 3, dinamiteMinhoca = 4}
        ]}


testesTarefa2 :: [(NumMinhoca, Jogada, Estado)]
testesTarefa2 = [
    
   -- ESTADO BASE (Minhocas no chão)
    (0, Move Este, estadoBase),           -- Move: Válido (chão)
    (0, Move Oeste, estadoBase),          -- Move: Válido (chão)
    (0, Move Norte, estadoBase),          -- Salto: Válido (Norte, do chão)
    (0, Move Nordeste, estadoBase),       -- Salto: Válido (Nordeste, do chão)
    (0, Move Sul, estadoBase),            -- Move: Inválido (para Terra)
    (1, Move Este, estadoBase),           -- Move: Válido (M1 para Água) -> morre, nova pos
    (1, Move Oeste, estadoBase),          -- Move: Válido (M1 para Pedra)
    (1, Move Norte, estadoBase),          -- Salto: Válido (M1 de Pedra)
    (1, Move Sul, estadoBase),            -- Move: Inválido (M1 para fora do mapa) -> morre, s/ pos

    -- ESTADO MINHOCA NO AR (Movimento inválido)
    (0, Move Este, estadoMinhocaNoAr),    -- Move: Inválido (no ar)
    (0, Move Oeste, estadoMinhocaNoAr),   -- Move: Inválido (no ar)
    (0, Move Norte, estadoMinhocaNoAr),   -- Salto: Inválido (no ar)
    (0, Move Sul, estadoMinhocaNoAr),     -- Move: Inválido (no ar)
    (0, Move Nordeste, estadoMinhocaNoAr),-- Salto: Inválido (no ar)
    (0, Move Noroeste, estadoMinhocaNoAr),-- Salto: Inválido (no ar)

    -- ESTADO MINHOCA MORTA (Inválido)
    (0, Move Oeste, estadoMinhocaMorta),  -- Move: Inválido (morta)
    (0, Move Norte, estadoMinhocaMorta),  -- Move: Inválido (morta)

    -- ESTADO MINHOCA SEM POSICAO (Inválido)
    (0, Move Oeste, estadoMinhocaSemPosicao), -- Move: Inválido (sem pos)
    (0, Move Norte, estadoMinhocaSemPosicao), -- Move: Inválido (sem pos)

    -- ESTADO MINHOCA NA BORDA DO MAPA
    (0, Move Este, estadoMinhocaNaBordaDoMapa1),    -- Move: Válido (M0 em (3,0) -> (3,1))
    (0, Move Oeste, estadoMinhocaNaBordaDoMapa1),   -- Move: Inválido (M0 em (3,0) -> fora) -> morre, s/ pos
    (0, Move Norte, estadoMinhocaNaBordaDoMapa1),   -- Salto: Válido (M0 em (3,0) -> (2,0))
    (0, Move Este, estadoMinhocaNaBordaDoMapa2),    -- Move: Inválido (M0 em (0,0), no ar)
    (0, Move Norte, estadoMinhocaNaBordaDoMapa2),   -- Salto: Inválido (M0 em (0,0), no ar E fora)

    -- TESTES DE COLISÃO (Move)
    (0, Move Este, estadoMinhocasJuntas),        -- Move: Inválido (M0 colide com M1)
    (1, Move Oeste, estadoMinhocasJuntas),       -- Move: Inválido (M1 colide com M0)
    (0, Move Oeste, estadoMinhocaContraBarril),  -- Move: Inválido (M0 colide com Barril)
    (0, Move Sul, estadoMinhocaEmcimaDeBarril),  -- Move: Inválido (M0 colide com Barril)
    (1, Move Este, estadoMinhocaContraParede),   -- Move: Válido (M1 (4,4)Pedra -> (4,5)Agua) -> morre
    (1, Move Oeste, estadoMinhocaContraParede),  -- Move: Inválido (M1 (4,4)Pedra -> (4,3)Terra)

    -- TESTES DE SALTO DIAGONAL
    (0, Move Noroeste, estadoMinhocaPertoDeAgua), -- Salto: Válido (M0 (3,3)Terra -> (2,2)Ar)
    (0, Move Sudoeste, estadoMinhocaPertoDeAgua), -- Move: Inválido (M0 (3,3)Terra -> (4,2)Terra)

    ---------------------------------------------------------------
    -- Testes de DISPARAR (Dispara) - CONDIÇÕES GERAIS
    ---------------------------------------------------------------

    -- ESTADO MINHOCA MORTA (Inválido)
    (0, Dispara Bazuca Este, estadoMinhocaMorta),      -- Dispara: Inválido (morta)
    (0, Dispara Jetpack Norte, estadoMinhocaMorta),    -- Dispara: Inválido (morta)

    -- ESTADO MINHOCA SEM POSICAO (Inválido)
    (0, Dispara Mina Sul, estadoMinhocaSemPosicao),      -- Dispara: Inválido (sem pos)
    (0, Dispara Escavadora Oeste, estadoMinhocaSemPosicao),-- Dispara: Inválido (sem pos)

    -- ESTADO MINHOCA SEM MUNICAO (Inválido)
    (0, Dispara Jetpack Este, estadoMinhocaSemMunicao),    -- Dispara: Inválido (sem munição)
    (0, Dispara Escavadora Sul, estadoMinhocaSemMunicao),  -- Dispara: Inválido (sem munição)
    (0, Dispara Bazuca Este, estadoMinhocaSemMunicao),    -- Dispara: Inválido (sem munição)
    (0, Dispara Mina Este, estadoMinhocaSemMunicao),      -- Dispara: Inválido (sem munição)
    (0, Dispara Dinamite Este, estadoMinhocaSemMunicao),  -- Dispara: Inválido (sem munição)

    -- ESTADO MINHOCA COM DISPARO ATIVO (Inválido se for a mesma arma)
    (0, Dispara Bazuca Este, estadoMinhocaComDisparoAtivo), -- Dispara: Inválido (M0 já tem Bazuca)
    (0, Dispara Mina Este, estadoMinhocaComDisparoAtivo),   -- Dispara: Válido (Mina é arma diferente)
    (0, Dispara Mina Este, estadoMinhocaComDisparosAtivos), -- Dispara: Inválido (M0 já tem Mina)
    (1, Dispara Dinamite Sul, estadoMinhocaComDisparosAtivos),-- Dispara: Inválido (M1 já tem Dinamite)
    (1, Dispara Bazuca Norte, estadoMinhocaComDisparosAtivos),-- Dispara: Válido (Bazuca é arma diferente)

    ---------------------------------------------------------------
    -- Testes de DISPARAR - JETPACK (COBRE aplicaJetpack)
    ---------------------------------------------------------------
    (0, Dispara Jetpack Este, estadoBase),        -- Cobre: aplicaJetpack (Destino livre)
    (0, Dispara Jetpack Sul, estadoBase),         -- Cobre: aplicaJetpack (Destino ocupado)
    (1, Dispara Jetpack Este, estadoMinhocaPertoDeAgua), -- Cobre: aplicaJetpack (Destino fora do mapa)

    ---------------------------------------------------------------
    -- Testes de DISPARAR - ESCAVADORA (COBRE aplicaEscavadora)
    ---------------------------------------------------------------
    (0, Dispara Escavadora Oeste, estadoMinhocaPertoDeParede),-- Cobre: aplicaEscavadora (Válido - Terra)
    (0, Dispara Escavadora Norte, estadoMinhocaPertoDeParede), -- Cobre: aplicaEscavadora (Válido - Ar)
    (1, Dispara Escavadora Este, estadoMinhocaPertoDeParede),  -- Cobre: aplicaEscavadora (Inválido - Pedra)
    (0, Dispara Escavadora Sul, estadoMinhocaPertoDeParede),   -- Cobre: aplicaEscavadora (Inválido - Minhoca)
    (0, Dispara Escavadora Oeste, estadoMinhocaContraBarril), -- Cobre: aplicaEscavadora (Inválido - Barril)

    ---------------------------------------------------------------
    -- Testes de DISPARAR - BAZUCA (COBRE aplicaBazuca)
    ---------------------------------------------------------------
    (0, Dispara Bazuca Este, estadoBase),        -- Cobre: aplicaBazuca (Válido)
    (0, Dispara Bazuca Norte, estadoMinhocaNaBordaDoMapa2), -- Cobre: aplicaBazuca (Inválido - Fora do mapa)

    ---------------------------------------------------------------
    -- Testes de DISPARAR - MINA e DINAMITE
    ---------------------------------------------------------------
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

    ---------------------------------------------------------------
    -- NOVO TESTE - COBRE A LINHA 85 de efetuaDisparo
    ---------------------------------------------------------------
    (99, Dispara Jetpack Este, estadoBase)

    ]