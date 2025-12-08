module Eventos where

import Graphics.Gloss.Interface.Pure.Game

import Worms
import Labs2025 

import Tarefa0_geral (atualizaIndiceLista, movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre)

-- | Função que altera o estado do jogo no Gloss.
reageEventos :: Event -> Worms -> Worms
reageEventos _ it = it

-- Movimento minhoca para a esquerda 
reageEventos (EventKey (SpecialKey KeyLeft) Down _ _) worms = 
    mudaDirecao Oeste (tentaMover Este worms )


tentaMover :: Direcao -> Worms -> Worms 
tentaMover direcao worms = 
    let 
        -- 1. Descobrir qual é a minhoca ativa e o estado atual
        indice = wMinhocaAtiva worms
        estado = wEstado worms
        minhocas = minhocasEstado estado
        
        -- Acede à minhoca ativa (usamos 'encontraIndiceLista' para segurança, ou '!!' se garantires que existe)
        minhocaAtual = minhocas !! indice
    in
        case posicaoMinhoca minhocaAtual of
            Nothing -> worms -- Se a minhoca não estiver no mapa, não faz nada
            Just posAtual -> 
                let 
                    -- 2. Calcular a nova posição
                    novaPos = movePosicao direcao posAtual
                in
                    -- 3. Verificar se a posição é válida (não tem parede, não sai do mapa, etc.)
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
                        -- Se a posição estiver ocupada ou for inválida, não mexe
                        worms

-- | Função auxiliar que apenas atualiza a direção (para a imagem virar para a esq/dir).
mudaDirecao :: Direcao -> Worms -> Worms 
mudaDirecao novaDirecao worms = 
    let 
        indice = wMinhocaAtiva worms 
        listaDirecoes = wDirecoes worms 
        novasDirecoes = atualizaIndiceLista indice novaDirecao listaDirecoes
    in 
        worms {wDirecoes = novasDirecoes}