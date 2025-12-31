{-|
Module      : Tempo
Description : Gestão da passagem do tempo e atualização de efeitos visuais.

O módulo 'Tempo' faz a ponte entre a **Tarefa 3** (avanço físico) e a componente 
visual das **Tarefas 5 e 6**, tratando especialmente de efeitos temporários.

== Racional da Tática do Bot (Tarefa 4)
O avanço do tempo é o que permite ao bot da **Tarefa 4** ver as suas ações concretizadas. 
A física de ticks garante que o /raycasting/ feito pela IA no momento da decisão seja 
coerente com o estado do mapa no momento do disparo.

== Interface Gráfica (Tarefas 5 e 6)
Este módulo resolve um dos maiores desafios da interface: a **Persistência de Explosões**:

* **Lógica Visual**: Enquanto a 'avancaEstado' (Tarefa 3) remove disparos e aplica danos 
  instantaneamente, o campo 'wExplosoes' guarda a posição para que o 'Desenhar' possa 
  renderizar a explosão durante vários frames.
* **Sincronização**: Gere o 'wTimerAcao', que controla o tempo que o sprite da minhoca 
  fica na posição de "disparo".

=== Desafios Técnicos
O desafio técnico consistiu em filtrar quais os objetos que geram explosões visíveis, 
excluindo a @Excalibur@ que possui uma representação visual contínua em vez de uma 
detonação única.
-}
module Tempo where

import Worms
import Labs2025
import Tarefa3

-- | Sinónimo de tipo para maior clareza na gestão de tempo do Gloss.
type Segundos = Float

-- | Função de atualização chamada pelo Gloss a cada tick do motor.
--
-- 1.  Executa a física de avanço de estado através de 'avancaEstado'.
-- 2.  Gere o tempo de vida visual das explosões no campo 'wExplosoes'.
-- 3.  Atualiza o temporizador de animação das minhocas (@wTimerAcao@).
reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms =
    let
        estadoAtual = wEstado worms
        listaObjetos = objetosEstado estadoAtual
        
        -- Deteta novas explosões ocorridas neste tick
        resultados = [avancaObjeto estadoAtual i obj 
                     | (i, obj) <- zip [0..] listaObjetos]

        novasExplosoes = concat [map fst danos 
                                | (obj, Right danos) <- zip listaObjetos resultados,
                                  not (eExcalibur obj)]
        
        -- Atualiza timers das explosões visuais (decay)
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

-- | Verifica se um objeto é um projétil de Excalibur para tratamento visual diferenciado.
eExcalibur :: Objeto -> Bool
eExcalibur (Disparo _ _ Excalibur _ _) = True
eExcalibur _ = False