# DPB mod 1.0.69: ATAQUE REAPER | Prime (fase 3) | id 11
# DPB mod 1.0.69: ATAQUE que hace: marca a un jugador, dispara un laser sin dano; si le da, 5 tajos de ENDER BLADE que ya no se esquivan / ejecutor: dragon / forzar: /dpb attack reaper
# REAPER (v189): el dragon marca a un jugador con particulas de redstone; 1 s despues dispara un laser SIN dano; si el laser le da (no lo esquivo), 5 tajos seguidos de ENDER BLADE (solo la espada) que ya no se pueden esquivar. Ejecutor: dragon.
execute if score $rp dke.sq matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @a remove dke.rpr.t
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.rpr.t
tag @s add trueEnding_inattack
tag @s add dke.rpr.mark
scoreboard players set $rp dke.sq 1
scoreboard players set $rs dke.sq 0
scoreboard players set $rh dke.sq 0
playsound minecraft:entity.enderman.stare hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.6
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.8
# Ultimate v115: colores y primer latido. Ejecutor: dragon. Forzar: /function dke:force/reaper
function dke:rpr/colors
