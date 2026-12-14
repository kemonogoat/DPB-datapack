# DPB mod 1.0.69: ATAQUE SNIPER TOWER | Prime (fase 3) | id 21
# DPB mod 1.0.69: ATAQUE que hace: una torre genera un blaze (fuego) o breeze (hielo) que dispara 10 veces y muere / ejecutor: dragon / forzar: /dpb attack sniper_tower
# SNIPER TOWER (v283). Ejecutor: dragon. Una torre (de las 10 del End, al azar) genera un BLAZE (fuego) o BREEZE (hielo) al 50 %, con la misma mecanica de disparo y recarga que los de Crystal Raid, pero tras 10 disparos seguidos muere. El ataque dura mientras exista (stw/tick)
execute if score $sta dke.stw matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.stw.mark
kill @e[tag=dke.st]
scoreboard players set $sta dke.stw 1
scoreboard players set $stt dke.stw 0
# torre al azar (mismas 10 posiciones que Towertrident). v284: el blaze/breeze nace DENTRO del cristal de esa torre; si ya no hay cristal, sobre la cima
execute store result score $spi dke.stw run random value 0..9
execute store result score $cvr dke.cr run random value 0..1
scoreboard players set $stf dke.stw 0
tag @a remove dke.stw.t
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.stw.t
execute as @a[tag=dke.stw.t,limit=1] unless score @s dke.pid matches 0.. run function dke:cr/idnew
execute if score $spi dke.stw matches 0 as @e[type=minecraft:end_crystal,x=40,y=0,z=-2,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 0 unless score $stf dke.stw matches 1 positioned 42 320 0 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 1 as @e[type=minecraft:end_crystal,x=32,y=0,z=23,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 1 unless score $stf dke.stw matches 1 positioned 34 320 25 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 2 as @e[type=minecraft:end_crystal,x=11,y=0,z=38,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 2 unless score $stf dke.stw matches 1 positioned 13 320 40 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 3 as @e[type=minecraft:end_crystal,x=-15,y=0,z=38,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 3 unless score $stf dke.stw matches 1 positioned -13 320 40 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 4 as @e[type=minecraft:end_crystal,x=-36,y=0,z=23,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 4 unless score $stf dke.stw matches 1 positioned -34 320 25 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 5 as @e[type=minecraft:end_crystal,x=-44,y=0,z=-2,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 5 unless score $stf dke.stw matches 1 positioned -42 320 0 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 6 as @e[type=minecraft:end_crystal,x=-36,y=0,z=-27,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 6 unless score $stf dke.stw matches 1 positioned -34 320 -25 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 7 as @e[type=minecraft:end_crystal,x=-15,y=0,z=-42,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 7 unless score $stf dke.stw matches 1 positioned -13 320 -40 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 8 as @e[type=minecraft:end_crystal,x=11,y=0,z=-42,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 8 unless score $stf dke.stw matches 1 positioned 13 320 -40 positioned over motion_blocking run function dke:stw/spawn
execute if score $spi dke.stw matches 9 as @e[type=minecraft:end_crystal,x=32,y=0,z=-27,dx=4,dy=400,dz=4,limit=1] at @s run function dke:stw/spawn
execute if score $spi dke.stw matches 9 unless score $stf dke.stw matches 1 positioned 34 320 -25 positioned over motion_blocking run function dke:stw/spawn
tag @a remove dke.stw.t
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.1
