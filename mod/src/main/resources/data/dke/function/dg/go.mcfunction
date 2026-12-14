# DPB mod 1.0.69: ATAQUE DODGE | Prime (fase 3) | id -
# DPB mod 1.0.69: ATAQUE que hace: esquiva rapida con onda sonica (DragonBrain.dodgeFx) / ejecutor: dragon / forzar: /dpb attack dodge
# ejecutor: dragon. Inicia un dodge (tambien sirve para forzarlo)
scoreboard players set $dgc dke.dg 0
scoreboard players set $dgt dke.dg 10
playsound dke:dodge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 1
# DPB mod 1.0.22: onda de viento del dodge (la que antes llevaban las embestidas) / ejecutor: dragon / forzar: /function dke:force/dodge
dpbhook dodge
# v204: siguiente intervalo al azar: 6 s, 12 s o 10 s
execute store result score $dgr dke.dg run random value 1..3
execute if score $dgr dke.dg matches 1 run scoreboard players set $dgi dke.dg 120
execute if score $dgr dke.dg matches 2 run scoreboard players set $dgi dke.dg 240
execute if score $dgr dke.dg matches 3 run scoreboard players set $dgi dke.dg 200
