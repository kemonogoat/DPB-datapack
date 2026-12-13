# Chimera es vulnerable siempre, pero SOLO a jugadores: si su vida baja sin marca de jugador (dke.crph, ver cb/pl_hit) se restaura (dragon, torres, explosiones...)
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] store result score $bh dke.cb run data get entity @s Health 10
scoreboard players set $res dke.cb 0
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] if score $bh dke.cb < $hp dke.cb unless score @s dke.crph matches 1.. run scoreboard players set $res dke.cb 1
execute if score $res dke.cb matches 1 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] store result entity @s Health float 0.1 run scoreboard players get $hp dke.cb
execute if score $st dke.cb matches 2 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] if score $bh dke.cb < $hp dke.cb if score @s dke.crph matches 1.. run scoreboard players set $skip dke.cb 1
execute unless score $res dke.cb matches 1 run scoreboard players operation $hp dke.cb = $bh dke.cb
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] if score @s dke.crph matches 1.. run scoreboard players remove @s dke.crph 1
execute store result bossbar dke:raid value run data get entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] Health 1
