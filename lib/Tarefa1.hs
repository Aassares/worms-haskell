{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use notElem" #-}
{-# HLINT ignore "Eta reduce" #-}

{-|
Module      : Tarefa1
Description : Validação de estados.

Módulo para a realização da Tarefa 1 de LI1\/LP1 em 2025\/26.
-}
module Tarefa1 where
import Labs2025
import Tarefa0_2025
import Tarefa0_geral 
import GHC.Exts 

-- | Função principal da Tarefa 1. Recebe um estado e retorna se este é válido ou não.
--
-- Agrega todas as principais funções de validação:
--
-- 1. @'mapaValido'@
-- 2. @'eObjetosValidos'@
-- 3. @'eDisparosValidos'@
-- 4. @'eMinhocasValidas'@
validaEstado :: Estado -> Bool
validaEstado (Estado mapa objetos minhocas) =
    mapaValido mapa &&
    eObjetosValidos objetos (Estado mapa objetos minhocas) && 
    eDisparosValidos objetos minhocas &&
    eMinhocasValidas minhocas (Estado mapa objetos minhocas)

-- | Verifica se um @Mapa@ é válido.
--
-- Um mapa é válido se:
--
-- * Não for vazio (@[]@).
-- * For uma matriz retangular (usa @'eMatrizValida'@).
mapaValido :: Mapa -> Bool
mapaValido [] = False
mapaValido ([]:_) = False
mapaValido mapa = eMatrizValida mapa

-- | Verifica se /todos/ os objetos numa lista são válidos.
--
-- Itera a lista de @Objeto@ e aplica @'objetoValido'@ (validação de mapa)
-- e @'posObjetoValido'@ (validação de estado) a cada um.
eObjetosValidos :: [Objeto] -> Estado -> Bool
eObjetosValidos [] _ = True
eObjetosValidos (x:xs) estado = (objetoValido x (mapaEstado estado) && posObjetoValido x estado) && eObjetosValidos xs estado

-- | Verifica se um @Objeto@ tem uma posição válida no @Mapa@.
--
-- Regras:
--
-- * @Barril@: Tem de estar numa posição válida e livre (@Ar@ ou @Agua@).
-- * @Disparo@ (@Bazuca@): Pode estar numa posição opaca (@Terra@/@Grama@/@Pedra@/@Magma@/@Nuvem@) __SE__
--   a posição anterior (de onde veio, ver @'opostaDirecao'@) for livre.
-- * Outros @Disparo@s: Têm de estar numa posição válida e livre.
objetoValido :: Objeto -> Mapa -> Bool
objetoValido (Barril pos _) mapa = ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa 
objetoValido (ItemEspada pos) mapa = ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa
objetoValido (Disparo pos dir tipo _ _) mapa =
    let posAnterior = movePosicao (opostaDirecao dir) pos
    in case tipo of
        Bazuca -> ePosicaoMatrizValida pos mapa && (ePosicaoMapaLivre pos mapa || ePosicaoMapaLivre posAnterior mapa || not (ePosicaoMatrizValida posAnterior mapa))
        _ -> ePosicaoMatrizValida pos mapa && ePosicaoMapaLivre pos mapa

-- | Devolve a @Direcao@ oposta à direção dada (e.g., @Norte@ -> @Sul@).
opostaDirecao :: Direcao -> Direcao
opostaDirecao Norte = Sul
opostaDirecao Nordeste = Sudoeste
opostaDirecao Este = Oeste
opostaDirecao Sudeste = Noroeste
opostaDirecao Sul = Norte
opostaDirecao Sudoeste = Nordeste
opostaDirecao Oeste = Este
opostaDirecao Noroeste = Sudeste

-- | Remove a /primeira/ ocorrência de um elemento de uma lista.
-- Útil para verificar colisões de um objeto/minhoca com "todos os outros".
removeElemento :: Eq a => a -> [a] -> [a]
removeElemento _ [] = []
removeElemento e (x:xs)
    | e == x = xs
    | otherwise = x : removeElemento e xs

-- | Verifica se a posição de um @Objeto@ é válida em relação ao @Estado@ (outras minhocas/objetos).
--
-- Regras (além das de @'objetoValido'@):
--
-- * @Barril@: A sua posição não pode estar ocupada por outra @Minhoca@ ou outro @Barril@.
-- * @Mina@ / @Dinamite@: A sua posição não pode estar ocupada por um @Barril@.
posObjetoValido :: Objeto -> Estado -> Bool
posObjetoValido barril@(Barril pos _) estado = 
    let outrosObjetos = removeElemento barril (objetosEstado estado)
    in ePosicaoBarrilLivre pos outrosObjetos && ePosicaoMinhocaLivre pos (minhocasEstado estado)
posObjetoValido (ItemEspada pos) estado = ePosicaoBarrilLivre pos (objetosEstado estado) 
posObjetoValido (Disparo pos _ tipo _ _) estado =
    case tipo of 
        Mina -> ePosicaoBarrilLivre pos (objetosEstado estado)
        Dinamite -> ePosicaoBarrilLivre pos (objetosEstado estado)
        _ -> True

-- | Verifica se as regras específicas para disparos são válidas para toda a lista de objetos.
--
-- Garante duas coisas:
--
-- 1. Que cada @Disparo@ individual é válido (@'validaDisparoIndividual'@).
-- 2. Que não há disparos duplicados (ver @'disparosUnicos'@).
eDisparosValidos :: [Objeto] -> [Minhoca] -> Bool
eDisparosValidos objetos minhocas = disparosUnicos objetos && all (validaDisparoIndividual minhocas) objetos

-- | Valida as regras de um @Disparo@ individual (@Barril@s são sempre válidos aqui).
--
-- Verifica se:
--
-- * A arma é "disparável" (@'configDisparo'@).
-- * O tempo de explosão é coerente (@'tempDisparo'@).
-- * O dono do disparo é um @NumMinhoca@ válido (@'donoDisparoValido'@).
validaDisparoIndividual :: [Minhoca] -> Objeto -> Bool
validaDisparoIndividual _ (Barril _ _ ) = True 
validaDisparoIndividual _ (ItemEspada _) = True 
validaDisparoIndividual minhocas d@(Disparo _ _ tipo tempo dono) = 
    configDisparo d && 
    tempDisparo tipo tempo && 
    donoDisparoValido dono minhocas 

-- | Verifica se o @TipoArma@ de um @Disparo@ é válido.
--
-- @Jetpack@ e @Escavadora@ têm efeito imediato e não podem existir
-- como @Objeto@ do tipo @Disparo@ no mapa.
configDisparo :: Objeto -> Bool
configDisparo (Barril _ _) = True
configDisparo (ItemEspada _) = True 
configDisparo (Disparo _ _ tipo _ _) = not (tipo `elem` [Jetpack, Escavadora])

-- | Verifica se o @tempoDisparo@ (@Maybe Ticks@) é coerente com o @TipoArma@.
--
-- Regras:
--
-- * @Bazuca@ e @Excalibur@: Tem de ser @Nothing@.
-- * @Mina@: @Nothing@ (por armar) ou @Just t@ (0 <= t <= 2).
-- * @Dinamite@: @Just t@ (0 <= t <= 4).
tempDisparo :: TipoArma -> Maybe Ticks -> Bool
tempDisparo Bazuca Nothing = True 
tempDisparo Bazuca (Just _) = False 
tempDisparo Mina Nothing = True
tempDisparo Mina (Just t) = t >= 0 && t <= 2
tempDisparo Dinamite (Just t) = t >= 0 && t <= 4
tempDisparo Dinamite Nothing = False 
tempDisparo Excalibur Nothing = True
tempDisparo Excalibur (Just _) = False
tempDisparo _ _ = False

-- | Verifica se o @donoDisparo@ (@NumMinhoca@) é um índice válido na lista de minhocas.
donoDisparoValido :: NumMinhoca -> [Minhoca] -> Bool
donoDisparoValido n minhocas = eIndiceListaValido n minhocas

-- | Verifica se /todos/ os elementos de uma lista são únicos.
paresUnicos :: Eq a => [a] -> Bool
paresUnicos [] = True
paresUnicos (x:xs) = not (x `elem` xs) && paresUnicos xs

-- | Extrai uma lista de pares (@NumMinhoca@, @TipoArma@) de uma lista de @Objeto@.
-- Ignora @Barril@s.
donDisparo :: [Objeto] -> [(NumMinhoca, TipoArma)]
donDisparo [] = []
donDisparo (Barril _ _ :xs) = donDisparo xs
donDisparo (Disparo _ _ tipo _ dono:xs) = (dono, tipo) : donDisparo xs

-- | Verifica se não há disparos duplicados do mesmo tipo pela mesma minhoca.
--
-- Usa @'donDisparo'@ para extrair os pares (Dono, Tipo) e @'paresUnicos'@
-- para garantir que não há duplicados.
disparosUnicos :: [Objeto] -> Bool
disparosUnicos objetos = paresUnicos (donDisparo objetos)

-- | Verifica se /todas/ as minhocas na lista são válidas.
--
-- Itera a lista de @Minhoca@ e aplica @'minhocaValida'@ a cada uma.
eMinhocasValidas :: [Minhoca] -> Estado -> Bool
eMinhocasValidas [] _ = True 
eMinhocasValidas (x:xs) estado = minhocaValida x estado && eMinhocasValidas xs estado

-- | Função __principal__ de validação para uma /única/ @Minhoca@.
--
-- Agrega as verificações de:
--
-- 1. __Posição__ (ver @posicaoValidaMinhoca@ no @where@):
--    * @Nothing@ é válido.
--    * @Just p@ tem de ser uma posição de mapa válida, livre,
--      sem outras minhocas e sem barris.
--
-- 2. __Vida__ (ver @vidaValidaMinhoca@ no @where@):
--    * @Morta@ é sempre válida (e obrigatória se @posicaoMinhoca@ for @Nothing@ ou @Agua@).
--    * @Viva v@ tem de ser 0 <= v <= 100, e não pode estar em @Agua@.
--
-- 3. __Munições__ (ver @municoesValidasMinhoca@ no @where@):
--    * Todas as munições têm de ser >= 0.
minhocaValida :: Minhoca -> Estado -> Bool
minhocaValida minhoca estado = posicaoValidaMinhoca && vidaValidaMinhoca && municoesValidasMinhoca

 where
    mapa = mapaEstado estado
    pos = posicaoMinhoca minhoca
    vida = vidaMinhoca minhoca
    objetos = objetosEstado estado
    minhocas = minhocasEstado estado
    
    -- ^ Helper: Verifica se a posição da minhoca é válida.
    posicaoValidaMinhoca = case pos of 
                            Nothing -> True
                            Just p ->
                                let posicoesOutrasMinhocas = 
                                        [pos | m <- removeElemento minhoca minhocas, Just pos <- [posicaoMinhoca m]] 
                                in  ePosicaoMatrizValida p mapa && 
                                    ePosicaoMapaLivre p mapa && 
                                    not (p `elem` posicoesOutrasMinhocas) && 
                                    ePosicaoBarrilLivre p objetos 

    -- ^ Helper: Verifica se o terreno na posição p é Agua.
    terrenoAgua :: Posicao -> Mapa -> Bool
    terrenoAgua pos mapa = case encontraPosicaoMatriz pos mapa of
       Just Agua -> True 
       _  -> False

    -- ^ Helper: Verifica se o estado de vida da minhoca é coerente com a sua posição.
    vidaValidaMinhoca = case (pos, vida) of
        (Nothing, Morta) -> True
        (Nothing, Viva _) -> False
        (Just p, Morta) -> True                   
        (Just p, Viva v) -> 
            let vidaOK = v >= 0 && v <= 100
            in vidaOK && not (terrenoAgua p mapa)            

    -- ^ Helper: Verifica se a minhoca tem munições não-negativas.
    municoesValidasMinhoca = 
        jetpackMinhoca minhoca >= 0 && 
        escavadoraMinhoca minhoca >= 0 && 
        bazucaMinhoca minhoca >= 0 && 
        minaMinhoca minhoca >= 0 && 
        dinamiteMinhoca minhoca >= 0 && 
        excaliburMinhoca minhoca >= 0



