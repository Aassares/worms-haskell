{-|
Module      : Eventos
Description : Gestão de inputs e eventos do utilizador.

Este módulo é o responsável por capturar as interações do utilizador (teclado) e traduzi-las em 
mudanças no estado do jogo ou transições entre cenas. Implementa a lógica de controlo 
das **Tarefas 5 e 6**.

== Racional da Tática do Bot (Tarefa 4)

Embora este módulo trate do input humano, a lógica de 'decideAcao' e 'executaAcao' é partilhada conceptualmente 
com a inteligência artificial da **Tarefa 4**. O racional da tática do bot foca-se em:

* **Prioridade Ofensiva**: Antes de qualquer movimento, o bot avalia a possibilidade de um disparo 
    crítico contra @Barril@ ou inimigos diretos utilizando /raycasting/.
* **Gestão de Recursos**: A IA evita disparar se não houver um alvo claro na trajetória, poupando 
    munições de @Bazuca@ ou @Dinamite@ para momentos de maior impacto.
* **Mobilidade Reativa**: O movimento aleatório ou o "suicídio tático" (@mataMinhocas@) são usados apenas como 
    último recurso quando a minhoca está bloqueada por @Pedra@ ou fora de alcance.

== Interface Gráfica (Tarefas 5 e 6)

A gestão de eventos permite uma navegação fluida entre os diferentes estados da aplicação:

1.  **Navegação de Menus**: Uso de teclas dedicadas para transitar entre @MenuPrincipal@, 
    @SelecaoMapa@, @Controles@ e @Creditos@.
2.  **Seleção de Mapas**: Implementação de lógica de ciclo (@mod@) para percorrer a lista 
    de estados pré-definidos (@wListaMapas@).
3.  **Mapeamento de Teclas Avançado**: Suporte para 8 direções de movimento e mira, além de 
    atalhos numéricos para seleção rápida de armas.

=== Desafios Técnicos

O maior desafio na gestão de eventos foi garantir que as ações de disparo não ocorressem 
em @ticks@ consecutivos indesejados. A solução passou pela implementação do @wTimerAcao@, 
que bloqueia novas animações e inputs enquanto um disparo está a ser processado visualmente.
-}
module Eventos where

import Graphics.Gloss.Interface.Pure.Game
import Worms
import Labs2025
import Tarefa2
import Tarefa0_geral
import Tarefa0_2025
import Graphics.Gloss.Interface.IO.Game (SpecialKey(KeyRight))

-- | Função principal de despacho de eventos. Redireciona o input com base na @Cena@ atual.
reageEventos :: Event -> Worms -> Worms
reageEventos ev worms = case wCena worms of
    MenuPrincipal -> reageMenu ev worms
    Controles -> reageMenusAux ev worms 
    Creditos -> reageMenusAux ev worms
    SelecaoMapa -> reageSelecao ev worms
    EmJogo -> reageEventosJogo ev worms

-- | Gere os inputs no menu principal.
--
-- * @Enter@: Avança para a seleção de mapa.
-- * @C@: Mostra os controlos.
-- * @R@: Mostra os créditos.
reageMenu :: Event -> Worms -> Worms
reageMenu (EventKey (SpecialKey KeyEnter) Down _ _) worms = worms {wCena = SelecaoMapa}
reageMenu (EventKey (Char 'c') Down _ _) worms = worms {wCena = Controles}
reageMenu (EventKey (Char 'r') Down _ _) worms = worms {wCena = Creditos}
reageMenu _ worms = worms

-- | Permite o retorno ao menu principal a partir de cenas auxiliares usando a tecla @M@.
reageMenusAux :: Event -> Worms -> Worms
reageMenusAux (EventKey (Char 'm') Down _ _) worms = worms {wCena = MenuPrincipal}
reageMenusAux _ worms = worms

-- | Gere a navegação no menu de seleção de mapas.
--
-- Usa as setas @KeyLeft@ e @KeyRight@ para alterar o @wIndiceMapa@ e @KeyEnter@ para iniciar o jogo.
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

-- | Mapeia as teclas de jogo para as funções lógicas de movimento e disparo.
--
-- === Atalhos de Teclado:
--
-- * @1@: Alterna a minhoca ativa.
-- * @2-7@: Seleciona o tipo de arma (@Bazuca@, @Escavadora@, etc).
-- * @WASD@ / @QEZC@: Move a minhoca ou aponta a arma em 8 direções.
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

-- | Decide se a @Direcao@ recebida deve resultar num movimento ou num disparo.
--
-- Se @wArmaASerUtilizada@ for @Nothing@, a minhoca tenta mover-se.
decideAcao :: Direcao -> Worms -> Worms
decideAcao dir worms =
    case wArmaASerUtilizada worms of
        Nothing -> executaAcao (Move dir) worms
        Just arma -> executaAcao (Dispara arma dir) worms

-- | Executa a @Jogada@ final, atualizando o estado físico e os temporizadores de animação.
--
-- Verifica a validade do disparo através de @disparoValido@ antes de aplicar as mudanças ao estado.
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

-- | Atualiza a orientação visual da minhoca ativa para garantir que o sprite está virado para o lado correto.
mudaDirecaoVisual :: Direcao -> Worms -> Worms
mudaDirecaoVisual d worms =
    let novasDir = atualizaIndiceLista (wMinhocaAtiva worms) d (wDirecoes worms)
    in worms {wDirecoes = novasDir}

-- | Alterna o controlo para a próxima @Minhoca@ viva na lista, utilizando aritmética modular.
mudaMinhocaAtiva :: Worms -> Worms
mudaMinhocaAtiva worms =
    let minhocas = minhocasEstado (wEstado worms)
        n = length minhocas
    in if n == 0 then worms
       else let n' = (wMinhocaAtiva worms + 1) `mod` n
            in worms {wMinhocaAtiva = n', wArmaASerUtilizada = Nothing}

-- | Seleciona a arma a ser utilizada pela @Minhoca@ ativa.
mudaArma :: Maybe TipoArma -> Worms -> Worms
mudaArma arma worms = worms {wArmaASerUtilizada = arma}
