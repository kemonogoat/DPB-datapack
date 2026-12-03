# Ultimate v189: el ojo recibe el golpe: se quita su hitbox y empieza la intro de Chaos Prison (etapa 3, p1s/s3, 211 ticks) / ejecutor: cualquiera / forzar: function dke:p1s/eye_go (con el ojo esperando) o dke:force/cp_intro
execute unless score $p1s dke.compat matches 2 run return 0
scoreboard players set $p1s dke.compat 3
scoreboard players set $p1i dke.p1s 0
scoreboard players set $sang dke.p1s 0
kill @e[type=minecraft:shulker,tag=dke.p1eh]
kill @e[type=minecraft:interaction,tag=dke.p1ei]
kill @e[type=minecraft:text_display,tag=dke.p1et]
kill @e[type=minecraft:item_display,tag=dke.p1orb]
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 1.5 150 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.3 40 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.5
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:entity.ender_eye.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4
# Ultimate v179: las reliquias de la raid (fragmento de eco y estrella) pasan a la animacion; si falta alguna se crea en el cielo / ejecutor: cualquiera / forzar: function dke:p1s/eye_go
function dke:p1s/rl_take
