# Ultimate v220: medio cuerpo: carga 2 s y 4 fireshots cada 20 ticks (bloqueo de 18 ticks antes de cada uno, como el blaze de fuego de Crystal Raid); t125 vuelve a enterrarse o sale del todo tras la 3a vez / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players operation $k dke.cbf %= $c10 dke.cbf
execute if score $t dke.cbf matches ..40 if score $k dke.cbf matches 0 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/vfx {c:"flash ~ ~8 ~ ffa020 4 10"}
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players remove $k dke.cbf 22
scoreboard players operation $k dke.cbf %= $c20 dke.cbf
execute if score $t dke.cbf matches 22..99 if score $k dke.cbf matches 0..17 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run function dke:cbf/lock
execute if score $t dke.cbf matches 41 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/shot
execute if score $t dke.cbf matches 61 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/shot
execute if score $t dke.cbf matches 81 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/shot
execute if score $t dke.cbf matches 101 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/shot
execute if score $t dke.cbf matches 125 if score $r dke.cbf matches 3.. run return run function dke:cbf/to_exit
execute if score $t dke.cbf matches 125 run scoreboard players add $r dke.cbf 1
execute if score $t dke.cbf matches 125 run function dke:cbf/rebury
