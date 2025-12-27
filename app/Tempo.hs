module Tempo where

import Worms
import Tarefa3 (avancaEstado)
import Labs2025

tempoPorTick :: Float
tempoPorTick = 0.4

limiteAcumulacao :: Float
limiteAcumulacao = 1.0 

reageTempo :: Float -> Worms -> Worms
reageTempo dt worms = 
    let 
        ataquePos = max 0 (wTicksAtaque worms - dt)
        movPos = max 0 (wTicksMovimento worms - dt)
        
        wormsComTimers = worms { wTicksAtaque = ataquePos, wTicksMovimento = movPos }
        
        tempoAcumulado = min limiteAcumulacao (wTempoAcumulado worms + dt)
    in processaTicks tempoAcumulado wormsComTimers

processaTicks :: Float -> Worms -> Worms
processaTicks tempo worms
    | tempo >= tempoPorTick = 
        let 
            novoEstado = avancaEstado (wEstado worms)
            wormsAtualizado = worms { 
                wEstado = novoEstado, 
                wTempoAcumulado = tempo - tempoPorTick 
            }
        in processaTicks (wTempoAcumulado wormsAtualizado) wormsAtualizado
    | otherwise = worms { wTempoAcumulado = tempo }