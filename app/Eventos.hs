module Eventos where

import Graphics.Gloss.Interface.Pure.Game

import Worms
import Labs2025 

import Tarefa0_geral (atualizaIndiceLista, movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre)

-- | Função que altera o estado do jogo no Gloss.
reageEventos :: Event -> Worms -> Worms
-- | Função que reage a teclas específicas

-- 1. Movimento para a Esquerda
-- Quando a tecla ESQUERDA é pressionada (Down), mudamos a direção para Oeste e tentamos mover para Oeste.
reageEventos (EventKey (SpecialKey KeyLeft) Down _ _) worms = 
    let 
        wormsVirado = mudaDirecao Oeste worms      -- Primeiro vira a minhoca
    in 
        tentaMover Oeste wormsVirado               -- Depois tenta mover nessa direção

-- 2. Movimento para a Direita (Exemplo para adicionares depois)
reageEventos (EventKey (SpecialKey KeyRight) Down _ _) worms = 
    let 
        wormsVirado = mudaDirecao Este worms
    in 
        tentaMover Este wormsVirado


-- 3. Saltar (Tecla Cima)
reageEventos (EventKey (SpecialKey KeyUp) Down _ _) worms = 
    tentaMover Norte worms

-- 4. Trocar de Minhoca (Tecla Tab)
reageEventos (EventKey (SpecialKey KeyTab) Down _ _) worms = 
    mudaMinhocaAtiva worms

-- 5. Teclas para trocar de arma

reageEventos (EventKey (Char '1') Down _ _) worms = mudaArma (Just Escavadora) worms 
reageEventos (EventKey (Char '2') Down _ _) worms = mudaArma (Just Bazuca) worms 
reageEventos (EventKey (Char '3') Down _ _) worms = mudaArma (Just Jetpack) worms 
reageEventos (EventKey (Char '4') Down _ _) worms = mudaArma (Just Dinamite) worms 
reageEventos (EventKey (Char '5') Down _ _) worms = mudaArma (Just Mina) worms 

-- 6. Caso genérico (ignora outros eventos)

reageEventos _ worms = worms


-------------------------------------------------------------------------
-- Funções Auxiliares
-------------------------------------------------------------------------

tentaMover :: Direcao -> Worms -> Worms 
tentaMover direcao worms = 
    let 
        -- 1. Descobrir qual é a minhoca ativa e o estado atual
        indice = wMinhocaAtiva worms
        estado = wEstado worms
        minhocas = minhocasEstado estado
        mapa = mapaEstado estado 
        (nLinhas, nColunas) = dimensaoMatriz mapa 
        
        -- Acede à minhoca ativa (garante que o índice é válido no teu código principal)
        minhocaAtual = minhocas !! indice
    in
        case posicaoMinhoca minhocaAtual of
            Nothing -> worms -- Se a minhoca não estiver no mapa, não faz nada
            Just (l, c) -> 
                let 
                    -- 2. Calcular a nova posição
                    novaPos = case direcao of 
                        Oeste -> if c == 0 then (l, nColunas -1) 
                                 else (l, c - 1)
                        Este -> if c == nColunas - 1 then (l, 0) 
                                else (l, c + 1)
                        Norte -> (l - 1, c)
                        Sul -> (l + 1, c)
                        _ -> movePosicao direcao (l, c)  
                        
                in
                    -- 3. Verificar se a posição é válida (não tem parede, não sai do mapa)
                    if ePosicaoEstadoLivre novaPos estado
                    then 
                        -- 4. Atualizar a posição da minhoca
                        let 
                            novaMinhoca = minhocaAtual { posicaoMinhoca = Just novaPos }
                            novasMinhocas = atualizaIndiceLista indice novaMinhoca minhocas
                            novoEstado = estado { minhocasEstado = novasMinhocas }
                        in 
                            worms { wEstado = novoEstado }
                    else 
                        -- Se a posição estiver ocupada ou inválida, devolve o estado original
                        worms

-- | Função auxiliar que apenas atualiza a direção visual
mudaDirecao :: Direcao -> Worms -> Worms 
mudaDirecao novaDirecao worms = 
    let 
        indice = wMinhocaAtiva worms 
        listaDirecoes = wDirecoes worms 
        novasDirecoes = atualizaIndiceLista indice novaDirecao listaDirecoes
    in 
        worms {wDirecoes = novasDirecoes}

    

-- | Função auxiliar que avança para a próxima minhoca ativa
mudaMinhocaAtiva :: Worms -> Worms
mudaMinhocaAtiva worms = 
    let 
        indiceAtual = wMinhocaAtiva worms
        -- Vamos buscar o número total de minhocas ao estado
        numMinhocas = length (minhocasEstado (wEstado worms))
        
        -- Calcula o próximo índice (se for o último, volta ao 0)
        -- Usamos a função `mod` para criar este ciclo
        novoIndice = (indiceAtual + 1) `mod` numMinhocas
    in 
        worms { wMinhocaAtiva = novoIndice }

mudaArma :: Maybe TipoArma -> Worms -> Worms 
mudaArma arma worms = worms {wArmaASerUtilizada = arma}