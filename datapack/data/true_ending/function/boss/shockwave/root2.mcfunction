scoreboard players add @s trueEnding_count 1

# sigue el relieve: se coloca sobre el bloque mas alto; sobre el vacio mantiene la altura
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air positioned ~ ~.2 ~ run tp @s ~ ~ ~

execute at @s if predicate true_ending:chance/33_percent if predicate dke:chance/50 run particle dust{color:[1.000,0.075,0.976],scale:1.2} ^ ^ ^ .5 .05 .5 0 1 force @a[distance=..48]
execute at @s if predicate true_ending:chance/33_percent run particle electric_spark ^ ^ ^ .5 .05 .5 0 1 force @a[distance=..128]

execute positioned ~ ~-1 ~ as @e[distance=..1.4,type=!#true_ending:misc] run damage @s 16 true_ending:mob_attack_pierce_shield by @e[type=ender_dragon,limit=1,sort=nearest]
execute if score pearlbreaking trueEnding_settings matches 1 positioned ~ ~ ~ as @e[distance=..1.4,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl


execute if score @s trueEnding_count matches 1..105 at @s run tp @s ^ ^ ^1

execute if score @s trueEnding_count matches 105.. at @s run particle poof
execute if score @s trueEnding_count matches 105.. at @s run kill @s
