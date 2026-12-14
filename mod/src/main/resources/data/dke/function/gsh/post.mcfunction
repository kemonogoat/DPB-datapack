# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Global, cada tick con $ph=3 ($it = ticks desde el impacto). v102: solo ojos de ender de las torres (cada 30 ticks, it 20..180) a jugadores en el aire; fin a los 200 ticks (10 s). Sin amatistas, sin onda, sin niebla, sin caida lenta.
scoreboard players add $it dke.gs 1
scoreboard players operation $me dke.gs = $it dke.gs
scoreboard players operation $me dke.gs %= $30 dke.gs
execute if score $it dke.gs matches 20..180 if score $me dke.gs matches 0 run function dke:gsh/shoot_e
# Ultimate v113: columna bajo los jugadores, rocas flotantes (suben, flotan girando y caen con magic fire), carga del cristal, estela de los ojos. Ejecutor: global. Forzar: /function dke:force/gravity_shock
execute if score $it dke.gs matches 1..20 as @a[tag=dke.gs.up,gamemode=!spectator] at @s run function dke:gsh/col with storage dke:dvx fx
execute if score $it dke.gs matches 1 as @e[type=minecraft:item_display,tag=dke.gsr] at @s run tp @s ~ ~4 ~ ~90 ~
execute if score $it dke.gs matches 41 as @e[type=minecraft:item_display,tag=dke.gsr] run data modify entity @s teleport_duration set value 15
execute if score $it dke.gs matches 45..180 if score $me dke.gs matches 10 as @e[type=minecraft:item_display,tag=dke.gsr] at @s run tp @s ~ ~0.8 ~ ~40 ~
execute if score $it dke.gs matches 45..180 if score $me dke.gs matches 25 as @e[type=minecraft:item_display,tag=dke.gsr] at @s run tp @s ~ ~-0.8 ~ ~40 ~
execute if score $me dke.gs matches 0 as @e[type=minecraft:item_display,tag=dke.gsr] at @s run particle minecraft:end_rod ~ ~0.6 ~ 0.5 0.5 0.5 0.02 3 force @a[distance=..96]
execute if score $it dke.gs matches 185 as @e[type=minecraft:item_display,tag=dke.gsr] at @s positioned ~ ~0.4 ~ run function dke:dvx/deb_near
execute if score $it dke.gs matches 185 run kill @e[type=minecraft:item_display,tag=dke.gsr]
execute if score $it dke.gs matches 20..179 if score $me dke.gs matches 20 run tag @e[type=minecraft:end_crystal] remove dke.gs.ec
execute if score $it dke.gs matches 20..179 if score $me dke.gs matches 20 as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,sort=random,limit=1] run tag @s add dke.gs.ec
execute if score $it dke.gs matches 20..179 if score $me dke.gs matches 20 as @e[type=minecraft:end_crystal,tag=dke.gs.ec] at @s run playsound dke:fx.gs.eye hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
execute if score $it dke.gs matches 20..179 if score $me dke.gs matches 20..29 as @e[type=minecraft:end_crystal,tag=dke.gs.ec] at @s run function dke:gsh/eye_chg with storage dke:dvx fx
execute as @e[type=minecraft:item_display,tag=dke.gs.eye] at @s run function dke:gsh/eye_trail with storage dke:dvx fx
# Ultimate v114: aterrizaje: tras 10 ticks en el aire (dke.gs.air), al tocar el suelo onda visual + sonido (gsh/land). Ejecutor: global. Forzar: /function dke:force/gravity_shock
execute if score $it dke.gs matches 5.. run tag @a[tag=dke.gs.up,tag=!dke.gs.ld,nbt={OnGround:0b}] add dke.gs.air
execute as @a[tag=dke.gs.air,tag=!dke.gs.ld,gamemode=!spectator,nbt={OnGround:1b}] at @s run function dke:gsh/land
execute if score $it dke.gs matches 200.. run function dke:gsh/end
