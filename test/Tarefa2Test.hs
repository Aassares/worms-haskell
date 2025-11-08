module Main where

import Labs2025
import Tarefa2
import Magic

-- | Funções principais para correr os testes (não mexer)
dataTarefa2 :: IO TaskData
dataTarefa2 = do
    let ins = testesTarefa2
    outs <- mapM (runTest . uncurry3 efetuaJogada) ins
    return $ T2 ins outs
    where uncurry3 f (a,b,c) = f a b c

main :: IO ()
main = runFeedback =<< dataTarefa2

-- | Mapa 8x6 usado para os testes da Tarefa 2.
-- Idêntico ao da T3 para consistência.
mapaTestesT2 :: Mapa
mapaTestesT2 =
  [ [Ar, Ar, Ar, Ar, Ar, Ar, Ar, Ar]    -- L0
  , [Ar, Ar, Ar, Ar, Ar, Ar, Ar, Ar]    -- L1
  , [Ar, Ar, Ar, Ar, Ar, Ar, Ar, Ar]    -- L2: Posição inicial (2,0) está "no chão"
  , [Terra, Terra, Pedra, Pedra, Ar, Ar, Ar, Ar] -- L3: Chão (Terra e Pedra)
  , [Terra, Terra, Terra, Pedra, Agua, Agua, Ar, Ar] -- L4: Água
  , [Ar, Ar, Ar, Ar, Ar, Ar, Ar, Ar]    -- L5: Fundo falso (Ar) para cair fora
  ]

-- | Funções auxiliares para criar minhocas
minhocaBase :: Posicao -> Minhoca
minhocaBase pos = Minhoca (Just pos) (Viva 100) 1 1 1 1 1

minhocaMorta :: Posicao -> Minhoca
minhocaMorta pos = Minhoca (Just pos) Morta 1 1 1 1 1

minhocaSemPos :: Minhoca
minhocaSemPos = Minhoca Nothing Morta 1 1 1 1 1

-- | Minhoca sem munição de Bazuca (para testes de `disparoValido`)
minhocaSemMunicao :: Posicao -> Minhoca
minhocaSemMunicao pos = Minhoca (Just pos) (Viva 100) 1 1 0 1 1

-- | Estados base para os testes
estadoT2_Base :: Estado
estadoT2_Base = Estado mapaTestesT2 [] [minhocaBase (2,0)]

estadoT2_Bloqueado :: Estado
estadoT2_Bloqueado = Estado mapaTestesT2 [] [minhocaBase (2,0), minhocaBase (2,1)]

estadoT2_Barril :: Estado
estadoT2_Barril = Estado mapaTestesT2 [Barril (2,1) False] [minhocaBase (2,0)]

estadoT2_Agua :: Estado
estadoT2_Agua = Estado mapaTestesT2 [] [minhocaBase (3,3)]

estadoT2_NoAr :: Estado
estadoT2_NoAr = Estado mapaTestesT2 [] [minhocaBase (1,5)] -- (1,5) está sobre Ar (2,5)

estadoT2_ForaMapa :: Estado
estadoT2_ForaMapa = Estado mapaTestesT2 [] [minhocaBase (5,1)] -- (5,1) está sobre Ar (6,1 é inválido)

estadoT2_Morta :: Estado
estadoT2_Morta = Estado mapaTestesT2 [] [minhocaMorta (2,0)]

estadoT2_SemPos :: Estado
estadoT2_SemPos = Estado mapaTestesT2 [] [minhocaSemPos]

estadoT2_SemMunicao :: Estado
estadoT2_SemMunicao = Estado mapaTestesT2 [] [minhocaSemMunicao (2,0)]

estadoT2_Duplicado :: Estado
estadoT2_Duplicado = Estado mapaTestesT2 [Disparo (0,0) Este Bazuca Nothing 0] [minhocaBase (2,0)]


-- | Lista de testes para a Tarefa 2.
testesTarefa2 :: [(NumMinhoca, Jogada, Estado)]
testesTarefa2 =
    [ -- Testes de Movimento (Move / movimentarMinhoca)
      testeT2_01_Move_Sucesso_Chao
    , testeT2_02_Move_Bloqueado_Terra
    , testeT2_03_Move_Bloqueado_Pedra
    , testeT2_04_Move_Bloqueado_Minhoca
    , testeT2_05_Move_Bloqueado_Barril
    , testeT2_06_Move_Queda_Agua
    , testeT2_07_Move_Queda_ForaMapa
    , testeT2_08_Move_Invalido_Morta
    , testeT2_09_Move_Invalido_SemPos
    , testeT2_10_Move_Invalido_NoAr
    , testeT2_11_Move_Salto_Sucesso
    , testeT2_12_Move_Salto_Invalido_NoAr

    -- Testes de Validação de Disparo (disparoValido)
    , testeT2_13_Dispara_Invalido_Morta
    , testeT2_14_Dispara_Invalido_SemPos
    , testeT2_15_Dispara_Invalido_SemMunicao
    , testeT2_16_Dispara_Invalido_Duplicado

    -- Testes de Ações de Disparo (aplicaJetpack)
    , testeT2_17_Dispara_Jetpack_Sucesso
    , testeT2_18_Dispara_Jetpack_Falha_Obstaculo

    -- Testes de Ações de Disparo (aplicaEscavadora)
    , testeT2_19_Dispara_Escavadora_Sucesso_Terra
    , testeT2_20_Dispara_Escavadora_Sucesso_Ar
    , testeT2_21_Dispara_Escavadora_Falha_Pedra
    , testeT2_22_Dispara_Escavadora_Falha_Minhoca

    -- Testes de Ações de Disparo (aplicaBazuca)
    , testeT2_23_Dispara_Bazuca_Sucesso
    , testeT2_24_Dispara_Bazuca_ForaMapa

    -- Testes de Ações de Disparo (aplicaMina / aplicaDinamite / colocaArma)
    , testeT2_25_Dispara_Mina_Sucesso_DestinoOcupado
    , testeT2_26_Dispara_Mina_Sucesso_DestinoLivre
    , testeT2_27_Dispara_Dinamite_Sucesso_DestinoOcupado
    , testeT2_28_Dispara_Dinamite_Sucesso_DestinoLivre
    ]

-- --- Definição dos Testes Individuais ---

-- Teste 01: Move: Sucesso no chão (Este)
-- (2,0) -> (2,1). Posição (2,0) está no chão (sobre (3,0) Terra).
testeT2_01_Move_Sucesso_Chao :: (NumMinhoca, Jogada, Estado)
testeT2_01_Move_Sucesso_Chao = (0, Move Este, estadoT2_Base)

-- Teste 02: Move: Bloqueado por Terra (Sul)
-- (2,0) -> (3,0). (3,0) é Terra. Fica em (2,0).
testeT2_02_Move_Bloqueado_Terra :: (NumMinhoca, Jogada, Estado)
testeT2_02_Move_Bloqueado_Terra = (0, Move Sul, estadoT2_Base)

-- Teste 03: Move: Bloqueado por Pedra (Este)
-- (2,2) -> (2,3). (2,3) é Pedra. Fica em (2,2).
testeT2_03_Move_Bloqueado_Pedra :: (NumMinhoca, Jogada, Estado)
testeT2_03_Move_Bloqueado_Pedra = (0, Move Este, estadoT2_Base { minhocasEstado = [minhocaBase (2,2)] })

-- Teste 04: Move: Bloqueado por Minhoca (Este)
-- (2,0) -> (2,1). (2,1) tem M1. Fica em (2,0).
testeT2_04_Move_Bloqueado_Minhoca :: (NumMinhoca, Jogada, Estado)
testeT2_04_Move_Bloqueado_Minhoca = (0, Move Este, estadoT2_Bloqueado)

-- Teste 05: Move: Bloqueado por Barril (Este)
-- (2,0) -> (2,1). (2,1) tem Barril. Fica em (2,0).
testeT2_05_Move_Bloqueado_Barril :: (NumMinhoca, Jogada, Estado)
testeT2_05_Move_Bloqueado_Barril = (0, Move Este, estadoT2_Barril)

-- Teste 06: Move: Cai na Água (Este) e morre
-- (3,3) -> (3,4) (Ar) -> (3,5) -> (3,6) -> (3,7) -> (4,3) -> (4,4) é Agua.
-- Move (3,3) para (4,4) (Agua). Deve ir para (4,4) e ficar Morta.
testeT2_06_Move_Queda_Agua :: (NumMinhoca, Jogada, Estado)
testeT2_06_Move_Queda_Agua = (0, Move Sudeste, estadoT2_Agua) -- (3,3) -> (4,4)

-- Teste 07: Move: Cai fora do mapa e morre
-- (5,1) -> (6,1) (Sul). (6,1) é inválido. Deve ficar Morta e Posição Nothing.
testeT2_07_Move_Queda_ForaMapa :: (NumMinhoca, Jogada, Estado)
testeT2_07_Move_Queda_ForaMapa = (0, Move Sul, estadoT2_ForaMapa)

-- Teste 08: Move: Inválido (Minhoca Morta)
-- Estado não deve mudar.
testeT2_08_Move_Invalido_Morta :: (NumMinhoca, Jogada, Estado)
testeT2_08_Move_Invalido_Morta = (0, Move Este, estadoT2_Morta)

-- Teste 09: Move: Inválido (Sem Posição)
-- Estado não deve mudar.
testeT2_09_Move_Invalido_SemPos :: (NumMinhoca, Jogada, Estado)
testeT2_09_Move_Invalido_SemPos = (0, Move Este, estadoT2_SemPos)

-- Teste 10: Move: Inválido (Minhoca no Ar)
-- (1,5) está no Ar. Não pode mover-se. Fica em (1,5).
testeT2_10_Move_Invalido_NoAr :: (NumMinhoca, Jogada, Estado)
testeT2_10_Move_Invalido_NoAr = (0, Move Este, estadoT2_NoAr)

-- Teste 11: Move: Salto com Sucesso (Norte)
-- (2,0) está no chão. Salta para (1,0).
testeT2_11_Move_Salto_Sucesso :: (NumMinhoca, Jogada, Estado)
testeT2_11_Move_Salto_Sucesso = (0, Move Norte, estadoT2_Base)

-- Teste 12: Move: Salto Inválido (No Ar)
-- (1,5) está no Ar. Não pode saltar. Fica em (1,5).
testeT2_12_Move_Salto_Invalido_NoAr :: (NumMinhoca, Jogada, Estado)
testeT2_12_Move_Salto_Invalido_NoAr = (0, Move Norte, estadoT2_NoAr)


-- Teste 13: Dispara: Inválido (Morta)
-- Estado não deve mudar.
testeT2_13_Dispara_Invalido_Morta :: (NumMinhoca, Jogada, Estado)
testeT2_13_Dispara_Invalido_Morta = (0, Dispara Bazuca Este, estadoT2_Morta)

-- Teste 14: Dispara: Inválido (Sem Posição)
-- Estado não deve mudar.
testeT2_14_Dispara_Invalido_SemPos :: (NumMinhoca, Jogada, Estado)
testeT2_14_Dispara_Invalido_SemPos = (0, Dispara Bazuca Este, estadoT2_SemPos)

-- Teste 15: Dispara: Inválido (Sem Munição)
-- Testa `encontraQuantidadeArmaMinhoca`. Estado não deve mudar.
testeT2_15_Dispara_Invalido_SemMunicao :: (NumMinhoca, Jogada, Estado)
testeT2_15_Dispara_Invalido_SemMunicao = (0, Dispara Bazuca Este, estadoT2_SemMunicao)

-- Teste 16: Dispara: Inválido (Disparo Duplicado)
-- Testa `minhocaTemDisparo`. Estado não deve mudar.
testeT2_16_Dispara_Invalido_Duplicado :: (NumMinhoca, Jogada, Estado)
testeT2_16_Dispara_Invalido_Duplicado = (0, Dispara Bazuca Este, estadoT2_Duplicado)


-- Teste 17: Dispara: Jetpack com Sucesso
-- (2,0) -> (2,1) (Ar). Munição Jetpack deve descer.
testeT2_17_Dispara_Jetpack_Sucesso :: (NumMinhoca, Jogada, Estado)
testeT2_17_Dispara_Jetpack_Sucesso = (0, Dispara Jetpack Este, estadoT2_Base)

-- Teste 18: Dispara: Jetpack Falha (Obstáculo)
-- (2,0) -> (3,0) (Terra). Posição não muda, munição desce.
testeT2_18_Dispara_Jetpack_Falha_Obstaculo :: (NumMinhoca, Jogada, Estado)
testeT2_18_Dispara_Jetpack_Falha_Obstaculo = (0, Dispara Jetpack Sul, estadoT2_Base)


-- Teste 19: Dispara: Escavadora Sucesso (Terra)
-- (2,0) -> (3,0) (Terra). Move-se para (3,0), mapa(3,0) vira Ar, munição desce.
testeT2_19_Dispara_Escavadora_Sucesso_Terra :: (NumMinhoca, Jogada, Estado)
testeT2_19_Dispara_Escavadora_Sucesso_Terra = (0, Dispara Escavadora Sul, estadoT2_Base)

-- Teste 20: Dispara: Escavadora Sucesso (Ar)
-- (2,0) -> (2,1) (Ar). Move-se para (2,1), munição desce.
testeT2_20_Dispara_Escavadora_Sucesso_Ar :: (NumMinhoca, Jogada, Estado)
testeT2_20_Dispara_Escavadora_Sucesso_Ar = (0, Dispara Escavadora Este, estadoT2_Base)

-- Teste 21: Dispara: Escavadora Falha (Pedra)
-- (2,2) -> (2,3) (Pedra). Posição não muda, munição desce.
testeT2_21_Dispara_Escavadora_Falha_Pedra :: (NumMinhoca, Jogada, Estado)
testeT2_21_Dispara_Escavadora_Falha_Pedra = (0, Dispara Escavadora Este, estadoT2_Base { minhocasEstado = [minhocaBase (2,2)] })

-- Teste 22: Dispara: Escavadora Falha (Minhoca)
-- (2,0) -> (2,1) (Minhoca M1). Posição não muda, munição desce.
testeT2_22_Dispara_Escavadora_Falha_Minhoca :: (NumMinhoca, Jogada, Estado)
testeT2_22_Dispara_Escavadora_Falha_Minhoca = (0, Dispara Escavadora Este, estadoT2_Bloqueado)


-- Teste 23: Dispara: Bazuca Sucesso
-- (2,0) -> Bazuca Este. Objeto Disparo é criado em (2,1). Munição desce.
testeT2_23_Dispara_Bazuca_Sucesso :: (NumMinhoca, Jogada, Estado)
testeT2_23_Dispara_Bazuca_Sucesso = (0, Dispara Bazuca Este, estadoT2_Base)

-- Teste 24: Dispara: Bazuca Falha (Fora do Mapa)
-- (2,7) -> Bazuca Este. Destino (2,8) é inválido. Objeto *não* é criado. Munição desce.
testeT2_24_Dispara_Bazuca_ForaMapa :: (NumMinhoca, Jogada, Estado)
testeT2_24_Dispara_Bazuca_ForaMapa = (0, Dispara Bazuca Este, estadoT2_Base { minhocasEstado = [minhocaBase (2,7)] })


-- Teste 25: Dispara: Mina (Destino Ocupado - Terra)
-- (2,0) -> Mina Sul. Destino (3,0) é Terra. Mina é colocada em (2,0).
testeT2_25_Dispara_Mina_Sucesso_DestinoOcupado :: (NumMinhoca, Jogada, Estado)
testeT2_25_Dispara_Mina_Sucesso_DestinoOcupado = (0, Dispara Mina Sul, estadoT2_Base)

-- Teste 26: Dispara: Mina (Destino Livre - Ar)
-- (2,0) -> Mina Este. Destino (2,1) é Ar. Mina é colocada em (2,1).
testeT2_26_Dispara_Mina_Sucesso_DestinoLivre :: (NumMinhoca, Jogada, Estado)
testeT2_26_Dispara_Mina_Sucesso_DestinoLivre = (0, Dispara Mina Este, estadoT2_Base)

-- Teste 27: Dispara: Dinamite (Destino Ocupado - Terra)
-- (2,0) -> Dinamite Sul. Destino (3,0) é Terra. Dinamite é colocada em (2,0).
testeT2_27_Dispara_Dinamite_Sucesso_DestinoOcupado :: (NumMinhoca, Jogada, Estado)
testeT2_27_Dispara_Dinamite_Sucesso_DestinoOcupado = (0, Dispara Dinamite Sul, estadoT2_Base)

-- Teste 28: Dispara: Dinamite (Destino Livre - Ar)
-- (2,0) -> Dinamite Este. Destino (2,1) é Ar. Dinamite é colocada em (2,1).
testeT2_28_Dispara_Dinamite_Sucesso_DestinoLivre :: (NumMinhoca, Jogada, Estado)
testeT2_28_Dispara_Dinamite_Sucesso_DestinoLivre = (0, Dispara Dinamite Este, estadoT2_Base)



