# DPB mod 1.0.69: ATAQUE FURIOUS SHOT | Prime (fase 3), FURIOUS | id 20
# DPB mod 1.0.69: ATAQUE que hace: 3 dodges seguidos; en cada uno deja 3 shulkers que apuntan 0,8 s y disparan una vez / ejecutor: dragon / forzar: /dpb attack furious_shot
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# FURIOUS SHOT (v282). Ejecutor: dragon. 3 dodges seguidos (0,5 s cada uno, 0,5 s de cooldown entre ellos: ticks 1, 21 y 41). En cada dodge deja 3 shulkers que apuntan al jugador 0,8 s, esperan 0,2 s y disparan UNA vez (mismo disparo que los blaze de Crystal Raid: rayo instantaneo, 20 de dano player_attack)
execute if score $fsa dke.fs matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.fs.mark
kill @e[type=minecraft:shulker,tag=dke.fs.sh]
kill @e[type=minecraft:item_display,tag=dke.fs.h]
scoreboard players set $fsa dke.fs 1
scoreboard players set $fst dke.fs 0
# v288: 50 % el ataque entero es de shulkers de FUEGO (0) y 50 % de HIELO (1)
execute store result score $fsv dke.fs run random value 0..3
execute if score $fsv dke.fs matches 3 run scoreboard players set $fsv dke.fs 4
execute if score $fsv dke.fs matches 2 run scoreboard players set $fsv dke.fs 3
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
# Ultimate v119: colores segun tipo (fuego/hielo). Forzar: /function dke:force/furious_shot
execute if score $fsv dke.fs matches 0 run data modify storage dke:fs fx set value {c:"[1.0,0.45,0.1]",h:"[1.0,0.9,0.5]",p:"flame",x:"ff7a1a"}
execute if score $fsv dke.fs matches 3 run data modify storage dke:fs fx set value {c:"[1.0,0.45,0.1]",h:"[1.0,0.9,0.5]",p:"flame",x:"ff7a1a"}
execute if score $fsv dke.fs matches 1 run data modify storage dke:fs fx set value {c:"[0.5,0.85,1.0]",h:"[0.467,1.0,0.902]",p:"snowflake",x:"8fd8ff"}
execute if score $fsv dke.fs matches 4 run data modify storage dke:fs fx set value {c:"[0.5,0.85,1.0]",h:"[0.467,1.0,0.902]",p:"snowflake",x:"8fd8ff"}
