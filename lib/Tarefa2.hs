{-# OPTIONS_GHC -Wno-incomplete-patterns #-}
{-# OPTIONS_GHC -Wno-unused-local-binds #-}
{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use guards" #-}
{-|
Module      : Tarefa2
Description : Efetuar jogadas.

Módulo para a realização da Tarefa 2 de LI1\/LP1 em 2025\/26.
-}
module Tarefa2 where

import Labs2025
import Tarefa0_2025

-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca na lista de minhocas, uma jogada, um estado e retorna um novo estado em que essa minhoca efetuou essa jogada.
efetuaJogada :: NumMinhoca -> Jogada -> Estado -> Estado
efetuaJogada n (Move d) e =
    case encontraIndiceLista n (minhocasEstado e) of 
        Nothing -> e
        Just minhoca -> 
            let 
                atualizarMinhoca = movimentarMinhoca minhoca d e
                novasMinhocas = atualizaIndiceLista n atualizarMinhoca (minhocasEstado e)   
            in 
                e {minhocasEstado = novasMinhocas}
efetuaJogada n (Dispara arma d) e = efetuaDisparo n arma d e

minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Ar && posInfLivre
     where
        terrenoAtual = encontraPosicaoMatriz pos (mapaEstado estado)
        posInfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado      

minhocaNaAgua :: Minhoca -> Estado -> Bool
minhocaNaAgua minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Agua && posInfLivre
     where
        terrenoAtual = encontraPosicaoMatriz pos (mapaEstado estado)
        posInfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado

minhocaNoChao :: Posicao -> Estado -> Bool
minhocaNoChao posicao estado =
    let posInf = movePosicao Sul posicao
    in not (ePosicaoEstadoLivre posInf estado)

minhocaViva :: Minhoca -> Bool                                              
minhocaViva minhoca = case vidaMinhoca minhoca of
        Viva _ -> True
        Morta -> False

minhocaTemPosicao :: Minhoca -> Bool
minhocaTemPosicao minhoca = case posicaoMinhoca minhoca of 
    Nothing -> False 
    Just _ -> True 

movimentarMinhoca :: Minhoca -> Direcao -> Estado -> Minhoca
movimentarMinhoca minhoca direcao estado =
    if not (minhocaViva minhoca ) then minhoca 
    else 
        case posicaoMinhoca minhoca of 
            Nothing -> minhoca 
            Just pos -> 
                if minhocaNoAr minhoca estado then minhoca
                else
                    let 
                        novaPosicao = movePosicao direcao pos
                        noChao = minhocaNoChao pos estado
                    in 
                        if not (ePosicaoMatrizValida novaPosicao (mapaEstado estado)) then
                            minhoca {vidaMinhoca = Morta, posicaoMinhoca = Nothing}
                        else if encontraPosicaoMatriz novaPosicao (mapaEstado estado) == Just Agua then
                            minhoca {vidaMinhoca = Morta, posicaoMinhoca = Just novaPosicao}
                        else if ePosicaoEstadoLivre novaPosicao estado then    
                                if direcao `elem` [Norte, Nordeste, Noroeste] && not noChao then
                                    minhoca
                                else minhoca {posicaoMinhoca = Just novaPosicao}
                        else minhoca

efetuaDisparo :: NumMinhoca -> TipoArma -> Direcao -> Estado -> Estado
efetuaDisparo n arma dir estado = case encontraIndiceLista n (minhocasEstado estado) of 
    Nothing -> estado 
    Just minhoca -> 
        if not (disparoValido n arma minhoca estado) then estado 
        else
            let menosMunicao = atualizaQuantidadeArmaMinhoca arma minhoca (-1)
                Just posAtual = posicaoMinhoca menosMunicao
                destino = movePosicao dir posAtual 
            in 
                case arma of 
                    Jetpack -> aplicaJetpack n menosMunicao destino estado
                    Escavadora -> aplicaEscavadora n menosMunicao destino estado    
                    Bazuca -> aplicaBazuca n menosMunicao destino dir estado    
                    Mina -> aplicaMina n menosMunicao posAtual destino dir estado    
                    Dinamite -> aplicaDinamite n menosMunicao posAtual destino dir estado              

disparoValido :: NumMinhoca -> TipoArma -> Minhoca -> Estado -> Bool
disparoValido n arma minhoca estado = 
    minhocaViva minhoca && 
    minhocaTemPosicao minhoca &&
    (encontraQuantidadeArmaMinhoca arma minhoca > 0) &&
    not (minhocaTemDisparo arma n (objetosEstado estado))

atualizaMinhocaEstado :: NumMinhoca -> Minhoca -> Estado -> Estado
atualizaMinhocaEstado n minhoca estado = estado {minhocasEstado = atualizaIndiceLista n minhoca (minhocasEstado estado)}

aplicaJetpack :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
aplicaJetpack n minhoca destino estado =
    if not (ePosicaoMatrizValida destino (mapaEstado estado)) then
        let minhocaMorta = minhoca {vidaMinhoca = Morta, posicaoMinhoca = Nothing}
        in atualizaMinhocaEstado n minhocaMorta estado 
    else if ePosicaoEstadoLivre destino estado then
        let novaMinhoca = minhoca {posicaoMinhoca = Just destino}
        in atualizaMinhocaEstado n novaMinhoca estado 
    else atualizaMinhocaEstado n minhoca estado 

aplicaEscavadora :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
aplicaEscavadora n minhoca destino estado =
    let mapa = mapaEstado estado 
        terrenoDestino = encontraPosicaoMatriz destino mapa 
        movValido = (terrenoDestino /= Just Pedra) &&
                    ePosicaoMatrizValida destino mapa && 
                    ePosicaoMinhocaLivre destino (minhocasEstado estado) && 
                    ePosicaoBarrilLivre destino (objetosEstado estado)
    in 
        if not movValido then 
            atualizaMinhocaEstado n minhoca estado
        else 
            let mapaNovo = if terrenoDestino == Just Terra then
                               destroiPosicao destino mapa 
                           else mapa 
                novaMinhoca = minhoca {posicaoMinhoca = Just destino}
                estadoMapaNovo = estado {mapaEstado = mapaNovo}
            in 
                atualizaMinhocaEstado n novaMinhoca estadoMapaNovo 

aplicaBazuca :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado
aplicaBazuca n minhoca destino dir estado =
    let mapa = mapaEstado estado 
        estadoBase = atualizaMinhocaEstado n minhoca estado 
    in 
        if not (ePosicaoMatrizValida destino mapa) then estadoBase 
        else 
            let novoDisparo = Disparo destino dir Bazuca Nothing n
            in adicionaObjeto novoDisparo estadoBase

colocaArma :: NumMinhoca -> Minhoca -> Posicao -> Posicao -> Direcao -> Estado -> TipoArma -> Maybe Ticks -> Estado
colocaArma n minhoca posAtual destino dir estado arma tempo =
    let estadoBase = atualizaMinhocaEstado n minhoca estado
    in 
        if ePosicaoMatrizValida destino (mapaEstado estado) && ePosicaoEstadoLivre destino estado then  
            let novoDisparo = Disparo destino dir arma tempo n
            in adicionaObjeto novoDisparo estadoBase
        else estadoBase

aplicaMina :: NumMinhoca -> Minhoca -> Posicao -> Posicao-> Direcao -> Estado -> Estado
aplicaMina n minhoca posAtual destino dir estado =
    colocaArma n minhoca posAtual destino dir estado Mina Nothing

aplicaDinamite :: NumMinhoca -> Minhoca -> Posicao -> Posicao-> Direcao -> Estado -> Estado
aplicaDinamite n minhoca posAtual destino dir estado =
    colocaArma n minhoca posAtual destino dir estado Dinamite (Just 4)
    

                              
