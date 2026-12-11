# Ultimate v172: la punta del pincho central lanza una particula (marcador dke.rso) hacia donde empezara el rayo de aparicion (24 bloques sobre el mob); destino en data x/y/z / ejecutor: el mob nuevo, en su posicion / forzar: execute as @n[tag=dke.raider] at @s run function dke:raid/so_go
execute in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~1 ~ {Tags:["dke.rso","dke.rson"]}
execute in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run playsound minecraft:entity.ender_eye.launch hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4 0.1
execute store result score #ty dke.raid run data get entity @s Pos[1]
scoreboard players add #ty dke.raid 24
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.x double 1 run data get entity @s Pos[0]
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.y double 1 run scoreboard players get #ty dke.raid
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.z double 1 run data get entity @s Pos[2]
# DPB mod 1.0.12: la chispa la dibuja el mod de una vez (salida, vuelo y estela) en vez de particulas / ejecutor: el mob nuevo / forzar: /function dke:force/wave_skip
execute as @e[type=minecraft:marker,tag=dke.rson,limit=1] at @s run function dke:raid/so_vfx with entity @s data
scoreboard players set @e[type=minecraft:marker,tag=dke.rson] dke.rpt 0
tag @e[type=minecraft:marker,tag=dke.rson] remove dke.rson
