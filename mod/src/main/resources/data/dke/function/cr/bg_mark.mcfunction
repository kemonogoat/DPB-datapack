# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: linea blanca fina del mod (beamto) si no hay bloque en medio; ejecutor: breeze guardian / forzar: Crystal Raid o Chimera
# ejecutor: breeze. Marca al jugador objetivo (dke.crp = pid): linea blanca desde los ojos del breeze hasta su pecho; si hay un bloque en medio, la carga se reinicia
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
scoreboard players set $bgv dke.cr 1
scoreboard players set $bgn dke.cr 0
execute positioned ~ ~1.3 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run function dke:cr/bg_ray
execute if score $bgv dke.cr matches 1 positioned ~ ~1.3 ~ run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.t,limit=1] ffffff 0.1 2"}
scoreboard players operation $bgp dke.cr = @s dke.crp
execute as @a[gamemode=!spectator] if score @s dke.pid = $bgp dke.cr run function dke:cr/bg_apply
kill @e[type=minecraft:marker,tag=dke.cr.t]
