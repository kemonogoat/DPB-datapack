# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v224: alcance maximo 70 bloques (140 pasos) / ejecutor: vara del ice breeze / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# ejecutor: la vara (en su posicion, orientada a la marca). Crea el proyectil (marcador dke.cr.ib) con la direccion de la vara y calcula cuantos sub-pasos de 0,325 hay hasta el jugador + 10 bloques (31 sub-pasos mas). $t = id del jugador objetivo
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.ib","dke.cr.ibn"]}
tp @e[type=minecraft:marker,tag=dke.cr.ibn] @s
scoreboard players set $n dke.cr 0
execute as @e[type=minecraft:marker,tag=dke.cr.ibn] at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run function dke:cr/ib_len
scoreboard players add $n dke.cr 20
execute if score $n dke.cr matches 141.. run scoreboard players set $n dke.cr 140
scoreboard players operation @e[type=minecraft:marker,tag=dke.cr.ibn] dke.lsn = $n dke.cr
scoreboard players operation @e[type=minecraft:marker,tag=dke.cr.ibn] dke.crp = $t dke.cr
scoreboard players set @e[type=minecraft:marker,tag=dke.cr.ibn] dke.lst 0
scoreboard players set @e[type=minecraft:marker,tag=dke.cr.ibn] dke.cpa 0
scoreboard players set @e[type=minecraft:marker,tag=dke.cr.ibn] dke.cpd 0
execute as @e[type=minecraft:marker,tag=dke.cr.ibn] at @s run function dke:cr/ib_go
tag @e[type=minecraft:marker,tag=dke.cr.ibn] remove dke.cr.ibn
kill @e[type=minecraft:marker,tag=dke.cr.t]
