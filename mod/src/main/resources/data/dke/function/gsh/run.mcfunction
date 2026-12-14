# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Global, cada tick mientras $act=1. $ph: 1 = dive normal de TRU.E en curso; 3 = ya impacto (ojos de las torres, fin).
scoreboard players add $t dke.gs 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.gs.d,limit=1] run return run function dke:gsh/end
# seguridad: si el dive no impacta en 20 s se cancela
execute if score $ph dke.gs matches 1 if score $t dke.gs matches 400.. run return run function dke:gsh/end
# Ultimate v113: estelas y anillo de aviso del dive (mismos efectos que DIVE COMBO, colores de GRAVITY-SHOCK). Ejecutor: global. Forzar: /function dke:force/gravity_shock
scoreboard players set $2 dke.sq 2
scoreboard players operation $dvm dke.sq = $t dke.gs
scoreboard players operation $dvm dke.sq %= $2 dke.sq
execute if score $ph dke.gs matches 1 as @e[type=minecraft:ender_dragon,tag=dke.gs.d] at @s run function dke:dvx/dragon
# impacto: TRU.E pone bosstime=1200 en el tick del golpe y lo mantiene 10 ticks (1200..1209)
execute if score $ph dke.gs matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.gs.d,scores={trueEnding_bosstime=1200..1209},limit=1] run function dke:gsh/impact
execute if score $ph dke.gs matches 3 run function dke:gsh/post
