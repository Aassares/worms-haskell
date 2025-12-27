module Tempo where

import Worms
import Labs2025
import Tarefa0_geral (movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre, ePosicaoMapaLivre)
import Tarefa3 (avancaEstado)

-- | Tempo em segundos.
type Segundos = Float

-- | Função que avança o tempo no estado do jogo no Gloss.
reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms =
    let
        estadoAtual = wEstado worms
        novoEstado = avancaEstado estadoAtual 
    in 
        worms {wEstado = novoEstado}
  