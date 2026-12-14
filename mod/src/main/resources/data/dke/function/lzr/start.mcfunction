# DPB mod 1.0.69: ATAQUE BLAST | Prime (fase 3) | id 6
# DPB mod 1.0.69: ATAQUE que hace: el dragon carga un sello y dispara un rayo de energia que estalla en el suelo con onda / ejecutor: dragon / forzar: /dpb attack blast
# Ultimate v100: la segunda capa de blast.charge suena un poco mas grave (efecto coro). Ejecutor: dragon. Forzar: /function dke:force/blast
# Ejecutor: dragon real de fase 2, en su posicion. Tambien se puede forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/start
# v72: el ataque se repite 3 veces seguidas ($rep 1..3); cada ronda elige zona nueva. Rondas 1 y 2: creeper SIN cargar y sin fuego; ronda 3: creeper cargado + magic_fire.
execute if score $act dke.lzr matches 1 run return 0
function dke:lzr/zone
execute unless entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.lzr.mark
scoreboard players set $act dke.lzr 1
scoreboard players set $t dke.lzr 0
scoreboard players set $rep dke.lzr 1
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1.2
# v203: el sonido de carga suena UNA vez y dura hasta la explosion grande (ronda 3, t=41): 92 ticks = 4,6 s
playsound dke:blast.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 1
playsound dke:blast.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.94
