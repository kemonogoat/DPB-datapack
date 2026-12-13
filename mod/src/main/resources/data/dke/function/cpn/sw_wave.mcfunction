# Ultimate v198: a22: marca el suelo bajo cada jugador (marcador dke.cpnsw) / ejecutor: dragon / forzar: /function dke:force/cp/a22
scoreboard players add $n dke.f1 1
execute as @a[gamemode=!spectator,gamemode=!creative,predicate=dke:dragon_lair] at @s positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.cpn","dke.cpnsw"]}
