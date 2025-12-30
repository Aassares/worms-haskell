module Eventos where

import Graphics.Gloss.Interface.Pure.Game
import Worms
import Labs2025
import Tarefa2
import Tarefa0_geral
import Tarefa0_2025

reageEventos :: Event -> Worms -> Worms

reageEventos (EventKey (Char '1') Down _ _) worms = mudaMinhocaAtiva worms
reageEventos (EventKey (Char '2') Down _ _) worms = mudaArma (Just Bazuca) worms
reageEventos (EventKey (Char '3') Down _ _) worms = mudaArma (Just Escavadora) worms
reageEventos (EventKey (Char '4') Down _ _) worms = mudaArma (Just Jetpack) worms
reageEventos (EventKey (Char '5') Down _ _) worms = mudaArma (Just Dinamite) worms
reageEventos (EventKey (Char '6') Down _ _) worms = mudaArma (Just Mina) worms
reageEventos (EventKey (Char '7') Down _ _) worms = mudaArma (Just Excalibur) worms
reageEventos (EventKey (Char '0') Down _ _) worms = mudaArma Nothing worms

reageEventos (EventKey (Char 'w') Down _ _) worms = decideAcao Norte worms
reageEventos (EventKey (Char 's') Down _ _) worms = decideAcao Sul worms
reageEventos (EventKey (Char 'a') Down _ _) worms = decideAcao Oeste worms
reageEventos (EventKey (Char 'd') Down _ _) worms = decideAcao Este worms
reageEventos (EventKey (Char 'q') Down _ _) worms = decideAcao Noroeste worms
reageEventos (EventKey (Char 'e') Down _ _) worms = decideAcao Nordeste worms
reageEventos (EventKey (Char 'z') Down _ _) worms = decideAcao Sudoeste worms
reageEventos (EventKey (Char 'c') Down _ _) worms = decideAcao Sudeste worms

reageEventos _ worms = worms

decideAcao :: Direcao -> Worms -> Worms
decideAcao dir worms =
    case wArmaASerUtilizada worms of
        Nothing -> executaAcao (Move dir) worms
        Just arma -> executaAcao (Dispara arma dir) worms

executaAcao :: Jogada -> Worms -> Worms
executaAcao jogada worms =
    let n = wMinhocaAtiva worms
        estadoAtual = wEstado worms
        minhocaAtiva = minhocasEstado estadoAtual !! n
    in
        case jogada of
            Dispara arma _ | not (disparoValido n arma minhocaAtiva estadoAtual) -> worms
            _ ->
                let novoEstado = efetuaJogada n jogada estadoAtual

                    (novoTimer, direcaoAcao) = case jogada of
                        Dispara _ d -> (2, Just d)
                        _ -> (wTimerAcao worms, Nothing)

                    wormsComDirecao = case jogada of

                        Move d | d `notElem` [Norte, Sul] -> mudaDirecaoVisual d worms
                        Dispara _ d | d `notElem` [Norte, Sul] -> mudaDirecaoVisual d worms
                        _ -> worms

                in wormsComDirecao {
                    wEstado = novoEstado,
                    wTimerAcao = novoTimer,
                    wDirecaoAcao = direcaoAcao
                }

mudaDirecaoVisual :: Direcao -> Worms -> Worms
mudaDirecaoVisual d worms =
    let novasDir = atualizaIndiceLista (wMinhocaAtiva worms) d (wDirecoes worms)
    in worms {wDirecoes = novasDir}

mudaMinhocaAtiva worms =
    let minhocas = minhocasEstado (wEstado worms)
        n = length minhocas
    in if n == 0 then worms 
       else let n' = (wMinhocaAtiva worms + 1) `mod` n
            in worms {wMinhocaAtiva = n', wArmaASerUtilizada = Nothing}

mudaArma :: Maybe TipoArma -> Worms -> Worms
mudaArma arma worms = worms {wArmaASerUtilizada = arma}
