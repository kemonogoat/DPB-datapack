# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v207: OBSIDIAN DISK +20 % de velocidad (paso 0.18: 10.8 / 21.6 b/s) y +10 % de tamano (9.625 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v202: el disco se clava en la torre: cuenta la parada ($n, maximo 3) y corta 30 s ($ph 3); si quedan paradas marca una linea hacia la torre mas lejana (osl/next) / ejecutor: global / forzar: /function dke:force/obsidian_disk
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.cur
tag @e[type=minecraft:marker,tag=dke.osl.nx] add dke.osl.cur
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
scoreboard players add $n dke.osl 1
# Ultimate v205: la primera torre es la punta A del triangulo (dke.osl.a); 4 paradas A-B-C-A / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $n dke.osl matches 1 run tag @e[type=minecraft:marker,tag=dke.osl.cur,limit=1] add dke.osl.a
scoreboard players set $ph dke.osl 3
scoreboard players set $t dke.osl 0
scoreboard players set $ln dke.osl 0
tag @a remove dke.osl.hit
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..96] ~ ~ ~ 3 0.7
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:entity.breeze.wind_burst hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 positioned ^ ^ ^4.85 run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.5 0.5 0.5 0.4 80 force @a[distance=..128]
execute if score $n dke.osl matches ..3 run function dke:osl/next
