module Eventos where

import Graphics.Gloss.Interface.Pure.Game
import Worms
import Labs2025
import Tarefa2
import Tarefa0_geral
import Tarefa0_2025
import Graphics.Gloss.Interface.IO.Game (SpecialKey(KeyRight))

reageEventos :: Event -> Worms -> Worms
reageEventos ev worms = case wCena worms of
    MenuPrincipal -> reageMenu ev worms
    Controles -> reageMenusAux ev worms 
    Creditos -> reageMenusAux ev worms
    SelecaoMapa -> reageSelecao ev worms
    EmJogo -> reageEventosJogo ev worms

reageMenu :: Event -> Worms -> Worms
reageMenu (EventKey (SpecialKey KeyEnter) Down _ _) worms = worms {wCena = SelecaoMapa}
reageMenu (EventKey (Char 'c') Down _ _) worms = worms {wCena = Controles}
reageMenu (EventKey (Char 'r') Down _ _) worms = worms {wCena = Creditos}
reageMenu _ worms = worms

reageMenusAux :: Event -> Worms -> Worms
reageMenusAux (EventKey (Char 'm') Down _ _) worms = worms {wCena = MenuPrincipal}
reageMenusAux _ worms = worms

reageSelecao :: Event -> Worms -> Worms
reageSelecao (EventKey (SpecialKey KeyLeft) Down _ _) worms =
    let novoIdx = (wIndiceMapa worms - 1) `mod` length (wListaMapas worms)
    in worms { wIndiceMapa = novoIdx }
reageSelecao (EventKey (SpecialKey KeyRight) Down _ _) worms =
    let novoIdx = (wIndiceMapa worms + 1) `mod` length (wListaMapas worms)
    in worms { wIndiceMapa = novoIdx }
reageSelecao (EventKey (SpecialKey KeyEnter) Down _ _) worms =
    let mapaEscolhido = wListaMapas worms !! wIndiceMapa worms
        novasDir = replicate (length (minhocasEstado mapaEscolhido)) Este
    in worms {
        wCena = EmJogo,
        wEstado = mapaEscolhido,
        wDirecoes = novasDir,
        wMinhocaAtiva = 0
    }
reageSelecao (EventKey (Char 'm') Down _ _) worms = worms {wCena = MenuPrincipal}
reageSelecao _ worms = worms

reageEventosJogo :: Event -> Worms -> Worms
reageEventosJogo (EventKey (Char '1') Down _ _) worms = mudaMinhocaAtiva worms
reageEventosJogo (EventKey (Char '2') Down _ _) worms = mudaArma (Just Bazuca) worms
reageEventosJogo (EventKey (Char '3') Down _ _) worms = mudaArma (Just Escavadora) worms
reageEventosJogo (EventKey (Char '4') Down _ _) worms = mudaArma (Just Jetpack) worms
reageEventosJogo (EventKey (Char '5') Down _ _) worms = mudaArma (Just Dinamite) worms
reageEventosJogo (EventKey (Char '6') Down _ _) worms = mudaArma (Just Mina) worms
reageEventosJogo (EventKey (Char '7') Down _ _) worms = mudaArma (Just Excalibur) worms
reageEventosJogo (EventKey (Char '0') Down _ _) worms = mudaArma Nothing worms
reageEventosJogo (EventKey (Char 'w') Down _ _) worms = decideAcao Norte worms
reageEventosJogo (EventKey (Char 's') Down _ _) worms = decideAcao Sul worms
reageEventosJogo (EventKey (Char 'a') Down _ _) worms = decideAcao Oeste worms
reageEventosJogo (EventKey (Char 'd') Down _ _) worms = decideAcao Este worms
reageEventosJogo (EventKey (Char 'q') Down _ _) worms = decideAcao Noroeste worms
reageEventosJogo (EventKey (Char 'e') Down _ _) worms = decideAcao Nordeste worms
reageEventosJogo (EventKey (Char 'z') Down _ _) worms = decideAcao Sudoeste worms
reageEventosJogo (EventKey (Char 'c') Down _ _) worms = decideAcao Sudeste worms
reageEventosJogo (EventKey (Char 'm') Down _ _) worms = worms {wCena = MenuPrincipal}
reageEventosJogo _ worms = worms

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
    in case jogada of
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

mudaMinhocaAtiva :: Worms -> Worms
mudaMinhocaAtiva worms =
    let minhocas = minhocasEstado (wEstado worms)
        n = length minhocas
    in if n == 0 then worms
       else let n' = (wMinhocaAtiva worms + 1) `mod` n
            in worms {wMinhocaAtiva = n', wArmaASerUtilizada = Nothing}

mudaArma :: Maybe TipoArma -> Worms -> Worms
mudaArma arma worms = worms {wArmaASerUtilizada = arma}
