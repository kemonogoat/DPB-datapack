# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: dragon, en su posicion. Dispara 1 amatista al centro del cuerpo del jugador marcado.
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[tag=dke.cr.tg,gamemode=!spectator] at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
scoreboard players set $kind dke.cr 0
function dke:cr/mkshard
kill @e[type=minecraft:marker,tag=dke.cr.t]
