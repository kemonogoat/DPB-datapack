# v228: un jugador coloca una cama / ancla de reaparicion (bloques de #dke:bed_blocks) en el End. Ejecutor: jugador. Solo actua si el dragon sigue vivo.
advancement revoke @s only dke:bed_placed
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return 0
scoreboard players set $found dke.bed 0
scoreboard players set $k dke.bed 0
execute anchored eyes positioned ^ ^ ^ run function dke:bed/ray_step
execute if score $found dke.bed matches 0 at @s run function dke:bed/fallback
# Ender Dragon Prime (fase 3+): castigo
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=2..},limit=1] run function dke:bed/punish
