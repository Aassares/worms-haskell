module Eventos where

import Graphics.Gloss.Interface.Pure.Game

import Worms
import Labs2025 

import Tarefa0_geral (atualizaIndiceLista, movePosicao)
import Tarefa0_2025 (ePosicaoEstadoLivre, encontraQuantidadeArmaMinhoca, atualizaQuantidadeArmaMinhoca, destroiPosicao)
import Desenhar (estaNoAr)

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

-- 6. Disparar arma 
reageEventos (EventKey (SpecialKey keySpace) Down _ _) worms = usarArma worms 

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

        -- Verifica se o jetpack está selecionado 
        armaSelecionada = wArmaASerUtilizada worms 
        jetpackSel = armaSelecionada == Just Jetpack 
        municoesJetPack = encontraQuantidadeArmaMinhoca Jetpack minhocaAtual
    in
        case posicaoMinhoca minhocaAtual of
            Nothing -> worms -- Se a minhoca não estiver no mapa, não faz nada
            Just (l, c) -> 
                let 
                    -- 2. Calcular a nova posição
                    novaPos = if jetpackSel && municoesJetPack > 0
                              then movePosicao direcao (l, c) 
                              else case direcao of 
                                 Oeste -> if c == 0 then (l, nColunas - 1) else (l, c - 1)
                                 Este  -> if c == nColunas - 1 then (l, 0) else (l, c + 1)
                                 Norte -> (l - 1, c) -- Tenta saltar
                                 Sul   -> (l + 1, c) -- (Geralmente a gravidade trata disto, mas deixamos estar)
                                 _     -> movePosicao direcao (l, c)
                    

                    movimentoSemJetpack = case direcao of 
                        Norte -> not (estaNoAr (l, c) mapa)
                        _ -> True 
                    
                    movimentoValido = ePosicaoEstadoLivre novaPos estado && (jetpackSel || movimentoSemJetpack)

                    
                        
                in
                    if movimentoValido then 
                        let 
                            novaMinhocaBase = minhocaAtual {posicaoMinhoca = Just novaPos}
                            novaMinhoca = if jetpackSel && municoesJetPack > 0 then atualizaQuantidadeArmaMinhoca Jetpack novaMinhocaBase (-1)
                                          else novaMinhocaBase
                            novasMinhocas = atualizaIndiceLista indice novaMinhoca minhocas
                            novoEstado = estado { minhocasEstado = novasMinhocas }
                        in 
                            worms { wEstado = novoEstado }
                    else 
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


-- | Função principal que decide o que fazer quando se carrega no Espaço
usarArma :: Worms -> Worms
usarArma worms = 
    let 
        estado = wEstado worms
        minhocaIndice = wMinhocaAtiva worms
        minhocas = minhocasEstado estado
        minhoca = minhocas !! minhocaIndice
        armaSel = wArmaASerUtilizada worms
    in 
        case armaSel of
            Nothing -> worms -- Nenhuma arma selecionada
            Just Jetpack -> worms 
            Just arma -> 
                -- 1. Verificar se tem munições
                let municoes = encontraQuantidadeArmaMinhoca arma minhoca
                in 
                if municoes > 0 then 
                    -- 2. Se tiver munições, usa a arma e gasta 1 bala
                    let 
                        -- Atualiza a minhoca com menos 1 munição
                        minhocaSemBala = atualizaQuantidadeArmaMinhoca arma minhoca (-1)
                        novasMinhocas = atualizaIndiceLista minhocaIndice minhocaSemBala minhocas
                        
                        -- Estado intermédio apenas com a munição gasta
                        estadoMunicaoGasta = estado { minhocasEstado = novasMinhocas }
                        wormsMunicaoGasta = worms { wEstado = estadoMunicaoGasta }
                    in 
                        -- 3. Aplica o efeito da arma (criar objeto ou escavar)
                        aplicaEfeitoArma arma wormsMunicaoGasta
                else 
                    worms -- Sem munições, não faz nada


aplicaEfeitoArma :: TipoArma -> Worms -> Worms 
aplicaEfeitoArma arma worms = case arma of 
    Escavadora -> usarEscavadora worms 
    Jetpack -> worms 
    _ -> worms -- fazer criarDisparo para o disparo da Bazuca, Dinamite e Mina 


usarEscavadora :: Worms -> Worms
usarEscavadora worms = 
    let 
        estado = wEstado worms
        indice = wMinhocaAtiva worms
        minhocas = minhocasEstado estado
        minhoca = minhocas !! indice
        direcao = (wDirecoes worms) !! indice
        mapa = mapaEstado estado
        
        -- Calcula a posição à frente da minhoca
        posAlvo = case posicaoMinhoca minhoca of
            Just p -> movePosicao direcao p
            Nothing -> (0,0)
            
        -- Usa a função destroiPosicao (definida na Tarefa0_2025)
        -- Nota: Tens de garantir que importaste 'destroiPosicao' no topo do ficheiro
        novoMapa = destroiPosicao posAlvo mapa
        novoEstado = estado { mapaEstado = novoMapa }
    in 
        worms { wEstado = novoEstado }








