# DPB mod 1.0.2g: DERROTA en The Final Roar (nadie mato al dragon en 1 minuto; lo llama el mod tras la mega explosion, el dragon ya no esta): sin botin ni musica de victoria, se para todo, se quitan cristales y marcadores y la isla vuelve a quedar lista para las perlas (si/pl_chk) / ejecutor: servidor (mod FinalRoar) / forzar: function dke:compat/roar_lost
scoreboard players set $$dke.global dke.alive 0
function dke:force/end_reset
function dke:p1s/reset
kill @e[tag=dke.requires_dragon]
kill @e[type=minecraft:item_display,tag=dke.fr.met]
execute in minecraft:the_end as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair] at @s run function dke:ender_dragon_death/kill_crystal
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.crystal,predicate=dke:dragon_lair]
function dke:bq/end
function dke:music/stop_all
schedule function dke:isl/green 200t replace
