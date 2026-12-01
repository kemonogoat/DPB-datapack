# Ultimate v171: se golpeo el ojo del inicio: desaparece (ojo, hitbox, interaccion y texto) con destello y empieza Set of Fools / ejecutor: cualquiera / forzar: function dke:p1s/gate_open
# El shulker recibio un golpe: se activa Set of Fools (y con ella el resto de fases)
execute unless score $p1w dke.compat matches 1 run return 0
scoreboard players set $p1w dke.compat 0
execute as @e[type=minecraft:shulker,tag=dke.gsh] at @s run particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force
execute as @e[type=minecraft:shulker,tag=dke.gsh] at @s run particle minecraft:reverse_portal ~ ~1.5 ~ 0.3 0.3 0.3 1.5 150 force
execute as @e[type=minecraft:shulker,tag=dke.gsh] at @s run playsound minecraft:entity.ender_eye.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
kill @e[tag=dke.gsh]
title @a[predicate=dke:dragon_lair] times 10 50 20
title @a[predicate=dke:dragon_lair] title {"text":"Set of Fools","color":"dark_purple","bold":true}
