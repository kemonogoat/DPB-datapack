# cada tick de la pausa (desde compat/phase_tick, que no se pausa)
scoreboard players add $pzt dke.compat 1
function dke:pz/proj
stopsound @a hostile
stopsound @a neutral
stopsound @a ambient
# DPB mod 1.0.17: sin particulas: al romperse la jaula (45) y al rugir (60) salen ondas del mod desde el dragon / ejecutor: global / forzar: function dke:force/free_dragon
execute if score $pzt dke.compat matches 45 at @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run dpbvfx fx wave ~ ~ ~ ~ ~1 ~ b04cff 1 45
execute if score $pzt dke.compat matches 60 at @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run dpbvfx fx wave ~ ~ ~ ~ ~1 ~ ff7ad8 1 50
execute if score $pzt dke.compat matches 73.. run function dke:pz/end
