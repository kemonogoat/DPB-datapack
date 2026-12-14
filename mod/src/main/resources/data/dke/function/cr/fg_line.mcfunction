# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: blaze. Lanza una linea de invoker_fangs hacia el jugador objetivo (dke.crp = pid): una cabeza (marker dke.cr.fh) orientada una sola vez
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.fh","dke.cr.fhn"]}
execute as @e[type=minecraft:marker,tag=dke.cr.fhn] at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ 0
scoreboard players set @e[type=minecraft:marker,tag=dke.cr.fhn] dke.cfs 0
scoreboard players set @e[type=minecraft:marker,tag=dke.cr.fhn] dke.cfr 0
tag @e[type=minecraft:marker,tag=dke.cr.fhn] remove dke.cr.fhn
playsound minecraft:entity.blaze.shoot hostile @a[distance=..64] ~ ~ ~ 1.5 0.9
kill @e[type=minecraft:marker,tag=dke.cr.t]
