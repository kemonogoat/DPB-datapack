# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: el tridente lleva estela amarilla del mod / forzar: breeze SPARK de Crystal Raid
# ejecutor: breeze. Lanza un tridente (item_display 2D de 1 px, el mismo modelo que Omnitrident) hacia el pecho del jugador objetivo, sin seguirlo
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
summon minecraft:item_display ~ ~1.4 ~ {Tags:["dke.cr.tr","dke.cr.trn"],item:{id:"minecraft:prismarine_shard",count:1,components:{"minecraft:custom_model_data":4210072}},item_display:"fixed",brightness:{block:15,sky:15},teleport_duration:1,billboard:"fixed",view_range:4f,transformation:{translation:[0f,0f,-1.4f],left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],scale:[2.24f,2.24f,2.24f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.cr.trn,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.trn] dke.lst 0
execute as @e[type=minecraft:item_display,tag=dke.cr.trn,limit=1] run function dke:dv/c {c:"trail @s fff27a 0.3 10 0.6"}
tag @e[type=minecraft:item_display,tag=dke.cr.trn] remove dke.cr.trn
kill @e[type=minecraft:marker,tag=dke.cr.t]
playsound minecraft:item.trident.throw hostile @a[distance=..80] ~ ~ ~ 2 1
