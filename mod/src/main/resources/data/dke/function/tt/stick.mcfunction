# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# el tridente se clava y crea su cable (7 s = 140 ticks) hacia la torre que lo disparo (mismo id en dke.tt)
tp @s ^ ^ ^0.8
tag @s remove dke.tt.f
tag @s add dke.tt.st
playsound minecraft:item.trident.hit_ground hostile @a[distance=..24] ~ ~ ~ 1.4 1
particle minecraft:poof ~ ~ ~ 0.3 0.3 0.3 0.05 10 force @a[distance=..64]
scoreboard players operation $k dke.tt = @s dke.tt
execute positioned ^ ^ ^-2.4 run summon minecraft:marker ~ ~ ~ {Tags:["dke.tt","dke.tt.cb","dke.tt.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.tt.new] dke.tt = $k dke.tt
execute as @e[type=minecraft:marker,tag=dke.tt.new] at @s run tp @s ~ ~ ~ facing entity @n[type=minecraft:marker,tag=dke.tt.s,distance=..400] feet
scoreboard players set @e[type=minecraft:marker,tag=dke.tt.new] dke.ttf 140
tag @e[type=minecraft:marker,tag=dke.tt.new] remove dke.tt.new
playsound dke:omt.electric hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
# Ultimate v119: chispas y grietas. Forzar: /function dke:force/towertrident
execute positioned over motion_blocking run function dke:tt/stick_fx with storage dke:tt fx
