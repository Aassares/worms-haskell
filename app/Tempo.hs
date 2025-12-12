module Tempo where

import Worms
import Labs2025
import Tarefa0_geral (movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre)

-- | Tempo em segundos.
type Segundos = Float

-- | Função que avança o tempo no estado do jogo no Gloss.
reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms = 
    let 
        estadoAtual = wEstado worms
        minhocasAtuais = minhocasEstado estadoAtual
        
        -- Aplica a gravidade a TODAS as minhocas da lista
        novasMinhocas = map (caiMinhoca estadoAtual) minhocasAtuais
        
        -- Atualiza o estado com as novas posições
        novoEstado = estadoAtual { minhocasEstado = novasMinhocas }
    in 
        worms { wEstado = novoEstado }

-- | Função auxiliar que tenta mover uma única minhoca para baixo (Sul)
caiMinhoca :: Estado -> Minhoca -> Minhoca
caiMinhoca estado minhoca = 
    case posicaoMinhoca minhoca of 
        Nothing -> minhoca -- Se a minhoca não existe, não faz nada
        Just posAtual -> 
            let 
                posAbaixo = movePosicao Sul posAtual -- Calcula a posição abaixo
            in 
                -- Se o espaço abaixo estiver livre (Ar ou Água) e dentro do mapa
                if ePosicaoEstadoLivre posAbaixo estado 
                then minhoca { posicaoMinhoca = Just posAbaixo } -- A minhoca cai
                else minhoca -- A minhoca fica onde está (chão)