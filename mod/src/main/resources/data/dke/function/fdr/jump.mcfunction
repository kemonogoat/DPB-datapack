# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: explosion de creeper cargado en el taladro (fdr/boom) y el taladro salta en arco (24 ticks) hasta encima del jugador mas cercano, apuntandolo a 75 grados; luego cae (sd/to_fall) y se clava otra vez (sd/impact) / ejecutor: global / forzar: /function dke:force/furious_drill
# Ultimate v201: borra la espera $jw / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players set $jw dke.sd 0
scoreboard players add $jn dke.sd 1
scoreboard players set $kc dke.sd 0
tag @a remove dke.sd.t
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tag @p[gamemode=!spectator,distance=..96] add dke.sd.t
execute unless entity @a[tag=dke.sd.t,limit=1] run return run function dke:sd/stop
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run function dke:fdr/boom
stopsound @a hostile dke:fx.sd.drill
stopsound @a hostile dke:fx.earthquake
kill @e[type=minecraft:marker,tag=dke.sd.g]
kill @e[type=minecraft:marker,tag=dke.sd.k]
kill @e[type=minecraft:marker,tag=dke.sd.pt]
scoreboard players set $kl dke.sd 0
scoreboard players set $kt dke.sd 0
scoreboard players set $kmax dke.sd 999
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s store result score $jx0 dke.sd run data get entity @s Pos[0] 100
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s store result score $jy0 dke.sd run dpbhook dget y 100
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s store result score $jz0 dke.sd run data get entity @s Pos[2] 100
# Ultimate v203: el taladro salta a un punto al azar de la isla (fdr/rt_pick, marcador dke.fdr.rt, 15-55 bloques del centro); si no encuentra uno valido, al jugador como antes / ejecutor: global / forzar: /function dke:force/furious_drill
# Ultimate v204: salta a la posicion guardada del jugador (dke.fdr.rt de fdr/rt_mark); solo si falta, punto al azar (fdr/rt_pick) / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players set $rtn dke.sd 0
execute unless entity @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] run function dke:fdr/rt_pick
execute unless entity @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] at @a[tag=dke.sd.t,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.rt"]}
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] feet run tp @s ~ ~ ~ ~ 75
execute at @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^-26 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.j"]}
kill @e[type=minecraft:marker,tag=dke.fdr.rt]
execute store result score $jx1 dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.j,limit=1] Pos[0] 100
execute store result score $jy1 dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.j,limit=1] Pos[1] 100
execute store result score $jz1 dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.j,limit=1] Pos[2] 100
kill @e[type=minecraft:marker,tag=dke.sd.j]
scoreboard players operation $jx1 dke.sd -= $jx0 dke.sd
scoreboard players operation $jy1 dke.sd -= $jy0 dke.sd
scoreboard players operation $jz1 dke.sd -= $jz0 dke.sd
scoreboard players set $ph dke.sd 5
scoreboard players set $t dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.wither.shoot hostile @a[distance=..128] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.ender_dragon.flap hostile @a[distance=..128] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff portal ~ ~ ~ 3 3 3 0.2 150 1 FF7A1A
