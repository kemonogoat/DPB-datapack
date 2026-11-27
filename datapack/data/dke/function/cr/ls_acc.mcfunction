data modify entity @s Health set value 1000f
data modify entity @s Invulnerable set value 1b
scoreboard players add @s dke.crw 1
scoreboard players operation $m dke.cr = @s dke.crw
scoreboard players operation $m dke.cr %= $c20 dke.cr
execute if score @s dke.lsn matches ..9 if score $m dke.cr matches 0 run function dke:cr/ls_launch
execute if score @s dke.lsh matches 100.. run function dke:cr/ls_tovul
