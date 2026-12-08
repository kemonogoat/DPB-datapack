stopsound @a hostile dke:deathstrike.charge
scoreboard players set $ph dke.ds 4
scoreboard players set $f dke.ds 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.5
# cabeza del laser A: sale de la primera torre hacia la segunda
execute store result score $x dke.ds run data get storage dke:ds a[0]
data remove storage dke:ds a[0]
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $x dke.ds at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.hd","dke.ds.ha","dke.ds.new"]}
execute store result score @n[type=minecraft:marker,tag=dke.ds.new] dke.ds2 run data get storage dke:ds a[0]
data remove storage dke:ds a[0]
scoreboard players operation @e[type=minecraft:marker,tag=dke.ds.new] dke.ds3 = $sa dke.ds
tag @e[type=minecraft:marker,tag=dke.ds.new] remove dke.ds.new
# cabeza del laser B
execute store result score $x dke.ds run data get storage dke:ds b[0]
data remove storage dke:ds b[0]
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $x dke.ds at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.hd","dke.ds.hb","dke.ds.new"]}
execute store result score @n[type=minecraft:marker,tag=dke.ds.new] dke.ds2 run data get storage dke:ds b[0]
data remove storage dke:ds b[0]
scoreboard players operation @e[type=minecraft:marker,tag=dke.ds.new] dke.ds3 = $sb dke.ds
tag @e[type=minecraft:marker,tag=dke.ds.new] remove dke.ds.new
scoreboard players set $pf dke.ds 0
# v202: sonido del laser: 7 s con fade out (el original dura 9,2 s)
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound dke:deathstrike.laser hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1 1
# DPB mod 1.0.8: disparo: golpe enorme (sonic boom, trueno, explosion) desde el dragon
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.7
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.5
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run dpbvfx flash ~ ~-1 ~ ff1f5a 10 8
