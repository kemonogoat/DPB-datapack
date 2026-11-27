# v358: ejecutor: dragon, tras final_roar_end (TRU.E lo fuerza a posarse con a_main_final). Cuando esta posado: 100 ticks de carga con particulas y, al final, explosion tipo supernova y muerte (Health 0 -> animacion vanilla de muerte + ender_dragon_death)
execute unless entity @s[predicate=true_ending:condition/dragonphase_perched] run return 0
scoreboard players add @s dke.fdt 1
# carga: espiral de energia que converge, destellos y rugidos
execute if score @s dke.fdt matches 1 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6
execute if score @s dke.fdt matches 1 run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5
execute if score @s dke.fdt matches 1..99 run particle minecraft:enchant ~ ~3 ~ 7 5 7 1.2 50 force @a[distance=..160]
execute if score @s dke.fdt matches 1..99 run particle minecraft:portal ~ ~3 ~ 5 4 5 0.8 40 force @a[distance=..160]
execute if score @s dke.fdt matches 1..99 run particle minecraft:dragon_breath ~ ~1 ~ 4 2 4 0.03 12 force @a[distance=..160]
execute if score @s dke.fdt matches 20 run function dke:compat/final_death_ring
execute if score @s dke.fdt matches 40 run function dke:compat/final_death_ring
execute if score @s dke.fdt matches 60 run function dke:compat/final_death_ring
execute if score @s dke.fdt matches 80 run function dke:compat/final_death_ring
execute if score @s dke.fdt matches 50 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5
execute if score @s dke.fdt matches 20..99 run particle minecraft:soul_fire_flame ~ ~2 ~ 3 3 3 0.2 8 force @a[distance=..160]
execute if score @s dke.fdt matches 80..99 run particle minecraft:flash ~ ~3 ~ 4 3 4 0 3 force @a[distance=..160]
# estalla
execute if score @s dke.fdt matches 100 run function dke:fi/sn_start
execute if score @s dke.fdt matches 100 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5
execute if score @s dke.fdt matches 100 run playsound minecraft:entity.ender_dragon.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 1
execute if score @s dke.fdt matches 100 run particle minecraft:flash ~ ~3 ~ 6 4 6 0 30 force @a[distance=..160]
execute if score @s dke.fdt matches 100 run particle minecraft:explosion_emitter ~ ~3 ~ 6 4 6 0 15 force @a[distance=..160]
execute if score @s dke.fdt matches 100 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.fdt matches 100 run data modify entity @s Health set value 0.0f
