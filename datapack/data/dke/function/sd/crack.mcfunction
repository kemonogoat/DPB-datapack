# Ultimate v132: avanza la grieta 1 bloque hacia el jugador (zigzag +-30 grados), pone obsidiana; cada 3 bloques nuevos un rayo de gateway (20 de dano + quema). Si llega al jugador, sale del mapa o mide 18, vuelve al taladro. Ejecutor: global. Forzar: /function dke:force/soul_drill
tag @a remove dke.sd.t
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tag @p[gamemode=!spectator,distance=..64] add dke.sd.t
execute unless entity @a[tag=dke.sd.t] run return 0
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s facing entity @a[tag=dke.sd.t,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score $y dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.k,limit=1] Rotation[0]
execute store result score $j dke.sd run random value -30..30
scoreboard players operation $y dke.sd += $j dke.sd
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] store result entity @s Rotation[0] float 1 run scoreboard players get $y dke.sd
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s run tp @s ^ ^ ^1
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s positioned over motion_blocking run tp @s ~ ~ ~
scoreboard players add $kl dke.sd 1
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s if entity @s[y=-64,dy=69] run return run function dke:sd/k_reset
scoreboard players set $ok dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] positioned ~ ~-1 ~ align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/obk
execute if score $ok dke.sd matches 1 run scoreboard players add $kn dke.sd 1
execute if score $ok dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run particle minecraft:flame ~ ~0.2 ~ 0.3 0.1 0.3 0.05 6 force @a[distance=..96]
execute if score $ok dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run playsound minecraft:block.basalt.break hostile @a[distance=..32] ~ ~ ~ 1 0.6
scoreboard players operation $m dke.sd = $kn dke.sd
scoreboard players operation $m dke.sd %= $3 dke.sd
execute if score $ok dke.sd matches 1 if score $m dke.sd matches 0 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run function dke:sd/gw
execute at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] if entity @a[tag=dke.sd.t,distance=..1.5] run return run function dke:sd/k_reset
execute if score $kl dke.sd matches 18.. run function dke:sd/k_reset
