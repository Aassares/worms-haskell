module Eventos where

import Graphics.Gloss.Interface.Pure.Game
import Worms
import Labs2025
import Tarefa2 (efetuaJogada)
import Tarefa0_geral (atualizaIndiceLista)
import Tarefa0_2025 (encontraQuantidadeArmaMinhoca)

reageEventos :: Event -> Worms -> Worms

reageEventos (EventKey (Char '1') Down _ _) worms = mudaMinhocaAtiva worms

reageEventos (EventKey (Char '2') Down _ _) worms = mudaArma (Just Escavadora) worms
reageEventos (EventKey (Char '3') Down _ _) worms = mudaArma (Just Bazuca) worms
reageEventos (EventKey (Char '4') Down _ _) worms = mudaArma (Just Jetpack) worms
reageEventos (EventKey (Char '5') Down _ _) worms = mudaArma (Just Dinamite) worms
reageEventos (EventKey (Char '6') Down _ _) worms = mudaArma (Just Mina) worms

reageEventos (EventKey (Char 'w') Down _ _) worms = executaAcao (Move Norte) worms
reageEventos (EventKey (Char 's') Down _ _) worms = executaAcao (Move Sul) worms
reageEventos (EventKey (Char 'a') Down _ _) worms = executaAcao (Move Oeste) worms
reageEventos (EventKey (Char 'd') Down _ _) worms = executaAcao (Move Este) worms
reageEventos (EventKey (Char 'q') Down _ _) worms = executaAcao (Move Noroeste) worms
reageEventos (EventKey (Char 'e') Down _ _) worms = executaAcao (Move Nordeste) worms
reageEventos (EventKey (Char 'z') Down _ _) worms = executaAcao (Move Sudoeste) worms
reageEventos (EventKey (Char 'c') Down _ _) worms = executaAcao (Move Sudeste) worms

reageEventos (EventKey (SpecialKey KeySpace) Down _ _) worms =
    case wArmaASerUtilizada worms of
        Nothing -> worms
        Just arma -> executaAcao (Dispara arma (obterDirecaoAtiva worms)) worms

reageEventos _ worms = worms

executaAcao :: Jogada -> Worms -> Worms
executaAcao jogada worms =
    let n = wMinhocaAtiva worms
        estadoAtual = wEstado worms
        minhocaAtiva = minhocasEstado estadoAtual !! n

        podeAgir = wTicksMovimento worms <= 0

    in if not podeAgir then worms
       else
        let novoEstado = efetuaJogada n jogada estadoAtual

            novoCooldown = case jogada of
                Move _      -> 0.2 
                Dispara _ _ -> 0.5

            novoTicksAtaque = case jogada of
                Dispara arma _ -> if encontraQuantidadeArmaMinhoca arma minhocaAtiva > 0 then 1.0 else 0
                _ -> wTicksAtaque worms

            wormsComDirecao = case jogada of
                Move d | d `notElem` [Norte, Sul] -> mudaDirecaoVisual d worms
                _      -> worms

        in wormsComDirecao {
            wEstado = novoEstado,
            wTicksAtaque = novoTicksAtaque,
            wTicksMovimento = novoCooldown
        }
obterDirecaoAtiva :: Worms -> Direcao
obterDirecaoAtiva worms = wDirecoes worms !! wMinhocaAtiva worms

mudaDirecaoVisual :: Direcao -> Worms -> Worms
mudaDirecaoVisual d worms =
    let novasDir = atualizaIndiceLista (wMinhocaAtiva worms) d (wDirecoes worms)
    in worms { wDirecoes = novasDir }

mudaMinhocaAtiva :: Worms -> Worms
mudaMinhocaAtiva worms =
    let n = length (minhocasEstado (wEstado worms))
        novoIndice = (wMinhocaAtiva worms + 1) `mod` n
    in worms { wMinhocaAtiva = novoIndice }

mudaArma :: Maybe TipoArma -> Worms -> Worms
mudaArma arma worms = worms { wArmaASerUtilizada = arma }
