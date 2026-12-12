execute if score @s dke.cbw matches 0 run playsound dke:cr.fire_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.cbw matches 1..39 run particle minecraft:electric_spark ~ ~0.9 ~ 0.5 0.7 0.5 0.3 2 force
execute if score @s dke.cbw matches 40 if score @s dke.cbn matches 1.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 60 if score @s dke.cbn matches 2.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 80 if score @s dke.cbn matches 3.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 100 if score @s dke.cbn matches 4.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 120 if score @s dke.cbn matches 5.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 140 if score @s dke.cbn matches 6.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 160 if score @s dke.cbn matches 7.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 180 if score @s dke.cbn matches 8.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 200 if score @s dke.cbn matches 9.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 220 if score @s dke.cbn matches 10.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 240 if score @s dke.cbn matches 11.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 260 if score @s dke.cbn matches 12.. run function dke:cb/s_fire
execute if score @s dke.cbw matches 20..37 if score @s dke.cbn matches 1.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 40..57 if score @s dke.cbn matches 2.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 60..77 if score @s dke.cbn matches 3.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 80..97 if score @s dke.cbn matches 4.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 100..117 if score @s dke.cbn matches 5.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 120..137 if score @s dke.cbn matches 6.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 140..157 if score @s dke.cbn matches 7.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 160..177 if score @s dke.cbn matches 8.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 180..197 if score @s dke.cbn matches 9.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 200..217 if score @s dke.cbn matches 10.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 220..237 if score @s dke.cbn matches 11.. run function dke:cb/lk_f
execute if score @s dke.cbw matches 240..257 if score @s dke.cbn matches 12.. run function dke:cb/lk_f
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 280.. run scoreboard players set @s dke.cba 0
