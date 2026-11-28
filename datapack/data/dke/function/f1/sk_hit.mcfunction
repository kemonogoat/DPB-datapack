# Ultimate v89: si la calavera wither de DKE va a chocar (jugador o bloque en este tick o el siguiente) explota por script (f1/sk_boom) con el sonido al 30 %, antes de que lo haga la vanilla (volumen fijo). Ejecutor: calavera dke.f1sk, cada tick desde compat/phase_tick. Forzar: /function dke:force/wither_burst_dragon o /function dke:force/cp/t2
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @a[gamemode=!spectator,dx=0,dy=0,dz=0,limit=1] run return run function dke:f1/sk_boom
execute positioned ^ ^ ^0.9 positioned ~-0.5 ~-0.5 ~-0.5 if entity @a[gamemode=!spectator,dx=0,dy=0,dz=0,limit=1] run return run function dke:f1/sk_boom
execute unless block ~ ~ ~ #dke:sk_pass run return run function dke:f1/sk_boom
execute unless block ^ ^ ^0.6 #dke:sk_pass run return run function dke:f1/sk_boom
execute unless block ^ ^ ^1.2 #dke:sk_pass run return run function dke:f1/sk_boom
