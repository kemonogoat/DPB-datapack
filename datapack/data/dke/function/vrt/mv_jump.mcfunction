# DPB mod 1.0.6: un AMAGO del beacon de VIRTUE-V: desaparece (destello) y reaparece en el suelo cerca de donde va el jugador
# mas cercano: su posicion + 1,5 x lo que se movio desde el amago anterior (dke.vjx/vjz del beacon) + 4-7 bloques en una
# direccion al azar (nunca encima). Ejecutor: el beacon. Forzar: /function dke:force/virtue_v
execute unless entity @p[gamemode=!spectator,distance=..200] run return 0
dpbvfx flash ~ ~1 ~ ff4fd8 4 6
dpbvfx sparks ~ ~1 ~ ff72d8 14 0.4 10
playsound minecraft:entity.enderman.teleport hostile @a[distance=..64] ~ ~ ~ 1.6 0.7
execute store result score $px dke.vrt run data get entity @p[gamemode=!spectator] Pos[0] 100
execute store result score $pz dke.vrt run data get entity @p[gamemode=!spectator] Pos[2] 100
execute unless score @s dke.vjx matches -2147483648.. run scoreboard players operation @s dke.vjx = $px dke.vrt
execute unless score @s dke.vjz matches -2147483648.. run scoreboard players operation @s dke.vjz = $pz dke.vrt
scoreboard players operation $lx dke.vrt = $px dke.vrt
scoreboard players operation $lx dke.vrt -= @s dke.vjx
scoreboard players operation $lz dke.vrt = $pz dke.vrt
scoreboard players operation $lz dke.vrt -= @s dke.vjz
scoreboard players set $c15 dke.vrt 15
scoreboard players set $c10 dke.vrt 10
scoreboard players operation $lx dke.vrt *= $c15 dke.vrt
scoreboard players operation $lx dke.vrt /= $c10 dke.vrt
scoreboard players operation $lz dke.vrt *= $c15 dke.vrt
scoreboard players operation $lz dke.vrt /= $c10 dke.vrt
execute if score $lx dke.vrt matches 1201.. run scoreboard players set $lx dke.vrt 1200
execute if score $lx dke.vrt matches ..-1201 run scoreboard players set $lx dke.vrt -1200
execute if score $lz dke.vrt matches 1201.. run scoreboard players set $lz dke.vrt 1200
execute if score $lz dke.vrt matches ..-1201 run scoreboard players set $lz dke.vrt -1200
scoreboard players operation @s dke.vjx = $px dke.vrt
scoreboard players operation @s dke.vjz = $pz dke.vrt
scoreboard players operation $lx dke.vrt += $px dke.vrt
scoreboard players operation $lz dke.vrt += $pz dke.vrt
summon minecraft:marker ~ ~ ~ {Tags:["dke.vrv.jt"]}
execute as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] store result entity @s Pos[0] double 0.01 run scoreboard players get $lx dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] store result entity @s Pos[2] double 0.01 run scoreboard players get $lz dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result score $jr dke.vrt run random value 4..7
execute if score $jr dke.vrt matches 4 as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^4
execute if score $jr dke.vrt matches 5 as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^5
execute if score $jr dke.vrt matches 6 as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^6
execute if score $jr dke.vrt matches 7 as @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^7
execute at @e[type=minecraft:marker,tag=dke.vrv.jt,limit=1] positioned over motion_blocking run tp @s ~ ~ ~
kill @e[type=minecraft:marker,tag=dke.vrv.jt]
execute at @s run dpbvfx sigil ~ ~0.05 ~ c68cff 3 16
execute at @s run dpbvfx flash ~ ~1 ~ ffb7f2 5 6
execute at @s run playsound minecraft:block.amethyst_block.resonate hostile @a[distance=..64] ~ ~ ~ 1.8 1.4
