# DPB mod 1.0.69: ATAQUE ABYSSAL CHARGES | Prime (fase 3) | id 10
# DPB mod 1.0.69: ATAQUE que hace: 6 cargas de fuego morado de radios y velocidades distintas en unos 2,5 s / ejecutor: dragon / forzar: automatico
# ABYSSAL CHARGES (id 10)
# Ultimate v24: ataque regular de Prime: 6 charges de fuego morado (radios 2, 2, 4, 2, 6, 4 y velocidades distintas) en ~2,5 s. Ejecutor: dragon
kill @e[type=minecraft:marker,tag=dke.chg.q]
summon minecraft:marker ~ ~ ~ {Tags:["dke.chg.q"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.q] dke.cgt 0
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
# Ultimate v118: colores. Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
function dke:p2/chg_colors
