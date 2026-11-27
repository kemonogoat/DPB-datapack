# v333: pasaron los 100 s. El dragon pasa a MORIR como en TRUE ENDING original: fase final a_main_final (se fuerza a posarse; invulnerable hasta que esta posado y entonces se le puede matar; tiene 1 HP). Se conserva el totem para que no entre la fase de totem de la v anterior.
scoreboard players set @s trueEnding_bosstime2 0
tag @s add trueEnding_inattack
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 4 0.5
scoreboard players set @s dke.fdt 0
