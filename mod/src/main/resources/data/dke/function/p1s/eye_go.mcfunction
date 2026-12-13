# DPB mod 1.0.42: + estallido de orbe al golpear el ojo / ejecutor: servidor (p1s/s2) / forzar: golpear el ojo en la etapa 2
# Ultimate v190: el ojo recibe el golpe: se quita su hitbox y empieza la intro de Chaos Prison (etapa 3, p1s/s3, 233 ticks) / ejecutor: cualquiera / forzar: function dke:p1s/eye_go (con el ojo esperando) o dke:force/cp_intro
execute unless score $p1s dke.compat matches 2 run return 0
scoreboard players set $p1s dke.compat 3
scoreboard players set $p1i dke.p1s 0
scoreboard players set $sang dke.p1s 0
kill @e[type=minecraft:shulker,tag=dke.p1eh]
kill @e[type=minecraft:interaction,tag=dke.p1ei]
kill @e[type=minecraft:text_display,tag=dke.p1et]
kill @e[type=minecraft:item_display,tag=dke.p1orb]
# DPB mod 1.0.34: golpe al ojo con VFX (sin particulas vanilla) / ejecutor: cualquiera / forzar: function dke:p1s/eye_go
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run dpbvfx lines blast ~ ~ ~ 0.8 0 9e1cf2 20
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run dpbvfx orb p1eyeb burst ~ ~ ~ 2CE0A8 2.4 20 1
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.5
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:entity.ender_eye.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4
# Ultimate v179: las reliquias de la raid (fragmento de eco y estrella) pasan a la animacion; si falta alguna se crea en el cielo / ejecutor: cualquiera / forzar: function dke:p1s/eye_go
function dke:p1s/rl_take
