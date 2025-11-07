 {-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use foldl" #-}

module Main where
import Labs2025
import Tarefa1
import Tarefa2
import Magic

-- | Definir aqui os testes do grupo para a Tarefa 1

testesTarefa1 :: [Estado]
testesTarefa1 = todosEstados

dataTarefa1 :: IO TaskData
dataTarefa1 = do
    let ins = testesTarefa1
    outs <- mapM (runTest . validaEstado) ins
    return $ T1 ins outs

main :: IO ()
main = runFeedback =<< dataTarefa1


-- * -----------------------------------------
-- * ESTADOS
-- * -----------------------------------------
-- * -----------------------------------------
-- * MAPAS
-- * -----------------------------------------

mapaOk = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Pedra,Pedra,Agua,Agua,Agua]
    ]

mapaVazio = []

mapaInvalido1 = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Pedra,Pedra,Agua,Agua,Agua,Agua]
    ]


mapaInvalido2 = [[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar] -- * Agora ta valido?
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Ar,Ar,Ar,Ar,Ar]
    ,[Terra,Terra,Terra,Terra,Terra,Pedra,Pedra,Agua,Agua,Agua,Agua]
    ]

-- * -----------------------------------------
-- * OBJETOS
-- * -----------------------------------------

-- DISPAROS VÁLIDOS
disparoValido1 = Disparo{posicaoDisparo=(1,4), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 2, donoDisparo=0}
disparoValido2 = Disparo{posicaoDisparo=(3,2), direcaoDisparo=Sul, tipoDisparo=Dinamite, tempoDisparo=Just 4, donoDisparo=1}
disparoValido3 = Disparo{posicaoDisparo=(5,5), direcaoDisparo=Este, tipoDisparo=Bazuca, tempoDisparo=Nothing, donoDisparo=2}
disparoValido4 = Disparo {posicaoDisparo = (4,2), direcaoDisparo = Sul, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0} -- perfura terreno opaco se posição anterior não for opaca
disparoValido5 = Disparo{posicaoDisparo=(0,0), direcaoDisparo=Sul, tipoDisparo=Mina, tempoDisparo=Just 0, donoDisparo=3}
disparoValido6 = Disparo{posicaoDisparo=(4,1), direcaoDisparo=Oeste, tipoDisparo=Dinamite, tempoDisparo=Just 2, donoDisparo=0}
disparoValido7 = Disparo {posicaoDisparo = (5,7), direcaoDisparo = Sul, tipoDisparo = Bazuca, tempoDisparo = Nothing, donoDisparo = 0}

-- DISPAROS INVÁLIDOS
disparoInvalido1 = Disparo{posicaoDisparo=(-1,3), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 1, donoDisparo=0} -- fora do mapa  
disparoInvalido2 = Disparo{posicaoDisparo=(5,6), direcaoDisparo=Este, tipoDisparo=Mina, tempoDisparo=Just 0, donoDisparo=1} -- terreno opaco (Pedra) 
disparoInvalido3 = Disparo{posicaoDisparo=(3,3), direcaoDisparo=Norte, tipoDisparo=Jetpack, tempoDisparo=Nothing, donoDisparo=1} -- arma não gera disparo 
disparoInvalido4 = Disparo{posicaoDisparo=(1,8), direcaoDisparo=Sul, tipoDisparo=Dinamite, tempoDisparo=Just 5, donoDisparo=2} -- tempo inválido (>4) 
disparoInvalido5 = Disparo{posicaoDisparo=(1,9), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 1, donoDisparo=0} -- dono já tem mina ativa (testar em conjunto com disparoValido1) 
disparoInvalido6 = Disparo{posicaoDisparo=(5,1), direcaoDisparo=Sul, tipoDisparo=Bazuca, tempoDisparo=Nothing, donoDisparo=1} -- Posição (5,1) (Terra) e anterior (4,1) (Terra). Inválido. 
disparoInvalido7 = Disparo{posicaoDisparo=(1,1), direcaoDisparo=Norte, tipoDisparo=Dinamite, tempoDisparo=Nothing, donoDisparo=2} -- tempo obrigatório para dinamite 
disparoInvalido8 = Disparo{posicaoDisparo=(2,4), direcaoDisparo=Oeste, tipoDisparo=Mina, tempoDisparo=Just 1, donoDisparo=10} -- dono inválido (fora do índice) 
disparoInvalido9 = Disparo{posicaoDisparo=(1,7), direcaoDisparo=Sul, tipoDisparo=Mina, tempoDisparo=Just 1, donoDisparo=0} -- Posição para testar colisão com barril 
disparoInvalido10 = Disparo{posicaoDisparo=(1,0), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 3, donoDisparo=0} -- Tempo inválido (>2) 
disparoInvalido11 = Disparo{posicaoDisparo=(1,2), direcaoDisparo=Norte, tipoDisparo=Bazuca, tempoDisparo=Just 0, donoDisparo=0} -- Tempo inválido (deve ser Nothing) 

-- BARRIS VÁLIDOS
barrilValido1 = Barril {posicaoBarril = (1,6), explodeBarril = False}
barrilValido2 = Barril{posicaoBarril=(0,5),explodeBarril = False }
barrilValido3 = Barril{posicaoBarril=(2,0),explodeBarril = False }
barrilValido4 = Barril {posicaoBarril = (4,8), explodeBarril = False}

-- BARRIS INVÁLIDOS
barrilInvalido1 = Barril{posicaoBarril=(1,6),explodeBarril = False } -- barris sobrepostos 
barrilInvalido2 = Barril{posicaoBarril=(3,0),explodeBarril = False } -- barril sobreposto com uma minhoca 
barrilInvalido3 = Barril{posicaoBarril=(4,3),explodeBarril = False } -- posição em terra 
barrilInvalido4 = Barril{posicaoBarril=(5,5),explodeBarril = False } -- posição em pedro 

-- CASOS ESPECIAIS
disparoValido12 = Disparo{posicaoDisparo=(1,0), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 3, donoDisparo=0} -- mesmo disparo para o mesmo dono 
disparoInvalido13 = Disparo{posicaoDisparo=(1,0), direcaoDisparo=Norte, tipoDisparo=Mina, tempoDisparo=Just 3, donoDisparo=0} 


-- * -----------------------------------------
-- * MINHOCAS
-- * -----------------------------------------


-- MINHOCAS VÁLIDAS
minhocaValida1 = Minhoca{posicaoMinhoca=Just (3,0), vidaMinhoca=Morta, jetpackMinhoca=100, escavadoraMinhoca=200, bazucaMinhoca=150, minaMinhoca=3, dinamiteMinhoca=1} -- posição válida, morta
minhocaValida2 = Minhoca{posicaoMinhoca=Just (1,1), vidaMinhoca=Viva 50, jetpackMinhoca=0, escavadoraMinhoca=0, bazucaMinhoca=0, minaMinhoca=0, dinamiteMinhoca=0} -- viva, vida OK, pos livre
minhocaValida3 = Minhoca{posicaoMinhoca=Nothing, vidaMinhoca=Morta, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- sem posição, morta 
minhocaValida4 = Minhoca{posicaoMinhoca=Just (2,2), vidaMinhoca=Viva 0, jetpackMinhoca=0, escavadoraMinhoca=0, bazucaMinhoca=0, minaMinhoca=0, dinamiteMinhoca=0} -- viva com vida 0 
minhocaValida5 = Minhoca{posicaoMinhoca=Just (0,0), vidaMinhoca=Viva 100, jetpackMinhoca=50, escavadoraMinhoca=50, bazucaMinhoca=50, minaMinhoca=5, dinamiteMinhoca=2} -- viva, vida max
minhocaValida6 = Minhoca{posicaoMinhoca=Just (5,8), vidaMinhoca=Morta, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- Morta na água (Válido) 

-- MINHOCAS INVÁLIDAS
minhocaInvalida1 = Minhoca{posicaoMinhoca=Just (3,0), vidaMinhoca=Viva 101, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- vida > 100
minhocaInvalida2 = Minhoca{posicaoMinhoca=Just (1,1), vidaMinhoca=Viva (-1), jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- vida < 0
minhocaInvalida3 = Minhoca{posicaoMinhoca=Just (1,6), vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- posição ocupada por outro barril
minhocaInvalida4 = Minhoca{posicaoMinhoca=Just (0,0), vidaMinhoca=Viva 50, jetpackMinhoca=(-5), escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- munição negativa
minhocaInvalida5 = Minhoca{posicaoMinhoca=Nothing, vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- sem posição mas viva (inválido)
minhocaInvalida6 = Minhoca{posicaoMinhoca=Just (3,0), vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- posição ocupada por outra minhoca
minhocaInvalida7 = Minhoca{posicaoMinhoca=Just (5,8), vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- posição em água mas viva (inválido)
minhocaInvalida8 = Minhoca{posicaoMinhoca=Just (4,4), vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- posição em terreno opaco (Terra) 
minhocaInvalida9 = Minhoca{posicaoMinhoca=Just (10,10), vidaMinhoca=Viva 50, jetpackMinhoca=10, escavadoraMinhoca=5, bazucaMinhoca=2, minaMinhoca=0, dinamiteMinhoca=0} -- posição fora do mapa 




-- * -----------------------------------------
-- * LISTA DE TODOS OS ESTADOS
-- * -----------------------------------------

todosEstados = [

-- TESTES MAPA 

estado1 = Estado{mapaEstado=mapaOk, objetosEstado=[, disparoValido2, barrilValido3], minhocasEstado=[minhocaValida1, minhocaValida2]} -- estado totalmente válido

estado2 = Estado{mapaEstado=mapaVazio, objetosEstado=[disparoValido1], minhocasEstado=[minhocaValida1]} -- mapa vazio (inválido)

estado2b = Estado{mapaEstado=mapaVazio, objetosEstado=[], minhocasEstado=[]}

estado3 = Estado{mapaEstado=mapaInvalido1, objetosEstado=[disparoValido1], minhocasEstado=[minhocaValida1]} -- mapa com tamanho incorreto (inválido)

estado3b = Estado{mapaEstado=mapaInvalido1, objetosEstado=[], minhocasEstado=[]} 


-- TESTES OBJETOS

estado4 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido1], minhocasEstado=[minhocaValida1]} -- disparo fora do mapa

estado6 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido2], minhocasEstado=[minhocaValida1]} -- disparo sobre terreno opaco

estado7 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilInvalido3], minhocasEstado=[minhocaValida1]} --barril em terra 

estado8 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilInvalido4], minhocasEstado=[minhocaValida1]} 





estado13 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido5], minhocasEstado=[minhocaValida1]} -- dono já tem disparo do mesmo tipo




estado14 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido6], minhocasEstado=[minhocaValida1]} -- bazuca perfura terreno inválido

estado15 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilValido4], minhocasEstado=[minhocaValida1]} -- bazuca perfura terra (condição)


-- SOBREPOSTOS

estado16 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilValido1, barrilInvalido1], minhocasEstado=[minhocaValida1]} -- barril barril 

estado17 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilInvalido2], minhocasEstado=[minhocaValida1]} -- barril minhoca 

estado18 = Estado{mapaEstado=mapaOk, objetosEstado=[barrilValido1, disparoInvalido9], minhocasEstado=[minhocaValida1]} -- barril mina 


estado19 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido3], minhocasEstado=[minhocaValida1]} -- disparo de arma instantânea (Jetpack)


-- TEMPO 

estado20 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido7], minhocasEstado=[minhocaValida1]} -- dinamite sem tempo

estado21 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido4], minhocasEstado=[minhocaValida1]} -- dinamite tempo inválido

estado22 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido10], minhocasEstado=[minhocaValida1]} -- mina tempo inválido

estado23 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido11], minhocasEstado=[minhocaValida1]} -- bazuca tempo inválido 




-- OBJETOS DONOS 

estado24 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido8], minhocasEstado=[minhocaValida1]} 

estado25 = Estado {mapaEstado = mapaOk, objetosEstado = [disparoValido1, disparoInvalido5], minhocasEstado = minhocasBase} -- Duas Minas do Dono 0



-- MINHOCAS SOBREPOSTAS 

estado26 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaValida1, minhocaInvalida6]}

estado27 = Estado {mapaEstado = mapaOk, objetosEstado = [barrilValido1], minhocasEstado = [minhocaInvalida3]}



estado90 = Estado mapaok 
        [Barril {posicaoBarril = (1,2), explodeBarril = False}
        ]
        [Minhoca {posicaoMinhoca = Just (2,2), vidaMinhoca = Viva 100, jetpackMinhoca = 1, escavadoraMinhoca = 1, bazucaMinhoca = 1, minaMinhoca = 1, dinamiteMinhoca = 1}
        ]




-- MINHOCAS VIDA E POSIÇÃO 

estado28 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaInvalida7]} -- viva em água 

estado29 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaInvalida5]} -- viva sem posição 

estado30 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaInvalida1]} -- vida a mais 

estado31 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaInvalida2]} -- vida a menos 

estado32 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaValida6]} -- morta na água 

estado33 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaValida3]} -- morta sem posição 

estado34 = Estado {mapaEstado = mapaOk, objetosEstado = [], minhocasEstado = [minhocaInvalida4]} -- munição negativa 














estado27 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido1, barrilValido2], minhocasEstado=[minhocaValida1]} -- disparo fora do mapa + barril válido

estado28 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido4, barrilInvalido2], minhocasEstado=[minhocaValida2]} -- disparo perfura terreno + barril sobre minhoca

estado29 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido3, disparoValido5], minhocasEstado=[minhocaInvalida5]} -- disparo de arma instantânea + minhoca sem posição mas viva

estado30 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido6], minhocasEstado=[minhocaInvalida6]} -- disparo válido + minhoca em posição ocupada

estado31 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido4], minhocasEstado=[minhocaValida5]} -- tempo inválido + minhoca viva máxima

estado32 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido7, barrilValido3], minhocasEstado=[minhocaValida1]} -- tempo obrigatório faltando + barril válido

estado33 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido7, barrilValido1], minhocasEstado=[minhocaValida2]} -- múltiplos disparos diferentes + barril válido

estado34 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido10], minhocasEstado=[minhocaInvalida2]} -- repetição do mesmo tipo + minhoca vida <0

estado35 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido1, barrilInvalido3], minhocasEstado=[minhocaValida3]} -- disparo válido + barril sobre terreno opaco + minhoca sem posição morta

estado36 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido5, disparoValido6], minhocasEstado=[minhocaInvalida7]} -- disparos válidos + minhoca em água mas viva

estado37 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido2, disparoInvalido9], minhocasEstado=[minhocaValida4]} -- disparo sobre terreno opaco + disparo sobre barril + minhoca viva vida 0

estado38 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoValido3, disparoValido4, barrilValido2], minhocasEstado=[minhocaValida5, minhocaValida1]} -- combinação múltipla de disparos válidos e barril, minhocas válidas

estado39 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido8], minhocasEstado=[minhocaInvalida3]} -- dono inválido + minhoca sobre barril

estado40 = Estado{mapaEstado=mapaOk, objetosEstado=[disparoInvalido6, disparoValido1], minhocasEstado=[minhocaValida2]} -- bazuca perfura terreno errado + disparo válido
 
    ]


