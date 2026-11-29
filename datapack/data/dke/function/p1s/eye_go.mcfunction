# Ultimate v160: el ojo recibe el golpe: se quita su hitbox y empieza la animacion (etapa 3, p1s/s3, 380 ticks) / ejecutor: cualquiera / forzar: function dke:p1s/eye_go (con el ojo esperando)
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
# subida del ojo (ticks 82-311) hasta 2 bloques sobre el punto del dragon: paso en centesimas
execute store result score #ey dke.p1s run data get entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] Pos[1] 100
execute store result score #ty dke.p1s run data get entity @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] Pos[1] 100
scoreboard players add #ty dke.p1s 200
scoreboard players operation #ty dke.p1s -= #ey dke.p1s
scoreboard players set #k dke.p1s 230
scoreboard players operation #ty dke.p1s /= #k dke.p1s
execute store result storage dke:p1s ey.d double 0.01 run scoreboard players get #ty dke.p1s
# torres de los lados (este y oeste); si faltan sus marcas, se ponen a 40 bloques
execute unless entity @e[type=minecraft:marker,tag=dke.ptw1,limit=1] at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~40 ~10 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw1"]}
execute unless entity @e[type=minecraft:marker,tag=dke.ptw3,limit=1] at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~-40 ~10 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw3"]}
