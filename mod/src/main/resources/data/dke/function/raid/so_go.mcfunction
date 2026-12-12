# DPB mod 1.0.13: la chispa de invocacion sale de dentro del cofre de ender (dke.rchest, Java: dpb.island.RaidChest), ya no de la punta del pincho; vuela (marcador dke.rso) hacia donde empezara el rayo de aparicion (24 bloques sobre el mob); destino en data x/y/z. Sin cofre, el rayo cae solo a los 30 ticks (sp_wait) / ejecutor: el mob nuevo, en su posicion / forzar: /function dke:force/wave_skip
execute at @e[type=minecraft:item_display,tag=dke.rchest,limit=1] run summon minecraft:marker ~ ~0.8 ~ {Tags:["dke.rso","dke.rson"]}
execute at @e[type=minecraft:item_display,tag=dke.rchest,limit=1] run playsound minecraft:entity.ender_eye.launch hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4 0.1
execute store result score #ty dke.raid run data get entity @s Pos[1]
scoreboard players add #ty dke.raid 24
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.x double 1 run data get entity @s Pos[0]
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.y double 1 run scoreboard players get #ty dke.raid
execute store result entity @e[type=minecraft:marker,tag=dke.rson,limit=1] data.z double 1 run data get entity @s Pos[2]
# DPB mod 1.0.12: la chispa la dibuja el mod de una vez (salida, vuelo y estela) en vez de particulas / ejecutor: el mob nuevo / forzar: /function dke:force/wave_skip
execute as @e[type=minecraft:marker,tag=dke.rson,limit=1] at @s run function dke:raid/so_vfx with entity @s data
scoreboard players set @e[type=minecraft:marker,tag=dke.rson] dke.rpt 0
tag @e[type=minecraft:marker,tag=dke.rson] remove dke.rson
