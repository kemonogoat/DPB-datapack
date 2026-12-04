# Ultimate v174: el agua pasa a cristal tintado azul (antes lana azul claro) / ejecutor: servidor o cursor / forzar: function dke:isl/sof
# Ultimate v163: ISLA JARDIN: empieza Set of Fools: desaparecen los animales de la isla (humo) y el agua del estanque pasa a cristal azul (v174; antes lana azul claro) / ejecutor: servidor (p1s/begin) / forzar: function dke:isl/sof
execute in minecraft:the_end as @e[type=#dke:isl_animals,x=0,y=60,z=0,distance=..160] at @s run function dke:isl/an_out
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.pd] at @s run fill ~-5 ~ ~-4 ~5 ~1 ~4 minecraft:air replace minecraft:lily_pad
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.pd] at @s run fill ~-5 ~-3 ~-4 ~5 ~1 ~4 minecraft:blue_stained_glass replace minecraft:water
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.pd] at @s run particle minecraft:block{block_state:"minecraft:blue_stained_glass"} ~ ~1 ~ 3 0.3 2 0 120 force
# Ultimate v173: el rio tambien pasa a lana azul claro (menos la cascada, que se seca) / ejecutor: servidor (p1s/begin) / forzar: function dke:isl/sof
execute if score $rvok dke.isl matches 1 unless score $rv dke.isl matches 1 run function dke:isl/rv_start {m:3}
