module Tempo where

import Worms
import Labs2025
import Tarefa3

type Segundos = Float

reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms =
    let
        estadoAtual = wEstado worms
        novoEstado = avancaEstado estadoAtual 
    in 
        worms {wEstado = novoEstado}