execute if score @s dke.cbw matches 0 run playsound dke:cr.ice_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.cbw matches 1..39 run particle minecraft:electric_spark ~ ~0.9 ~ 0.5 0.7 0.5 0.3 2 force
execute if score @s dke.cbw matches 40 if score @s dke.cbn matches 1.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 70 if score @s dke.cbn matches 2.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 100 if score @s dke.cbn matches 3.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 130 if score @s dke.cbn matches 4.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 160 if score @s dke.cbn matches 5.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 190 if score @s dke.cbn matches 6.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 220 if score @s dke.cbn matches 7.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 250 if score @s dke.cbn matches 8.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 280 if score @s dke.cbn matches 9.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 310 if score @s dke.cbn matches 10.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 340 if score @s dke.cbn matches 11.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 370 if score @s dke.cbn matches 12.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 400 if score @s dke.cbn matches 13.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 430 if score @s dke.cbn matches 14.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 460 if score @s dke.cbn matches 15.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 490 if score @s dke.cbn matches 16.. run function dke:cb/s_ice
execute if score @s dke.cbw matches 20..37 if score @s dke.cbn matches 1.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 50..67 if score @s dke.cbn matches 2.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 80..97 if score @s dke.cbn matches 3.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 110..127 if score @s dke.cbn matches 4.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 140..157 if score @s dke.cbn matches 5.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 170..187 if score @s dke.cbn matches 6.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 200..217 if score @s dke.cbn matches 7.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 230..247 if score @s dke.cbn matches 8.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 260..277 if score @s dke.cbn matches 9.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 290..307 if score @s dke.cbn matches 10.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 320..337 if score @s dke.cbn matches 11.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 350..367 if score @s dke.cbn matches 12.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 380..397 if score @s dke.cbn matches 13.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 410..427 if score @s dke.cbn matches 14.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 440..457 if score @s dke.cbn matches 15.. run function dke:cb/lk_i
execute if score @s dke.cbw matches 470..487 if score @s dke.cbn matches 16.. run function dke:cb/lk_i
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 530.. run scoreboard players set @s dke.cba 0
