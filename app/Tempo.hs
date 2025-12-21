module Tempo where

import Worms
import Labs2025
import Tarefa0_geral (movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre, ePosicaoMapaLivre)

-- | Tempo em segundos.
type Segundos = Float

-- | Função que avança o tempo no estado do jogo no Gloss.
reageTempo :: Segundos -> Worms -> Worms
reageTempo _ worms = 
    let 
        estadoAtual = wEstado worms
        minhocasAtuais = minhocasEstado estadoAtual
        objetosAtuais = objetosEstado estadoAtual 
        
        -- Aplica a gravidade a TODAS as minhocas da lista
        novasMinhocas = map (caiMinhoca estadoAtual objetosAtuais) minhocasAtuais
        
        -- Atualiza o estado com as novas posições
        novoEstado = estadoAtual { minhocasEstado = novasMinhocas }
    in 
        worms { wEstado = novoEstado }

-- | Função auxiliar que tenta mover uma única minhoca para baixo (Sul)
caiMinhoca :: Estado -> [Objeto] -> Minhoca -> Minhoca
caiMinhoca estado objetos minhoca = 
    case posicaoMinhoca minhoca of 
        Nothing -> minhoca -- Se a minhoca não existe, não faz nada
        Just (l, c) -> 
            let 
                (numeroLinhas, _) = dimensaoMatriz (mapaEstado estado)
                posAbaixo = (l + 1, c)
            in 
                if l + 1 >= numeroLinhas then minhoca {vidaMinhoca = Morta, posicaoMinhoca = Nothing}
                else 
                    
                    let 
                        
                        mapaLivre = ePosicaoMapaLivre posAbaixo (mapaEstado estado)
                        semBarril = not (haBarril posAbaixo objetos) 
                    in 
                        -- Se o espaço abaixo estiver livre (Ar ou Água) e dentro do mapa
                        if mapaLivre && semBarril 
                        then minhoca {posicaoMinhoca = Just posAbaixo}
                        else minhoca 


haBarril :: Posicao -> [Objeto] -> Bool 
haBarril _ [] = False 
haBarril pos (obj:objs) = case obj of 
    Barril p _ -> if pos == p then True else haBarril pos objs 
    Disparo {} -> haBarril pos objs 