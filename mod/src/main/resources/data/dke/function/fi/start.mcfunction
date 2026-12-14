# DPB mod 1.0.69: ATAQUE ENDER FISSION | Prime (fase 3) | id 15
# DPB mod 1.0.69: ATAQUE que hace: teletransporte hacia un jugador, 5 s quieto con un cubo de 30x30x30 marcado y explosion de 100 de dano dentro / ejecutor: dragon / forzar: /dpb attack ender_fission
# ENDER FISSION (v195). Ejecutor: dragon. TP hacia un jugador, queda quieto 5 s con un cubo de 30x30x30 marcado y explota (100 de dano a quien siga dentro, sin explosion real).
# v338: con $ffn=3 (3a fision de FURIOUS FISSION) el cubo es de 60x60x60 y la carga dura 10 s ($fb = tick de la explosion, $fbig = 1)
execute if score $fa dke.fi matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
scoreboard players set $100 dke.fi 100
scoreboard players set $20 dke.fi 20
scoreboard players set $fb dke.fi 100
scoreboard players set $fbig dke.fi 0
scoreboard players set $fspd dke.fi 0
# v32: 1 s menos de tiempo de escape en la explosion final (160 -> 140 ticks); $frv, $fe y el progreso del cubo se derivan de $fb
execute if score $ffn dke.fi matches 3 run scoreboard players set $fb dke.fi 140
execute if score $ffn dke.fi matches 3 run scoreboard players set $fbig dke.fi 1
scoreboard players operation $fe dke.fi = $fb dke.fi
scoreboard players add $fe dke.fi 8
execute if score $ffn dke.fi matches 3 run scoreboard players add $fe dke.fi 16
scoreboard players operation $frv dke.fi = $fb dke.fi
scoreboard players remove $frv dke.fi 40
tag @s add trueEnding_inattack
tag @s add dke.fi.mark
# v353: el dragon NO se queda quieto: sigue volando con normalidad mientras carga; el cubo queda fijo sobre el jugador (marcador dke.fi.c) y el dragon se teletransporta al centro justo al explotar
scoreboard players set $fa dke.fi 1
tag @a remove dke.fi.pt
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.fi.pt
kill @e[type=minecraft:marker,tag=dke.fi.c]
execute at @a[tag=dke.fi.pt,limit=1] run summon minecraft:marker ~ ~4 ~ {Tags:["dke.fi.c"]}
tag @a remove dke.fi.pt
kill @e[type=minecraft:marker,tag=dke.fi.o]
# Ultimate v1 (fix): el dragon vuela en circulos (radio 9) dentro del cubo mientras carga; centro de la orbita = centro del cubo
# v31: SIN orbita: el dragon ya no da vueltas alrededor del centro de la explosion (vuela con normalidad mientras carga). Antes: execute_at @e[type=minecraft:marker,tag=dke.fi.c,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.fi.o"]}
