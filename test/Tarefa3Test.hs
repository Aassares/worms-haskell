{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use HUnit" #-}

module Main where

import Labs2025
import Tarefa3
import Tarefa0_2025
import Tarefa0_geral
import Magic

-- | MAPAS DE TESTE
-- Mapa 5x5 todo de Ar
mapaVazio :: Mapa
mapaVazio = replicate 5 (replicate 5 Ar)

-- Mapa 5x5 com chão de Terra na linha 3
mapaChaoTerra :: Mapa
mapaChaoTerra = [ [Ar, Ar, Ar, Ar, Ar],     -- 0
                  [Ar, Ar, Ar, Ar, Ar],     -- 1
                  [Ar, Ar, Ar, Ar, Ar],     -- 2
                  [Terra, Terra, Terra, Terra, Terra], -- 3
                  [Terra, Terra, Terra, Terra, Terra] ] -- 4

-- Mapa 5x5 com chão de Pedra na linha 3
mapaChaoPedra :: Mapa
mapaChaoPedra = [ [Ar, Ar, Ar, Ar, Ar],     -- 0
                  [Ar, Ar, Ar, Ar, Ar],     -- 1
                  [Ar, Ar, Ar, Ar, Ar],     -- 2
                  [Pedra, Pedra, Pedra, Pedra, Pedra], -- 3
                  [Pedra, Pedra, Pedra, Pedra, Pedra] ] -- 4

-- Mapa 5x5 com Agua na linha 2
mapaAgua :: Mapa
mapaAgua = [ [Ar, Ar, Ar, Ar, Ar],     -- 0
             [Ar, Ar, Ar, Ar, Ar],     -- 1
             [Agua, Agua, Agua, Agua, Agua], -- 2
             [Terra, Terra, Terra, Terra, Terra], -- 3
             [Terra, Terra, Terra, Terra, Terra] ] -- 4

-- | MINHOCAS DE TESTE
-- Helper para criar uma minhoca base (viva, 100hp, sem munições)
minhocaBase :: Posicao -> VidaMinhoca -> Minhoca
minhocaBase pos vida = Minhoca 
    { posicaoMinhoca = Just pos
    , vidaMinhoca = vida
    , jetpackMinhoca = 0
    , escavadoraMinhoca = 0
    , bazucaMinhoca = 0
    , minaMinhoca = 0
    , dinamiteMinhoca = 0
    }

mViva :: Posicao -> Minhoca
mViva pos = minhocaBase pos (Viva 100)

mFerida :: Posicao -> Minhoca
mFerida pos = minhocaBase pos (Viva 40)

mMorta :: Posicao -> Minhoca
mMorta pos = minhocaBase pos Morta

mSemPos :: Minhoca
mSemPos = (mViva (0,0)) {posicaoMinhoca = Nothing}

-- | Definir aqui os testes do grupo para a Tarefa 3
testesTarefa3 :: [Estado]
testesTarefa3 = 
    [ -- === TESTES DE MINHOCA (GRAVIDADE) ===
      
      -- T1: Minhoca no ar deve cair
      Estado mapaVazio [] [mViva (1, 1)],
      
      -- T2: Minhoca na água deve cair
      Estado mapaAgua [] [mViva (2, 2)],
      
      -- T3: Minhoca no chão (Terra) não deve cair
      Estado mapaChaoTerra [] [mViva (3, 3)],
      
      -- T4: Minhoca caindo na água deve morrer
      Estado mapaAgua [] [mViva (1, 2)], -- Posição (1,2) é Ar, (2,2) é Agua
      
      -- T5: Minhoca caindo para fora do mapa deve morrer e perder posição
      Estado (replicate 3 (replicate 3 Ar)) [] [mViva (2, 1)], -- Mapa 3x3, minhoca cai de (2,1) para (3,1)
      
      -- T6: Minhoca já morta não é afetada pela gravidade
      Estado mapaVazio [] [mMorta (1, 1)],
      
      -- T7: Minhoca sem posição não é afetada
      Estado mapaVazio [] [mSemPos],

      -- === TESTES DE BARRIL ===
      
      -- T8: Barril no chão (Terra) não ativa
      Estado mapaChaoTerra [Barril (3, 1) False] [],
      
      -- T9: Barril no ar (Ar) ativa (passa a explode=True)
      Estado mapaVazio [Barril (1, 1) False] [],
      
      -- T10: Barril na água (Agua) ativa (passa a explode=True)
      Estado mapaAgua [Barril (2, 1) False] [],
      
      -- T11: Barril com explode=True explode (d=5) e destrói Terra
      Estado mapaChaoTerra [Barril (2, 2) True] [], -- Explosão em (2,2) deve destruir Terra em (3,2) etc.

      -- === TESTES DE BAZUCA ===
      
      -- T12: Bazuca no ar avança na sua direção (Este)
      Estado mapaVazio [Disparo (1, 1) Este Bazuca Nothing 0] [],
      
      -- T13: Bazuca colide com Terra e explode (d=5)
      Estado mapaChaoTerra [Disparo (2, 2) Sul Bazuca Nothing 0] [], -- Vai colidir com Terra em (3,2)
      
      -- T14: Bazuca colide com Pedra e explode (d=5)
      Estado mapaChaoPedra [Disparo (2, 2) Sul Bazuca Nothing 0] [],
      
      -- T15: Bazuca colide com outra minhoca (posição não-livre) e explode
      Estado mapaVazio [Disparo (1, 1) Este Bazuca Nothing 0] [mViva (1, 2)], -- Vai colidir com minhoca
      
      -- T16: Bazuca atinge a borda do mapa (posição inválida) e é removida (Right [])
      Estado mapaVazio [Disparo (1, 4) Este Bazuca Nothing 0] [], -- Mapa 5x5, vai para (1,5)

      -- === TESTES DE DINAMITE ===
      
      -- T17: Dinamite no chão (Terra) para e aponta para Norte
      Estado mapaChaoTerra [Disparo (3, 2) Este Dinamite (Just 5) 0] [],
      
      -- T18: Dinamite no ar (direção Sul) cai verticalmente (aponta para Norte)
      Estado mapaVazio [Disparo (1, 1) Sul Dinamite (Just 5) 0] [],
      
      -- T19: Dinamite no ar (direção Este) faz parábola (rodaPosicaoDirecao)
      Estado mapaVazio [Disparo (1, 1) Este Dinamite (Just 5) 0] [],
      
      -- T20: Dinamite com tempo=0 explode (d=7)
      Estado mapaVazio [Disparo (2, 2) Norte Dinamite (Just 0) 0] [],

      -- === TESTES DE MINA ===
      
      -- T21: Mina no chão (Terra) para e aponta para Norte
      Estado mapaChaoTerra [Disparo (3, 2) Este Mina (Just 5) 0] [],
      
      -- T22: Mina no ar (direção Sul) cai verticalmente
      Estado mapaVazio [Disparo (1, 1) Sul Mina (Just 5) 0] [],
      
      -- T23: Mina no ar (outra direção) não cai (espera tempo ou ativação)
      Estado mapaVazio [Disparo (1, 1) Este Mina Nothing 0] [],

      -- T24: Mina (tempo=Nothing) é ativada (Just 2) por minhoca inimiga
      -- Dono = 0 em (1,1). Inimigo = 1 em (2,2). Mina = 0 em (2,1).
      Estado mapaVazio [Disparo (2, 1) Norte Mina Nothing 0] [mViva (1, 1), mViva (2, 2)],
      
      -- T25: Mina (tempo=Nothing) NÃO é ativada pelo dono
      -- Dono = 0 em (2,2). Mina = 0 em (2,1).
      Estado mapaVazio [Disparo (2, 1) Norte Mina Nothing 0] [mViva (2, 2)],
      
      -- T26: Mina com tempo=1 passa para tempo=0
      Estado mapaVazio [Disparo (2, 2) Norte Mina (Just 1) 0] [],
      
      -- T27: Mina com tempo=0 explode (d=3)
      Estado mapaVazio [Disparo (2, 2) Norte Mina (Just 0) 0] [],

      -- === TESTES DE DANOS (APLICADANOS) ===
      
      -- T28: Explosão de Dinamite (d=7, dano 70) fere minhoca (100hp -> 30hp)
      Estado mapaVazio [Disparo (2, 2) Norte Dinamite (Just 0) 0] [mViva (2, 2)],
      
      -- T29: Explosão de Bazuca (d=5, dano 50) mata minhoca (40hp -> Morta)
      Estado mapaVazio [Disparo (2, 2) Norte Bazuca (Just 0) 0] [mFerida (2, 2)],
      
      -- T30: Explosão destrói Terra
      Estado mapaChaoTerra [Disparo (2, 2) Sul Bazuca Nothing 0] [], -- Explosão em (3,2)
      
      -- T31: Explosão NÃO destrói Pedra
      Estado mapaChaoPedra [Disparo (2, 2) Sul Bazuca Nothing 0] [], -- Explosão em (3,2)
      
      -- T32: Teste de integração (Múltiplas ações)
      -- Minhoca 0 (1,1) (no ar) deve cair.
      -- Minhoca 1 (3,1) (em Terra) deve ficar.
      -- Barril (1,2) (no ar) deve ativar (explode=True).
      -- Bazuca (0,0) (indo Este) deve mover para (0,1).
      -- Dinamite (3,3) (em Terra) deve parar e apontar Norte.
      -- Mina (2,2) (tempo=0) deve explodir e ferir Minhoca 1 (3,1) (dano d=3, dist (1, -1) -> (3-3)*10 = 0... hmm, vamos aproximar)
      -- Mina (2,2) (tempo=0) explode. Minhoca 1 em (3,2). Dist (1,0) -> (3-2)*10 = 10 dano.
      Estado mapaChaoTerra 
             [Barril (1, 2) False, Disparo (0, 0) Este Bazuca Nothing 0, Disparo (3, 3) Este Dinamite (Just 3) 0, Disparo (2, 2) Norte Mina (Just 0) 0] 
             [mViva (1, 1), mViva (3, 2)]
    ]


-- | Código standard para correr os testes
dataTarefa3 :: IO TaskData
dataTarefa3 = do
    let ins = testesTarefa3
    outs <- mapM (runTest . avancaEstado) ins
    return $ T3 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa3