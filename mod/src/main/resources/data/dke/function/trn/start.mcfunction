# DPB mod 1.0.69: ATAQUE BLACK HOLE (TORNADO) | Prime (fase 3) | id 12
# DPB mod 1.0.69: ATAQUE que hace: dispara una carga de viento; donde cae nace un agujero negro (aviso 2 s + 15 s activo) que atrae (Java BlackHole) / ejecutor: dragon / forzar: /dpb attack blackhole
# TORNADO (v194, tornado 4). Ejecutor: dragon. v276: el dragon dispara una WIND CHARGE hacia un jugador al azar; el tornado (aviso 2 s + 15 s activo) aparece donde impacta (suelo o jugador) - ver trn/flight
execute if score $tn dke.sq matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.trn.mark
scoreboard players set $tn dke.sq 1
scoreboard players set $twc dke.sq 1
scoreboard players set $twt dke.sq 0
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.trn.tg
# marcador que sigue a la carga (ultimo punto conocido = punto de impacto)
kill @e[type=minecraft:marker,tag=dke.trn.wm]
summon minecraft:marker ~ ~ ~ {Tags:["dke.trn.wm"]}
# origen A: 10 bloques desde el dragon hacia el jugador (fuera de su cuerpo); B: 1 bloque mas hacia el jugador -> vector unitario
execute facing entity @a[tag=dke.trn.tg,limit=1] eyes positioned ^ ^ ^10 run summon minecraft:marker ~ ~ ~ {Tags:["dke.trn.wa"]}
execute at @e[type=minecraft:marker,tag=dke.trn.wa,limit=1] facing entity @a[tag=dke.trn.tg,limit=1] eyes positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["dke.trn.wb"]}
execute store result score $wax dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wa,limit=1] Pos[0] 1000
execute store result score $way dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wa,limit=1] Pos[1] 1000
execute store result score $waz dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wa,limit=1] Pos[2] 1000
execute store result score $wbx dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wb,limit=1] Pos[0] 1000
execute store result score $wby dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wb,limit=1] Pos[1] 1000
execute store result score $wbz dke.sq run data get entity @e[type=minecraft:marker,tag=dke.trn.wb,limit=1] Pos[2] 1000
scoreboard players operation $wbx dke.sq -= $wax dke.sq
scoreboard players operation $wby dke.sq -= $way dke.sq
scoreboard players operation $wbz dke.sq -= $waz dke.sq
execute at @e[type=minecraft:marker,tag=dke.trn.wa,limit=1] run summon minecraft:wind_charge ~ ~ ~ {Tags:["dke.trn.wc"]}
# velocidad 1,2 bloques/tick (0,0012 por milesima del vector unitario)
execute store result entity @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1] Motion[0] double 0.0012 run scoreboard players get $wbx dke.sq
execute store result entity @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1] Motion[1] double 0.0012 run scoreboard players get $wby dke.sq
execute store result entity @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1] Motion[2] double 0.0012 run scoreboard players get $wbz dke.sq
kill @e[type=minecraft:marker,tag=dke.trn.wa]
kill @e[type=minecraft:marker,tag=dke.trn.wb]
tag @a remove dke.trn.tg
playsound minecraft:entity.breeze.wind_burst hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
