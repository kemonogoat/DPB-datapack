# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Cada 5 s: una GOLDEN SPEAR sobre cada jugador (dke:gsp/spawn)
scoreboard players set $sp dke.ds 0
execute as @a[gamemode=!spectator,predicate=dke:dragon_lair] run function dke:gsp/spawn
