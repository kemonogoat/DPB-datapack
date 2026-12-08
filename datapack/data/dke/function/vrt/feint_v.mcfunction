# DPB mod 1.0.6: AMAGO de VIRTUE-V (ai = 14, 27 y 41). La figura desaparece donde estaba (se queda atras, no se arrastra) y
# reaparece por delante del jugador, hacia donde se esta moviendo: posicion actual + 1.3 x lo que se movio desde el amago
# anterior (tope 14 bloques) + un desvio al azar de hasta 3.5 bloques. El de ai=41 es el definitivo: ahi se alza el brillo
# 1 s (pilar de luz con fade in) y a ai=61 sale el beacon. Ejecutor: global. Forzar: /function dke:force/furious_virtue_v
execute unless entity @a[tag=dke.vrt.t,limit=1] run return 0
execute unless entity @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] run return 0
# desaparece donde estaba: humo y destello, sonido de teletransporte
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run dpbvfx flash ~ ~ ~ ff4fd8 6 8
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run dpbvfx ring ~ ~ ~ c68cff 9 10
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run dpbvfx sparks ~ ~ ~ ff72d8 26 0.5 14
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run playsound minecraft:entity.enderman.teleport hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.2 0.6
# prediccion
execute as @a[tag=dke.vrt.t,limit=1] store result score $fx dke.vrt run data get entity @s Pos[0] 100
execute as @a[tag=dke.vrt.t,limit=1] store result score $fz dke.vrt run data get entity @s Pos[2] 100
execute as @a[tag=dke.vrt.t,limit=1] store result score $fy dke.vrt run data get entity @s Pos[1] 100
scoreboard players operation $fdx dke.vrt = $fx dke.vrt
scoreboard players operation $fdx dke.vrt -= $fx0 dke.vrt
scoreboard players operation $fdz dke.vrt = $fz dke.vrt
scoreboard players operation $fdz dke.vrt -= $fz0 dke.vrt
scoreboard players set $c13 dke.vrt 13
scoreboard players set $c10 dke.vrt 10
scoreboard players operation $fdx dke.vrt *= $c13 dke.vrt
scoreboard players operation $fdx dke.vrt /= $c10 dke.vrt
scoreboard players operation $fdz dke.vrt *= $c13 dke.vrt
scoreboard players operation $fdz dke.vrt /= $c10 dke.vrt
execute if score $fdx dke.vrt matches 1401.. run scoreboard players set $fdx dke.vrt 1400
execute if score $fdx dke.vrt matches ..-1401 run scoreboard players set $fdx dke.vrt -1400
execute if score $fdz dke.vrt matches 1401.. run scoreboard players set $fdz dke.vrt 1400
execute if score $fdz dke.vrt matches ..-1401 run scoreboard players set $fdz dke.vrt -1400
execute store result score $fr dke.vrt run random value -350..350
scoreboard players operation $fdx dke.vrt += $fr dke.vrt
execute store result score $fr dke.vrt run random value -350..350
scoreboard players operation $fdz dke.vrt += $fr dke.vrt
scoreboard players operation $fdx dke.vrt += $fx dke.vrt
scoreboard players operation $fdz dke.vrt += $fz dke.vrt
scoreboard players add $fy dke.vrt 1000
scoreboard players operation $fx0 dke.vrt = $fx dke.vrt
scoreboard players operation $fz0 dke.vrt = $fz dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Pos[0] double 0.01 run scoreboard players get $fdx dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Pos[2] double 0.01 run scoreboard players get $fdz dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Pos[1] double 0.01 run scoreboard players get $fy dke.vrt
# reaparece: runas en el suelo, destello y sonido
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run dpbvfx flash ~ ~ ~ ffb7f2 7 6
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ c68cff 5 22
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.2 1.4
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run playsound minecraft:entity.illusioner.mirror_move hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.2 0.8
# el definitivo: sonido de carga
execute if score $ai dke.vrt matches 41 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
execute if score $ai dke.vrt matches 41 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
