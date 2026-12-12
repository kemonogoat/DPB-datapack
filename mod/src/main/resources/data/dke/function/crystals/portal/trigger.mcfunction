# v112: teletransporte de los cristales/torres DESACTIVADO en fases 1 y 2 (lo llaman crystals/portal y f1/t13). Reactivar: /scoreboard players set $ptp dke.compat 1
execute unless score $ptp dke.compat matches 1 run return 0
scoreboard players reset @s dke.time
execute as @a[predicate=dke:dragon_lair,limit=3,sort=random,gamemode=!creative,gamemode=!spectator] at @e[tag=dke.crystal,limit=1,sort=random,distance=6..] facing 0 ~ 0 run function dke:crystals/portal/trigger/teleport