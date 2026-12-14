# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# ejecutor: dragon. Dispara 1 charge (radio 6) contra un punto al azar a <=7 bloques de un jugador de la guarida
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator,sort=random,limit=1] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.chg.tn"]}
execute as @e[type=minecraft:marker,tag=dke.chg.tn] at @s run spreadplayers ~ ~ 0 7 false @s
summon minecraft:item_display ~ ~2 ~ {Tags:["dke.chg","dke.chg.new"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:6.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.6f,2.6f,2.6f]}}
execute as @e[type=minecraft:item_display,tag=dke.chg.new] at @s facing entity @e[type=minecraft:marker,tag=dke.chg.tn,limit=1] feet run tp @s ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.chg.new] dke.cgr 6
scoreboard players set @e[type=minecraft:item_display,tag=dke.chg.new] dke.cgt 0
tag @e[type=minecraft:item_display,tag=dke.chg.new] remove dke.chg.new
# Ultimate v118: el punto de impacto queda marcado en el suelo (anillo del radio del fuego). Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
tag @e[type=minecraft:marker,tag=dke.chg.tn] add dke.chg.w
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.tn] dke.cgr 6
scoreboard players set @e[type=minecraft:marker,tag=dke.chg.tn] dke.cgt 0
tag @e[type=minecraft:marker,tag=dke.chg.tn] remove dke.chg.tn
playsound minecraft:entity.blaze.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.60
