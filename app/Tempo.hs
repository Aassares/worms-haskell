module Tempo where

import Worms
import Labs2025
import Tarefa3

type Segundos = Float

reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms =
    let
        estadoAtual = wEstado worms
        listaObjetos = objetosEstado estadoAtual
        
        resultados = [avancaObjeto estadoAtual i obj 
                     | (i, obj) <- zip [0..] listaObjetos]

        novasExplosoes = concat [map fst danos 
                                | (obj, Right danos) <- zip listaObjetos resultados,
                                  not (eExcalibur obj)]
        
        explosoesVisuais = [(pos, 1) | pos <- novasExplosoes] 
                        ++ [(pos, t - 1) | (pos, t) <- wExplosoes worms, t > 0]

        novoEstado = avancaEstado estadoAtual

        timerAtual = wTimerAcao worms 
        novoTimer = if timerAtual > 0 then timerAtual - 1 else 0  
    in 
        worms {
            wEstado = novoEstado, 
            wTimerAcao = novoTimer, 
            wExplosoes = explosoesVisuais
        }

eExcalibur :: Objeto -> Bool
eExcalibur (Disparo _ _ Excalibur _ _) = True
eExcalibur _ = False