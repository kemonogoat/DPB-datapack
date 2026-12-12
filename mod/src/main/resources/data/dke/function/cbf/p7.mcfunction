# Ultimate v220: orbita: 4 fireshots grandes (uno cada 2 s, bloqueo de 18 ticks antes), vara nueva 10 ticks despues de cada disparo; fin a los 200 ticks / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players operation $k dke.cbf %= $c40 dke.cbf
execute if score $t dke.cbf matches ..158 if score $k dke.cbf matches 21..38 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run function dke:cbf/lock
execute if score $t dke.cbf matches 40..160 if score $k dke.cbf matches 0 run function dke:cbf/bshot
execute if score $t dke.cbf matches 50..130 if score $k dke.cbf matches 10 unless entity @e[type=minecraft:item_display,tag=dke.cbf.or,limit=1] run function dke:cbf/or_new
execute if score $t dke.cbf matches 200.. run function dke:cbf/finish
