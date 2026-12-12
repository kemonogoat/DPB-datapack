# Ejecutor: illager invocado (t20, NoAI). Desaparece a los 15 s (300 ticks)
# Ultimate v87: sin IA. Cada tick mira al jugador mas cercano (64 bloques) y dispara la ballesta por script cada $pfr ticks (por defecto 20 = 1 s; con la IA vanilla era ~2,5-3 s). Primer disparo a partir de 1 s. Cambiar la cadencia: /scoreboard players set $pfr dke.f1 <ticks, min 4>
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 300.. run return run function dke:f1/pil_end
execute unless entity @a[gamemode=!spectator,predicate=dke:dragon_lair,distance=..64,limit=1] run return 0
execute anchored eyes facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair,distance=..64] eyes run tp @s ~ ~ ~ ~ ~
execute unless score $pfr dke.f1 matches 4.. run scoreboard players set $pfr dke.f1 20
# aviso: sonido de carga 6 ticks antes de cada disparo
scoreboard players operation $pfw dke.f1 = @s dke.f1b
scoreboard players add $pfw dke.f1 6
scoreboard players operation $pfw dke.f1 %= $pfr dke.f1
execute if score @s dke.f1b matches 14.. if score $pfw dke.f1 matches 0 run playsound minecraft:item.crossbow.loading_end hostile @a[distance=..48] ~ ~ ~ 1.2 1.2
scoreboard players operation $pfm dke.f1 = @s dke.f1b
scoreboard players operation $pfm dke.f1 %= $pfr dke.f1
execute if score @s dke.f1b matches 20.. if score $pfm dke.f1 matches 0 run function dke:f1/pil_fire
