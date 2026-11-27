# El shulker recibio un golpe: se activa Set of Fools (y con ella el resto de fases)
execute unless score $p1w dke.compat matches 1 run return 0
scoreboard players set $p1w dke.compat 0
execute as @e[type=minecraft:shulker,tag=dke.gsh] at @s run particle minecraft:explosion ~ ~0.5 ~ 0.3 0.3 0.3 0 3 force
execute as @e[type=minecraft:shulker,tag=dke.gsh] at @s run playsound minecraft:entity.shulker.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
kill @e[type=minecraft:shulker,tag=dke.gsh]
title @a[predicate=dke:dragon_lair] times 10 50 20
title @a[predicate=dke:dragon_lair] title {"text":"Set of Fools","color":"dark_purple","bold":true}
