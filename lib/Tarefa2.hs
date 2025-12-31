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
import Tarefa0_geral (Direcao(Sudoeste, Sudeste))

-- | Função principal da Tarefa 2. Recebe o índice de uma minhoca (@NumMinhoca@),
-- uma @Jogada@ e o @Estado@ atual.
--
-- Retorna um novo @Estado@ após a aplicação dessa jogada.
-- Delega a lógica para:
--
-- * @Move@ -> @'movimentarMinhoca'@
-- * @Dispara@ -> @'efetuaDisparo'@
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

-- | Verifica se uma @Minhoca@ está "no ar".
--
-- Uma minhoca está no ar se cumulativamente:
--
-- 1. O @Terreno@ atual é @Ar@.
-- 2. A @Posicao@ imediatamente abaixo (@Sul@) está livre no estado (ver @'ePosicaoEstadoLivre'@).
minhocaNoAr :: Minhoca -> Estado -> Bool
minhocaNoAr minhoca estado = case posicaoMinhoca minhoca of
    Nothing -> False
    Just pos -> terrenoAtual == Just Ar && posInfLivre
     where
        terrenoAtual = encontraPosicaoMatriz pos (mapaEstado estado)
        posInfLivre = ePosicaoEstadoLivre (movePosicao Sul pos) estado      

-- | Verifica se uma @Minhoca@ está "no chão".
--
-- Uma minhoca está no chão se a @Posicao@ imediatamente abaixo (@Sul@)
-- __não__ estiver livre (i.e., é @Terra@, @Pedra@, @Magma@, ou outro objeto/minhoca).
minhocaNoChao :: Posicao -> Estado -> Bool
minhocaNoChao posicao estado =
    let posInf = movePosicao Sul posicao
    in not (ePosicaoEstadoLivre posInf estado)

-- | Função auxiliar que verifica se o @'VidaMinhoca'@ é @Viva _@.
minhocaViva :: Minhoca -> Bool                                              
minhocaViva minhoca = case vidaMinhoca minhoca of
        Viva _ -> True
        Morta -> False

-- | Função auxiliar que verifica se a @Minhoca@ tem uma @Posicao@ (i.e., não é @Nothing@).
minhocaTemPosicao :: Minhoca -> Bool
minhocaTemPosicao minhoca = case posicaoMinhoca minhoca of 
    Nothing -> False 
    Just _ -> True 

-- | Calcula o novo estado de uma @Minhoca@ após uma @Jogada@ do tipo @Move@.
--
-- Implementa as seguintes regras:
--
-- * Uma @Minhoca@ só se move se:
--   * Estiver viva (@'minhocaViva'@).
--   * Tiver uma @Posicao@ (@'minhocaTemPosicao'@).
--   * __Não__ estiver 'no ar' (@'minhocaNoAr'@).
--
-- * __Salto__ (para @Norte@, @Nordeste@, @Noroeste@):
--   * Só é válido se a minhoca estiver 'no chão' (@'minhocaNoChao'@).
--
-- * __Destinos:__
--   * Se o destino for /fora do mapa/ (@'ePosicaoMatrizValida'@): a minhoca morre e @posicaoMinhoca@ vira @Nothing@.
--   * Se o destino for @Agua@: a minhoca morre e fica nessa nova @Posicao@.
--   * Se o destino for livre (@'ePosicaoEstadoLivre'@): a minhoca move-se.
--   * Se o destino estiver bloqueado: a minhoca fica na mesma posição.
movimentarMinhoca :: Minhoca -> Direcao -> Estado -> Minhoca
movimentarMinhoca minhoca direcao estado =
    if not (minhocaViva minhoca) then minhoca 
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
                        else if ePosicaoMapaLivre novaPosicao (mapaEstado estado) && ePosicaoBarrilLivre novaPosicao (objetosEstado estado) && ePosicaoMinhocaLivre novaPosicao (minhocasEstado estado) then     
                                if direcao `elem` [Norte, Nordeste, Noroeste] && not noChao then
                                    minhoca
                                else minhoca {posicaoMinhoca = Just novaPosicao}
                        else minhoca

-- | Função principal para uma @Jogada@ do tipo @Dispara@.
--
-- Primeiro, valida a jogada com @'disparoValido'@.
-- Se for válida, gasta 1 munição (@'atualizaQuantidadeArmaMinhoca'@)
-- e delega a ação para a função específica da arma:
--
-- * @Jetpack@ -> @'aplicaJetpack'@
-- * @Escavadora@ -> @'aplicaEscavadora'@
-- * @Bazuca@ -> @'aplicaBazuca'@
-- * @Mina@ -> @'aplicaMina'@
-- * @Dinamite@ -> @'aplicaDinamite'@
-- * @Excalibur@ -> @'aplicaExcalibur'@
efetuaDisparo :: NumMinhoca -> TipoArma -> Direcao -> Estado -> Estado
efetuaDisparo n arma dir estado = case encontraIndiceLista n (minhocasEstado estado) of 
    Nothing -> estado 
    Just minhoca -> 
        if not (disparoValido n arma minhoca estado) then estado 
        else
            let menosMunicao = atualizaQuantidadeArmaMinhoca arma minhoca (-1)
                Just posAtual = posicaoMinhoca menosMunicao
                destino = movePosicao dir posAtual 
                estadoBase = atualizaMinhocaEstado n menosMunicao estado
            in 
                case arma of 
                    Jetpack -> aplicaJetpack n menosMunicao destino estado
                    Escavadora -> aplicaEscavadora n menosMunicao destino estado    
                    Bazuca -> aplicaBazuca n menosMunicao destino dir estado    
                    Mina -> aplicaMina n menosMunicao posAtual destino dir estado    
                    Dinamite -> aplicaDinamite n menosMunicao posAtual destino dir estado   
                    Excalibur -> aplicaExcalibur n estadoBase      

-- | Verifica se um disparo é válido, de acordo com as regras.
--
-- * A @Minhoca@ tem de estar viva (@'minhocaViva'@).
-- * A @Minhoca@ tem de ter uma @Posicao@ (@'minhocaTemPosicao'@).
-- * A @Minhoca@ tem de ter munição > 0 (@'encontraQuantidadeArmaMinhoca'@).
-- * A @Minhoca@ __não__ pode ter outro disparo dessa @TipoArma@ já ativo (@'minhocaTemDisparo'@).
disparoValido :: NumMinhoca -> TipoArma -> Minhoca -> Estado -> Bool
disparoValido n arma minhoca estado = 
    minhocaViva minhoca && 
    minhocaTemPosicao minhoca &&
    (encontraQuantidadeArmaMinhoca arma minhoca > 0) &&
    not (minhocaTemDisparo arma n (objetosEstado estado))

-- | Função auxiliar para substituir uma @Minhoca@ específica na lista de minhocas do @Estado@.
-- Usa @'atualizaIndiceLista'@.
atualizaMinhocaEstado :: NumMinhoca -> Minhoca -> Estado -> Estado
atualizaMinhocaEstado n minhoca estado = estado {minhocasEstado = atualizaIndiceLista n minhoca (minhocasEstado estado)}

-- | Aplica o efeito da habilidade especial Excalibur para uma minhoca.
--
-- Esta funcionalidade cria um ataque em área (radial) a partir da posição da minhoca:
--
-- 1. Obtém a posição atual da minhoca através do seu índice @n@.
-- 2. Define as 8 direções da rosa dos ventos para o ataque.
-- 3. Cria uma lista de novos objetos 'Disparo', cada um posicionado adjacente à minhoca numa dessas direções, usando a arma 'Excalibur'.
-- 4. Retorna o novo 'Estado' com estes projéteis adicionados à lista de objetos ativos.
aplicaExcalibur :: NumMinhoca -> Estado -> Estado 
aplicaExcalibur n estado =
    case posicaoMinhoca (minhocasEstado estado !! n) of 
        Nothing -> estado 
        Just pos -> 
            let dirs = [Norte, Sul, Sudoeste, Sudeste, Nordeste, Este, Oeste, Noroeste]
                novosCortes = [Disparo (movePosicao d pos) d Excalibur Nothing n | d <- dirs]
            in estado {objetosEstado = novosCortes ++ objetosEstado estado}
            
-- | Aplica o efeito /imediato/ do @Jetpack@.
--
-- Move a @Minhoca@ para a @Posicao@ de destino, se esta estiver livre (@'ePosicaoEstadoLivre'@).
-- Se o destino for fora do mapa, a minhoca morre (@'Morta'@, @posicaoMinhoca = Nothing@).
aplicaJetpack :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
aplicaJetpack n minhoca destino estado =
    if not (ePosicaoMatrizValida destino (mapaEstado estado)) then
        let minhocaMorta = minhoca {vidaMinhoca = Morta, posicaoMinhoca = Nothing}
        in atualizaMinhocaEstado n minhocaMorta estado 
    else if ePosicaoEstadoLivre destino estado then
        let novaMinhoca = minhoca {posicaoMinhoca = Just destino}
        in atualizaMinhocaEstado n novaMinhoca estado 
    else atualizaMinhocaEstado n minhoca estado 

-- | Aplica o efeito /imediato/ da @Escavadora@.
--
-- Move a @Minhoca@ para a posição de destino, __destruindo__ o terreno (@'destroiPosicao'@)
-- se este for @Terra@ ou @Grama@.
--
-- A @Escavadora@ pode atravessar @Agua@ e @Ar@, mas não @Pedra@, @Magma@ e @Nuvem@. 
-- Também verifica se a posição está livre de outras minhocas ou barris.
aplicaEscavadora :: NumMinhoca -> Minhoca -> Posicao -> Estado -> Estado
aplicaEscavadora n minhoca destino estado =
    let mapa = mapaEstado estado 
        terrenoDestino = encontraPosicaoMatriz destino mapa 
        movValido = terrenoDestino `notElem` [Just Pedra, Just Magma, Just Nuvem] &&
                    ePosicaoMatrizValida destino mapa && 
                    ePosicaoMinhocaLivre destino (minhocasEstado estado) && 
                    ePosicaoBarrilLivre destino (objetosEstado estado)
    in 
        if not movValido then 
            atualizaMinhocaEstado n minhoca estado
        else 
            let mapaNovo = if terrenoDestino == Just Terra || terrenoDestino == Just Grama then
                               destroiPosicao destino mapa
                           else mapa 
                novaMinhoca = if terrenoDestino == Just Agua then
                                minhoca {posicaoMinhoca = Just destino, vidaMinhoca = Morta}
                              else 
                                minhoca {posicaoMinhoca = Just destino}
                estadoMapaNovo = estado {mapaEstado = mapaNovo}
            in 
                atualizaMinhocaEstado n novaMinhoca estadoMapaNovo 

-- | Cria um novo @Objeto@ do tipo @Disparo@ (arma @Bazuca@).
--
-- O @Disparo@ é colocado na @Posicao@ de destino (adjacente à minhoca).
-- O tempo de explosão é @Nothing@ (explode ao impacto).
-- Se o destino for fora do mapa, o disparo é perdido (@'adicionaObjeto'@ não o adiciona).
aplicaBazuca :: NumMinhoca -> Minhoca -> Posicao -> Direcao -> Estado -> Estado
aplicaBazuca n minhoca destino dir estado =
    let mapa = mapaEstado estado 
        estadoBase = atualizaMinhocaEstado n minhoca estado 
    in 
        if not (ePosicaoMatrizValida destino mapa) then estadoBase 
        else 
            let novoDisparo = Disparo destino dir Bazuca Nothing n
            in adicionaObjeto novoDisparo estadoBase

-- | Função auxiliar genérica para criar um @Disparo@ (@Mina@ ou @Dinamite@).
--
-- Coloca a arma na @Posicao@ de destino __apenas__ se esta for válida e
-- estiver livre (@'ePosicaoEstadoLivre'@).
--
-- /Nota:/ Se o destino estiver ocupado, a arma __não__ é colocada e a jogada é gasta.
colocaArma :: NumMinhoca -> Minhoca -> Posicao -> Posicao -> Direcao -> Estado -> TipoArma -> Maybe Ticks -> Estado
colocaArma n minhoca posAtual destino dir estado arma tempo =
    let estadoBase = atualizaMinhocaEstado n minhoca estado
        mapa = mapaEstado estado
    in
        if not (ePosicaoMatrizValida destino mapa) then
            estadoBase
        else if ePosicaoEstadoLivre destino estado then
            let novoDisparo = Disparo destino dir arma tempo n
            in adicionaObjeto novoDisparo estadoBase
        else
            let novoDisparo = Disparo posAtual dir arma tempo n
            in adicionaObjeto novoDisparo estadoBase

-- | Chama @'colocaArma'@ para criar um @Disparo@ de @Mina@ com tempo @Nothing@ (por armar).
aplicaMina :: NumMinhoca -> Minhoca -> Posicao -> Posicao-> Direcao -> Estado -> Estado
aplicaMina n minhoca posAtual destino dir estado =
    colocaArma n minhoca posAtual destino dir estado Mina Nothing

-- | Chama @'colocaArma'@ para criar um @Disparo@ de @Dinamite@ com tempo @Just 4@ (4 ticks).
aplicaDinamite :: NumMinhoca -> Minhoca -> Posicao -> Posicao-> Direcao -> Estado -> Estado
aplicaDinamite n minhoca posAtual destino dir estado =
    colocaArma n minhoca posAtual destino dir estado Dinamite (Just 4)
    

                              
