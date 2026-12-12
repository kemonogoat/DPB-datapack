execute if score @s dke.cbw matches 0 run playsound dke:cr.blast_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 1..79 run particle minecraft:flame ~ ~0.9 ~ 0.5 0.6 0.5 0.03 3 force
execute if score @s dke.cbw matches 80 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 80 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 83 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 85 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 88 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 90 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 108 run playsound dke:cr.blast_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 108 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 111 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 113 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 116 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 118 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 137 run playsound dke:cr.blast_shot_3 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 137 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 140 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 142 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 145 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 147 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 166 run playsound dke:cr.blast_shot_4 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 166 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 169 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 171 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 174 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 176 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 194 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 194 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 197 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 199 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 202 run function dke:cb/s_blastsel
execute if score @s dke.cbw matches 204 run function dke:cb/s_blastsel
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 215.. run scoreboard players set @s dke.cba 0
