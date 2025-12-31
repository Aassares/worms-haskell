{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use isNothing" #-}
{-# HLINT ignore "Redundant if" #-}

{-|
Module      : Tarefa3
Description : Avançar tempo do jogo.

Módulo para a realização da Tarefa 3 de LI1\/LP1 em 2025\/26.
-}

module Tarefa3 where

import Data.Either

import Labs2025
import Data.Bool (Bool(False))
import GHC.Base (undefined)
import Tarefa0_2025
import Tarefa0_geral (atualizaPosicaoMatriz, encontraPosicaoMatriz)
import Tarefa0_2025 (ePosicaoBarrilLivre, ePosicaoMapaLivre)


-- | O valor numérico de dano a aplicar.
type Dano = Int
-- | Uma lista de pares (Posicao, Dano), representando os danos de uma explosão.
type Danos = [(Posicao,Dano)]

-- | Função principal da Tarefa 3. Avança o estado do jogo um "tick" de tempo.
--
-- O fluxo de execução é o seguinte:
--
-- 1. __Minhocas__: Todas as minhocas são atualizadas (gravidade) via @'avancaMinhoca'@.
-- 2. __Objetos__: Todos os objetos são atualizados via @'avancaObjeto'@.
--    Isto retorna uma lista de @Either Objeto Danos@.
-- 3. __Partição__: A lista é separada em:
--    * @objetos'@ (os @Left Objeto@, que sobrevivem ao tick)
--    * @danoss@ (os @Right Danos@, que explodiram neste tick)
-- 4. __Aplicação__: Os @danoss@ são aplicados ao estado (destruindo terreno e
--    dando dano às minhocas) através de @'aplicaDanos'@.
avancaEstado :: Estado -> Estado
avancaEstado e@(Estado mapa objetos minhocas) = foldr aplicaDanos finalE danoss
    where
    minhocas' = map (uncurry $ avancaMinhoca e) (zip [0..] minhocas)
    (objetos', danoss) = partitionEithers $ map (uncurry $ avancaObjeto e) (zip [0..] objetos)
    (objetosPosRecolha, minhocasPosRecolha) = pegaItens objetos' minhocas'
    finalE = Estado mapa objetosPosRecolha minhocasPosRecolha

-- | Gere a recolha de itens por parte das minhocas no mapa.
--
-- Percorre recursivamente a lista de objetos:
--
-- * Se encontrar um 'ItemEspada' na mesma posição que uma 'Minhoca' (via 'procuraMinhocaNaPos'), o item é removido.
-- * A minhoca correspondente é atualizada para ganhar munição através de 'ganhaExcalibur'.
-- * Caso contrário, o item permanece no mapa para o próximo tick.
pegaItens :: [Objeto] -> [Minhoca] -> ([Objeto], [Minhoca])
pegaItens [] ms = ([], ms)
pegaItens (ItemEspada p : os) ms =
    case procuraMinhocaNaPos p ms 0 of
        Just idx -> 
            let ms' = atualizaIndiceLista idx (ganhaExcalibur (ms !! idx)) ms
                (os', ms'') = pegaItens os ms'
            in (os', ms'')
        Nothing -> 
            let (os', ms') = pegaItens os ms
            in (ItemEspada p : os', ms')
pegaItens (o:os) ms = 
    let (os', ms') = pegaItens os ms
    in (o:os', ms')

-- | Localiza o índice de uma minhoca numa posição específica.
--
-- Auxilia a função 'recolheItens' a identificar qual o 'NumMinhoca' que deve receber o benefício do item.
procuraMinhocaNaPos :: Posicao -> [Minhoca] -> Int -> Maybe Int
procuraMinhocaNaPos _ [] _ = Nothing
procuraMinhocaNaPos p (m:ms) i 
    | posicaoMinhoca m == Just p = Just i
    | otherwise = procuraMinhocaNaPos p ms (i+1)

-- | Incrementa o contador de munições da arma Excalibur de uma minhoca.
ganhaExcalibur :: Minhoca -> Minhoca
ganhaExcalibur m = m { excaliburMinhoca = excaliburMinhoca m + 1 }

-- | Avança o estado de uma /única/ @Minhoca@.
--
-- * Se a minhoca não tiver posição (@Nothing@), não faz nada.
-- * Se a minhoca estiver em @Ar@ ou @Agua@, aplica @'aplicaGravidade'@.
-- * Se a minhoca estiver em @Terra@, @Pedra@, @Magma@ e @Nuvem@, fica imóvel.
-- * No final, verifica se a vida da minhoca (@Viva v@) ficou @v <= 0@,
--   e se sim, muda o estado para @Morta@.
avancaMinhoca :: Estado -> NumMinhoca -> Minhoca -> Minhoca
avancaMinhoca _ _ m@(Minhoca {posicaoMinhoca = Nothing}) = m
avancaMinhoca estado _ m@(Minhoca {posicaoMinhoca = Just pos, vidaMinhoca = _}) =
    let mapa = mapaEstado estado
        terrenoAtual = encontraPosicaoMatriz pos mapa
        minhocaDepois = case terrenoAtual of
                Just Ar -> aplicaGravidade estado m pos
                Just Agua -> aplicaGravidade estado m pos
                Just Terra -> m
                Just Pedra -> m
                Just Grama -> m 
                Just Magma -> m
                Just Nuvem -> m 
    in case vidaMinhoca minhocaDepois of
        Viva v | v <= 0 -> minhocaDepois {vidaMinhoca = Morta}
        _ -> minhocaDepois

-- | Aplica o efeito da gravidade a uma @Minhoca@, movendo-a para @Sul@.
--
-- * Se a @posInferior@ for fora do mapa (@Nothing@): minhoca morre e @posicaoMinhoca = Nothing@.
-- * Se a @posInferior@ for @Agua@: minhoca move-se e morre (@vidaMinhoca = Morta@).
-- * Se a @posInferior@ for @Ar@: minhoca move-se para lá.
-- * Se a @posInferior@ for @Terra@, @Pedra@, @Magma@ e @Nuvem@: minhoca para de cair (não se move).
-- | Aplica o efeito da gravidade e o dano do Magma.
aplicaGravidade :: Estado -> Minhoca -> Posicao -> Minhoca
aplicaGravidade estado minhoca posicao =
    let mapa = mapaEstado estado
        minhocas = minhocasEstado estado
        objetos = objetosEstado estado
        posInferior = movePosicao Sul posicao
    in
        if not (ePosicaoMatrizValida posInferior mapa) then
            minhoca {posicaoMinhoca = Nothing, vidaMinhoca = Morta}
        else if ePosicaoMapaLivre posInferior mapa && ePosicaoMinhocaLivre posInferior minhocas && ePosicaoBarrilLivre posInferior objetos then
            let Just terrenoInf = encontraPosicaoMatriz posInferior mapa
            in if terrenoInf == Agua then
                   minhoca {posicaoMinhoca = Just posInferior, vidaMinhoca = Morta}
               else
                   minhoca {posicaoMinhoca = Just posInferior}
        else 
            let Just terrenoInf = encontraPosicaoMatriz posInferior mapa
            in case (terrenoInf, vidaMinhoca minhoca) of 
                (Magma, Viva v) -> 
                    let vFinal = if v <= 5 then Morta else Viva (v - 5)
                    in minhoca {vidaMinhoca = vFinal}
                _ -> minhoca

-- | Função principal de atualização de um @Objeto@.
-- Retorna @Left Objeto@ se o objeto continuar a existir,
-- ou @Right Danos@ se o objeto explodir neste tick.
--
-- === Barril
-- * Se @explode == True@ (do tick anterior): __explode__ (@Right Danos@, diâmetro 5).
-- * Se estiver "no ar" (@Ar@ ou @Agua@ abaixo): __ativa-se__
--   (retorna @Left (Barril pos True)@).
-- * Se estiver "no chão": não muda (@Left o@).
--
-- === Disparo (Geral)
-- * Se @tempo == Just 0@: __explode__ (@Right Danos@).
--
-- === Bazuca
-- * Move-se 1 passo na sua @Direcao@.
-- * Se a @novaPos@ for fora do mapa: desaparece (@Right []@, sem explosão).
-- * Se a @novaPos@ __não__ for livre (@'ePosicaoEstadoLivre'@): __explode__ (@Right Danos@, diâmetro 5).
-- * Caso contrário: continua a mover-se (@Left ...@).
--
-- === Dinamite
-- * Se estiver "no chão" (@suportado@): fica imóvel, direção muda para @Norte@, tempo decresce (@'decTempo'@).
-- * Se estiver "no ar" (@not suportado@): aplica física de parábola,
--   cai e roda 45º (usando @'rodaPosicaoDirecao'@), tempo decresce.
--
-- === Mina
-- * Se estiver "no chão" (@suportado@):
--   * Se @tempo == Nothing@ (desarmada): verifica se há inimigos na área (@'minhocaNaArea'@).
--     Se sim, __ativa-se__ (@tempo = Just 2@).
--   * Se @tempo == Just n@ (armada): tempo decresce (@'decTempo'@).
-- * Se estiver "no ar" (@not suportado@): cai na vertical (move @Sul@, direção @Norte@).
--
-- === Excalibur
-- * Se colidir com uma 'Minhoca' ou 'Barril', gera danos imediatos (50 unidades) na posição atual.
-- * Se sair dos limites do mapa ou atingir terreno indestrutível, o projétil é removido (retorna 'Right []').
-- * Caso o caminho esteja livre, continua o seu movimento para a próxima posição.
avancaObjeto :: Estado -> NumObjeto -> Objeto -> Either Objeto Danos
avancaObjeto estado numObj o@(Barril pos explode)
    | explode = Right (calculaAreaDano pos 5)
    | otherwise =
        let mapa = mapaEstado estado
            posInferior = movePosicao Sul pos
            terrenoInferior = encontraPosicaoMatriz posInferior mapa
        in case terrenoInferior of
            Just Ar -> Left (Barril pos True)
            Just Agua -> Left (Barril pos True)
            _ -> Left o
avancaObjeto estado numObj o@(Disparo pos dir arma tempo dono)
    | tempo == Just 0 = Right (calculaDanosExplosao pos arma)

    | arma == Bazuca =
        let mapa = mapaEstado estado
            objetos = objetosEstado estado
            novaPos = movePosicao dir pos
            colisaoAtualBarril = not (ePosicaoBarrilExplodeLivre pos objetos)
            colisaoAtualMapa = not (ePosicaoMapaLivre pos mapa)
        in
           if colisaoAtualMapa
           then Right (calculaDanosExplosao pos arma)
           else if colisaoAtualBarril
           then Right (calculaDanosExplosao pos arma)
           else if not (ePosicaoMatrizValida novaPos mapa)
           then Right []
           else if not (ePosicaoLivreParaProjetil novaPos estado)
           then Right (calculaDanosExplosao novaPos arma)
           else Left (Disparo novaPos dir arma tempo dono)

    | arma == Dinamite || arma == Mina =
        let mapa = mapaEstado estado
            posInferior = movePosicao Sul pos
            terrenoInferior = encontraPosicaoMatriz posInferior mapa

            noChao = case terrenoInferior of
                Just Terra -> True
                Just Pedra -> True
                Just Grama -> True 
                Just Magma -> True
                Just Nuvem -> True  
                _ -> False
            
            cimaMinhoca = case [m | m <- minhocasEstado estado, posicaoMinhoca m == Just posInferior] of
                [] -> False 
                (_:_) -> 
                    let posAbaixoMinhoca = movePosicao Sul posInferior
                    in case encontraPosicaoMatriz posAbaixoMinhoca mapa of
                        Just Ar -> False 
                        Just Agua -> False 
                        _ -> True         

            suportado = noChao || cimaMinhoca

            in if arma == Dinamite
            then
                case dir of
                    d | d == Norte || d == Sul ->
                            if suportado
                            then Left (Disparo pos Norte arma (decTempo tempo) dono)
                            else if ePosicaoMatrizValida posInferior mapa
                                then Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                                else Right []

                    _ ->
                        let (posFinal, novaDir) =
                                case dir of
                                    Este -> let (posLateral, dirRodada) = rodaPosicaoDirecao (pos, dir)
                                            in (movePosicao Sul posLateral, dirRodada)
                                    Oeste -> let (posLateral, _) = rodaPosicaoDirecao (pos, dir)
                                                in (movePosicao Sul posLateral, Sudoeste)
                                    _ -> let (posF, dirRodada) = rodaPosicaoDirecao (pos, dir)
                                             dirF
                                               | dir == Noroeste = Oeste
                                               | dir == Sudoeste = Sul
                                               | otherwise = dirRodada
                                         in (posF, dirF)

                        in let terrenoFinal = encontraPosicaoMatriz posFinal mapa
                               chaoFinal = case terrenoFinal of
                                                Just Terra -> True
                                                Just Pedra -> True
                                                Just Grama -> True 
                                                Just Magma -> True
                                                Just Nuvem -> True  
                                                _ -> False
                               minhocaFinal = not (ePosicaoMinhocaLivre posFinal (minhocasEstado estado))
                               finalSuportado = chaoFinal || minhocaFinal
                           in if finalSuportado
                                then if suportado
                                    then Left (Disparo pos Norte arma (decTempo tempo) dono)
                                    else if ePosicaoMatrizValida posInferior mapa
                                        then Left (Disparo posInferior Norte arma (decTempo tempo) dono)
                                        else Right []
                                else if ePosicaoMatrizValida posFinal mapa
                                    then Left (Disparo posFinal novaDir arma (decTempo tempo) dono)
                                    else Right []

            else -- LÓGICA DA MINA 
                if suportado
                then
                    if tempo == Nothing
                    then let areaAtivacao = map fst (calculaAreaDano pos 5) 
                             minhocasInd = zip [0..] (minhocasEstado estado)
                         in if minhocaNaArea minhocasInd dono areaAtivacao
                            then Left (Disparo pos Norte arma (Just 2) dono)
                            else Left (Disparo pos Norte arma Nothing dono)
                    else
                        Left (Disparo pos Norte arma (decTempo tempo) dono)
                else
                    if ePosicaoMatrizValida posInferior mapa
                    then 
                        let areaAtivacao = map fst (calculaAreaDano posInferior 5)
                            minhocasInd = zip [0..] (minhocasEstado estado)
                            ativaAgora = tempo == Nothing && minhocaNaArea minhocasInd dono areaAtivacao
                            novoTempo = if ativaAgora then Just 2 else decTempo tempo
                        in Left (Disparo posInferior Norte arma novoTempo dono)
                    else Right []

        | arma == Excalibur =
            let novaPos = movePosicao dir pos
                minhocaAtingida = not (ePosicaoMinhocaLivre pos (minhocasEstado estado))
                barrilAtingido = not (ePosicaoBarrilLivre pos (objetosEstado estado))
            in if minhocaAtingida || barrilAtingido
            then Right [(pos, 50)] 
            else if not (ePosicaoMatrizValida novaPos (mapaEstado estado)) || 
                    not (ePosicaoMapaLivre novaPos (mapaEstado estado))
            then Right [] 
            else Left (o {posicaoDisparo = novaPos})

        | otherwise = Left (Disparo pos dir arma (decTempo tempo) dono)

avancaObjeto estado numObj (ItemEspada pos) =
    let mapa = mapaEstado estado
        posInf = movePosicao Sul pos 
    in case encontraPosicaoMatriz posInf mapa of
        Just Agua -> Right [] 
        _ -> 
            if ePosicaoMapaLivre posInf mapa && 
               ePosicaoMinhocaLivre posInf (minhocasEstado estado) && 
               ePosicaoBarrilLivre posInf (objetosEstado estado)
            then Left (ItemEspada posInf) 
            else Left (ItemEspada pos)    

-- | Verifica se a posição está livre de BARRIS INTACTOS.
-- Retorna True se a posição estiver livre OU se o barril lá presente já estiver a explodir.
ePosicaoBarrilExplodeLivre :: Posicao -> [Objeto] -> Bool
ePosicaoBarrilExplodeLivre _ [] = True
ePosicaoBarrilExplodeLivre pos (Barril p explode : xs)
    | pos == p && not explode = False
    | otherwise = ePosicaoBarrilExplodeLivre pos xs
ePosicaoBarrilExplodeLivre pos (_:xs) = ePosicaoBarrilExplodeLivre pos xs

-- | Verifica se a posição está livre para um projétil passar.
-- Considera livre se:
-- 1. Não é terreno sólido (Pedra/Terra/Grama/Magma/Nuvem).
-- 2. Não tem Barril.
-- 3. Não tem Minhoca OU tem uma Minhoca que vai cair (terreno abaixo é Ar/Agua).
ePosicaoLivreParaProjetil :: Posicao -> Estado -> Bool
ePosicaoLivreParaProjetil pos estado =
    let mapa = mapaEstado estado
        minhocas = minhocasEstado estado
        objetos = objetosEstado estado

        minhocaLivreOuCair = case [m | m <- minhocas, posicaoMinhoca m == Just pos] of
            [] -> True
            (m:_) ->
                let posAbaixo = movePosicao Sul pos
                in case encontraPosicaoMatriz posAbaixo mapa of
                    Just Ar -> True
                    Just Agua -> True
                    _ -> False

    in ePosicaoMapaLivre pos mapa && ePosicaoBarrilExplodeLivre pos objetos && minhocaLivreOuCair

-- | Mapeia um @TipoArma@ ao seu diâmetro de explosão e chama @'calculaAreaDano'@.
--
-- * @Dinamite@: diâmetro 7
-- * @Bazuca@: diâmetro 5
-- * @Mina@: diâmetro 3
calculaDanosExplosao :: Posicao -> TipoArma -> Danos
calculaDanosExplosao pos Bazuca = calculaAreaDano pos 5
calculaDanosExplosao pos Dinamite = calculaAreaDano pos 7
calculaDanosExplosao pos Mina = calculaAreaDano pos 3
calculaDanosExplosao _ _ = []

-- | Calcula a lista de @Danos@ (Posição, Dano) para uma explosão.
--
-- Gera uma área de @diametro@ x @diametro@ e calcula o dano para cada @Posicao@
-- usando uma fórmula de atenuação específica:
--
-- > x = max (abs dl) (abs dc) + abs dl + abs dc
-- > dano = (diametro - x) * 10
--
-- Apenas posições com @dano > 0@ são retornadas.
calculaAreaDano :: Posicao -> Int -> Danos
calculaAreaDano (l, c) diametro =
    let raio = diametro `div` 2
        deslocamentos = [(dl, dc) | dl <- [-raio..raio], dc <- [-raio..raio]]

        calculaDano :: (Int, Int) -> (Posicao, Dano)
        calculaDano (dl, dc) =
            let pos = (l + dl, c + dc)
                x = max (abs dl) (abs dc) + abs dl + abs dc
                dano = (diametro - x) * 10
            in (pos, dano)

    in filter (\(_, dano) -> dano > 0) (map calculaDano deslocamentos)

-- | Decrementa um @Maybe Ticks@.
-- @Nothing@ permanece @Nothing@.
-- @Just n@ torna-se @Just (n - 1)@, com um mínimo de @Just 0@.
decTempo :: Maybe Ticks -> Maybe Ticks
decTempo Nothing = Nothing
decTempo (Just n) | n > 0 = Just (n - 1)
decTempo (Just 0) = Just 0

-- | Verifica se alguma @Minhoca@ inimiga (que não seja o @dono@)
-- está dentro da @area@ de ativação da mina.
minhocaNaArea :: [(NumMinhoca, Minhoca)] -> NumMinhoca -> [Posicao] -> Bool
minhocaNaArea [] _ _ = False
minhocaNaArea ((i, m):ims) dono area =
    let naArea = case posicaoMinhoca m of
                    Nothing -> False
                    Just p -> p `elem` area
    in (i /= dono && naArea) || minhocaNaArea ims dono area

-- | Aplica os @Danos@ de uma /única/ explosão ao @Estado@.
--
-- 1. Destrói o terreno: Converte @Terra@, @Grama@ e @Nuvem@ em @Ar@ nas posições afetadas
--    (usando @'destroiPosicao'@).
-- 2. Aplica dano: Subtrai vida às minhocas nas posições afetadas
--    (usando @'aplicaDanoMinhocas'@).import GHC.IO.Handle.Types (Handle__(Handle__))
aplicaDanos :: Danos -> Estado -> Estado
aplicaDanos danos e@(Estado mapa objetos minhocas) =
    let posicoesAfetadas = map fst danos
        mapa' = foldr destroiPosicao mapa posicoesAfetadas
        minhocas' = map (aplicaDanoMinhocas danos) minhocas
        objetos' = map (aplicaDanoObjeto danos) objetos
        novosItens = geraDrops mapa mapa' posicoesAfetadas
    in Estado mapa' (objetos' ++ novosItens) minhocas'

-- | Aplica uma lista de @Danos@ a uma /única/ @Minhoca@.
--
-- * Ignora minhocas @Morta@ ou sem @Posicao@.
-- * Se a @Minhoca@ estiver numa @Posicao@ @p@, soma todo o @dano@ na
--   lista de @Danos@ onde a posição é @p@.
-- * Subtrai o @danoTotal@ à vida (@Viva v@).
-- * Se a @novaVida <= 0@, o estado da minhoca muda para @Morta@.
aplicaDanoMinhocas :: Danos -> Minhoca -> Minhoca
aplicaDanoMinhocas _ m@(Minhoca {vidaMinhoca = Morta}) = m
aplicaDanoMinhocas _ m@(Minhoca {posicaoMinhoca = Nothing}) = m
aplicaDanoMinhocas danos m@(Minhoca {posicaoMinhoca = Just pos, vidaMinhoca = Viva v}) =
    let danoTotal = sum [d | (p, d) <- danos, p == pos]
    in if danoTotal <= 0
        then m
        else let novaVida = v - danoTotal
             in if novaVida <= 0
                then m {vidaMinhoca = Morta}
                else m {vidaMinhoca = Viva novaVida}

-- | Aplica uma lista de @Danos@ a um @Barril@.
--
-- * Se um @Barril@ estiver na posição de um @dano@
--   (explodeBarril = True)
aplicaDanoObjeto :: Danos -> Objeto -> Objeto
aplicaDanoObjeto danos obj@(Barril pos _) =
    let posicoesAfetadas = map fst danos
    in if pos `elem` posicoesAfetadas then
        obj {explodeBarril = True}
       else obj
aplicaDanoObjeto _ obj = obj

-- | Identifica posições onde o terreno foi destruído e gera recompensas.
--
-- Compara o mapa antigo com o novo: se numa posição afetada existia uma 'Nuvem' 
-- e agora existe 'Ar', cria-se um 'ItemEspada' nessa coordenada.
geraDrops :: Mapa -> Mapa -> [Posicao] -> [Objeto]
geraDrops mapaAntigo mapaNovo posicoes = 
    [ItemEspada p | p <- posicoes, 
                    encontraPosicaoMatriz p mapaAntigo == Just Nuvem,
                    encontraPosicaoMatriz p mapaNovo == Just Ar]

