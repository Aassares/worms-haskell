{-# OPTIONS_GHC -Wno-incomplete-patterns #-}
{-# OPTIONS_GHC -Wno-unused-local-binds #-}
{-|
Module      : Tarefa2
Description : Efetuar jogadas.

Módulo para a realização da Tarefa 2 de LI1\/LP1 em 2025\/26.
-}
module Tarefa2 where

import Labs2025
import Tarefa0_2025
import Labs2025 (Minhoca (posicaoMinhoca, Minhoca, vidaMinhoca), Jogada (Move), Estado (minhocasEstado), Terreno (Ar))
import Data.Bool (Bool)
import Tarefa0_2025 (ePosicaoEstadoLivre)
import Tarefa0_geral (movePosicao, Direcao, Posicao)
import Data.Maybe (Maybe(Nothing))




-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca na lista de minhocas, uma jogada, um estado e retorna um novo estado em que essa minhoca efetuou essa jogada.
efetuaJogada :: NumMinhoca -> Jogada -> Estado -> Estado
efetuaJogada n j e =
    case encontraIndiceLista n (minhocasEstado e) of 

        Nothing -> e

        Just minhoca -> 
            let 
                minhocas = minhocasEstado e
                
                atualizarMinhoca = case j of 
                    Move d -> movimentarMinhoca minhoca d e
                
                novasMinhocas = atualizaIndiceLista n minhoca minhocas 
            in 
                e {minhocasEstado = novasMinhocas}

-- Funções auxiliares

minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Ar && posinfLivre
     where
        mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        posinfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado      


minhocaNaAgua :: Minhoca -> Estado -> Bool
minhocaNaAgua minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Agua && posinfLivre
     where
        mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        posinfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado

minhocaNoChao :: Posicao -> Estado -> Bool
minhocaNoChao posicao estado =
    let 
        posinf = movePosicao Sul posicao
    in
        not (ePosicaoEstadoLivre posinf estado)



{-posicaoMovimentoValido :: Minhoca -> Estado -> Bool
posicaoMovimentoValido minhoca estado
    | ePosicaoEstadoLivre (movePosicao direcao (posicaoMinhoca minhoca)) = True 
    | otherwise = False
-}








estaViva :: Minhoca -> Bool
estaViva minhoca = case vidaMinhoca minhoca of 
    Viva _ -> True 
    Morta -> False 


morreNaAgua :: Minhoca -> Posicao -> Minhoca 
morreNaAgua (Minhoca p vida j e b m d) pos = 
    Minhoca (Just pos) Morta j e b m d  




------------------------------------------------------
--MOVIMENTAR 
------------------------------------------------------

subida :: Direcao -> Bool 
subida x = x `elem` [Norte, Nordeste, Noroeste]


atualizarEstadoMinhoca :: NumMinhoca -> Minhoca -> Estado -> Estado 
atualizarEstadoMinhoca n minhoca (Estado mapa objs minhocas) = 
    Estado mapa objs (atualizaIndiceLista n minhoca minhocas)


moverMinhoca :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado 
moverMinhoca n (Minhoca p vida j es b m d) novaPos e = atualizarEstadoMinhoca n (Minhoca (Just novaPos) vida j es b m d) e






--------------------------------------------------------
--DISPAROS
--------------------------------------------------------
disparoValido :: NumMinhoca -> Jogada -> Estado -> Estado
disparoValido n (Dispara arma dir) e =

        -- Se for válida, executamos a ação específica da arma,
        -- usando as funções que já implementou.
        case arma of
            Jetpack    -> jogadaJetpack n dir e
            Escavadora -> jogadaEscavadora n dir e
            Bazuca     -> jogadaBazuca n dir e
            Mina       -> jogadaMina n dir e
            Dinamite   -> jogadaDinamite n dir e




minhocaViva :: Minhoca -> Bool                                              
minhocaViva minhoca = case vidaMinhoca minhoca of
        Viva _ -> True
        Morta -> False




podeDispararArma :: NumMinhoca -> TipoArma -> Estado -> Bool
podeDispararArma n arma e = not (minhocaTemDisparo arma n (objetosEstado e))     -- pode disparar se não existir um disparo ja feito, o que é verificado na minhocaTemDisparo


minhocaTemPosicao :: Minhoca -> Bool 
minhocaTemPosicao minhoca = case posicaoMinhoca minhoca of 
    Nothing -> False 
    Just _ -> True 


minhocaPodeUsarArma :: TipoArma -> Minhoca -> Bool                                     --verifica se pode usar arma 
minhocaPodeUsarArma arma minhoca = estaViva minhoca &&
                                   (encontraQuantidadeArmaMinhoca arma minhoca > 0) &&
                                   minhocaTemPosicao minhoca 


menosMunicaoeMove :: TipoArma -> Posicao -> Minhoca -> Minhoca 
menosMunicaoeMove arma novaPos minhoca = menosMunicao {posicaoMinhoca = Just novaPos }
    where 
        menosMunicao = (atualizaQuantidadeArmaMinhoca arma minhoca (-1))  



--Para Jetpack
jogadaJetpack :: NumMinhoca -> Direcao -> Estado -> Estado 
jogadaJetpack n dir e = case encontraIndiceLista n (minhocasEstado e) of 
    Nothing -> e    -- a minhoca não existe 
    Just minhoca -> 
        if not (minhocaPodeUsarJetpack n minhoca e) then e    -- se a minhoca não puder usar o jetpack devolve o mesmo estado
        else                                                   -- se puder, significa que está viva, tem munição e tem posição 
            let Just posAtual = posicaoMinhoca minhoca 
            in if not (destinoDoJetpackValido posAtual dir e) then e     -- a posião do destino não está livre 
            else modificacoesJetpack n minhoca posAtual dir e 





minhocaPodeUsarJetpack :: NumMinhoca -> Minhoca -> Estado -> Bool 
minhocaPodeUsarJetpack n minhoca e = minhocaPodeUsarArma Jetpack minhoca &&
                                 podeDispararArma n Jetpack e 


destinoDoJetpackValido :: Posicao -> Direcao -> Estado -> Bool 
destinoDoJetpackValido posAtual dir e = ePosicaoEstadoLivre posicaoNova e
    where 
        posicaoNova = movePosicao dir posAtual 


--modificações de estado após uma verificação válida do disparo de jetpack (tira uma unidade de munição de jetpack e move a minhoca)
modificacoesJetpack :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado 
modificacoesJetpack n minhoca posAtual dir e = 
    let 
        posicaoNova = movePosicao dir posAtual 
        minhocaNovaPosMun = menosMunicaoeMove Jetpack posicaoNova minhoca 
    in atualizarEstadoMinhoca n minhocaNovaPosMun e





--Para Escavadora 
jogadaEscavadora :: NumMinhoca -> Direcao -> Estado -> Estado 
jogadaEscavadora n dir e = case encontraIndiceLista n (minhocasEstado e) of 
    Nothing -> e
    Just minhoca -> 
        if not (minhocaPodeUsarEscavadora n minhoca e) then e
        else 
            let Just posAtual = posicaoMinhoca minhoca 
            in if not (destinoEscavadoraValido posAtual dir e) then e
            else modificacoesEscavadora n minhoca posAtual dir e 



minhocaPodeUsarEscavadora :: NumMinhoca -> Minhoca -> Estado -> Bool 
minhocaPodeUsarEscavadora n minhoca e = minhocaPodeUsarArma Escavadora minhoca && 
                                    podeDispararArma n Escavadora e 



destinoEscavadoraValido :: Posicao -> Direcao -> Estado -> Bool 
destinoEscavadoraValido posAtual dir e = terrenoValido && espacoValido
     where 
        posicaoNova = movePosicao dir posAtual 
        mapa = mapaEstado e
        destinoTerreno = encontraPosicaoMatriz posicaoNova mapa 
        
        terrenoValido = destinoTerreno == Just Terra || destinoTerreno == Just Agua || destinoTerreno == Just Ar 

        espacoValido = ePosicaoMinhocaLivre posicaoNova (minhocasEstado e) &&        -- vê se não há minhocas nem barris 
                       ePosicaoBarrilLivre posicaoNova (objetosEstado e)



modificacoesEscavadora :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado 
modificacoesEscavadora n minhoca posAtual dir e = 
    let 
        posicaoNova = movePosicao dir posAtual 
        mapa = mapaEstado e 
        destinoTerreno = encontraPosicaoMatriz posicaoNova mapa 

        -- Novo mapa
        novoMapa = case destinoTerreno of 
            Just Terra -> destroiPosicao posicaoNova mapa 
            _ -> mapa 
        

        -- tira munição 
        estadoComMapaNovo = e {mapaEstado = novoMapa}


        --modificar a minhoca 
        minhocaAtualizada = menosMunicaoeMove Escavadora posicaoNova minhoca 
    in atualizarEstadoMinhoca n minhocaAtualizada estadoComMapaNovo





--Para Bazuca 
jogadaBazuca :: NumMinhoca -> Direcao -> Estado -> Estado
jogadaBazuca n dir e = case encontraIndiceLista n (minhocasEstado e) of
    Nothing -> e
    Just minhoca -> 
        if not (minhocaPodeUsarBazuca n minhoca e) then e
        else 
            let Just posAtual = posicaoMinhoca minhoca 
                destinoDoDisparo = movePosicao dir posAtual 
            in modificacoesBazuca n minhoca destinoDoDisparo dir e 



minhocaPodeUsarBazuca :: NumMinhoca -> Minhoca -> Estado -> Bool 
minhocaPodeUsarBazuca n minhoca e = minhocaPodeUsarArma Bazuca minhoca && 
                                podeDispararArma n Bazuca e 
                                



modificacoesBazuca :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado 
modificacoesBazuca n minhoca posAtual dir e = if not (ePosicaoMatrizValida destinoDoDisparo (mapaEstado e)) then estadoComMinhocaTiraMunicao
                                              else adicionaObjeto novoDisparo estadoComMinhocaTiraMunicao 
    where 
        menosMunicao = atualizaQuantidadeArmaMinhoca Bazuca minhoca (-1)

        destinoDoDisparo = movePosicao dir posAtual

        novoDisparo = Disparo {posicaoDisparo = destinoDoDisparo, direcaoDisparo = dir, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = n}

        estadoComMinhocaTiraMunicao = atualizarEstadoMinhoca n menosMunicao e 


                                               


--Para Mina 
jogadaMina :: NumMinhoca -> Direcao -> Estado -> Estado 
jogadaMina n dir e = case encontraIndiceLista n (minhocasEstado e) of
    Nothing -> e 
    Just minhoca -> 
        if not (minhocaPodeUsarMina n minhoca e) then e
        else 
            let Just posAtual = posicaoMinhoca minhoca 
            in modificacoesMina n minhoca posAtual dir e 



minhocaPodeUsarMina :: NumMinhoca -> Minhoca -> Estado -> Bool 
minhocaPodeUsarMina n minhoca e = minhocaPodeUsarArma Mina minhoca && 
                                  podeDispararArma n Mina e 



destinoDaMinaValido :: Posicao -> Direcao -> Estado -> Bool 
destinoDaMinaValido posAtual dir e = 
    let
        posDestino = movePosicao dir posAtual 
    in ePosicaoEstadoLivre posDestino e
    


modificacoesMina :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado 
modificacoesMina n minhoca posAtual dir e = if not (ePosicaoMatrizValida posFinal (mapaEstado e)) then estadoComMinhocaTiraMunicao    --nenhuma alteração no mapa, só retiramos munição à minhoca 
                                            else adicionaObjeto  novaMina estadoComMinhocaTiraMunicao
                                            
    where 
        posDestino = movePosicao dir posAtual

        posFinal = if destinoDaMinaValido posAtual dir e then posDestino 
                   else posAtual 
        menosMunicao = atualizaQuantidadeArmaMinhoca Mina minhoca (-1) 

        novaMina = Disparo {posicaoDisparo = posFinal, direcaoDisparo = dir, tipoDisparo = Mina, tempoDisparo = Nothing, donoDisparo = n}

        estadoComMinhocaTiraMunicao = atualizarEstadoMinhoca n menosMunicao e 





--Para Dinamite 
jogadaDinamite :: NumMinhoca -> Direcao -> Estado -> Estado 
jogadaDinamite n dir e = case encontraIndiceLista n (minhocasEstado e) of 
    Nothing -> e
    Just minhoca -> 
        if not (minhocaPodeUsarDinamite n minhoca e) then e 
        else let Just posAtual = posicaoMinhoca minhoca 
             in modificacoesDinamite n minhoca posAtual dir e 



minhocaPodeUsarDinamite :: NumMinhoca -> Minhoca -> Estado -> Bool 
minhocaPodeUsarDinamite n minhoca e = minhocaPodeUsarArma Dinamite minhoca && 
                                      podeDispararArma n Dinamite e

destinoDaDinamiteValido :: Posicao -> Direcao -> Estado -> Bool 
destinoDaDinamiteValido posAtual dir e = ePosicaoEstadoLivre posDestino e
    where 
        posDestino = movePosicao dir posAtual 
    


modificacoesDinamite :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado 
modificacoesDinamite n minhoca posAtual dir e = if not (ePosicaoMatrizValida posFinal (mapaEstado e)) then estadoComMinhocaTiraMunicao
                                                else adicionaObjeto novaDinamite estadoComMinhocaTiraMunicao

    where 
        posDestino = movePosicao dir posAtual

        posFinal = if destinoDaDinamiteValido posAtual dir e then posDestino 
                   else posAtual 

        menosMunicao = atualizaQuantidadeArmaMinhoca Dinamite minhoca (-1)

        novaDinamite = Disparo {posicaoDisparo = posFinal, direcaoDisparo = dir, tipoDisparo = Dinamite, tempoDisparo = Just 4, donoDisparo = n}

        estadoComMinhocaTiraMunicao = atualizarEstadoMinhoca n menosMunicao e 
