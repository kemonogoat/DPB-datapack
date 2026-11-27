# Ultimate v95: llama a la animacion de la liberacion (p1s/free_fx). Ejecutor: global, cada tick de la pausa. Forzar: liberar al dragon (Chaos Prison a 512 HP)
# cada tick de la pausa (desde compat/phase_tick, que no se pausa)
scoreboard players add $pzt dke.compat 1
function dke:pz/proj
stopsound @a hostile
stopsound @a neutral
stopsound @a ambient
# Ultimate v95: animacion de particulas de la liberacion mientras suena la intro
execute if score $pzt dke.compat matches 1..72 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p1s/free_fx
execute if score $pzt dke.compat matches 73.. run function dke:pz/end
