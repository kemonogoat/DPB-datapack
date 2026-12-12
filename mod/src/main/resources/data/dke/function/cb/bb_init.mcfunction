# Ultimate v217: preparacion de los ataques al empezar el combate (la posicion ya no se usa: la mueve el mod DPB AI) y velocidad normal al mod. Ejecutor: global. Forzar: /function dke:force/chimera_blaze
# posicion (centesimas de bloque) y direcciones aleatorias; velocidades por eje como las cremas: X 100 %, Z 80 %, Y 65 % de 0,35 bloques/tick
scoreboard players set $bi dke.cb 1
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] store result score $bpx dke.cb run data get entity @s Pos[0] 100
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] store result score $bpy dke.cb run data get entity @s Pos[1] 100
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] store result score $bpz dke.cb run data get entity @s Pos[2] 100
execute if score $bpx dke.cb matches 7000.. run scoreboard players set $bpx dke.cb 7000
execute if score $bpx dke.cb matches ..-7000 run scoreboard players set $bpx dke.cb -7000
execute if score $bpz dke.cb matches 7000.. run scoreboard players set $bpz dke.cb 7000
execute if score $bpz dke.cb matches ..-7000 run scoreboard players set $bpz dke.cb -7000
execute if score $bpy dke.cb matches ..6000 run scoreboard players set $bpy dke.cb 6000
execute if score $bpy dke.cb matches 11000.. run scoreboard players set $bpy dke.cb 11000
scoreboard players set $bsx dke.cb 35
scoreboard players set $bsz dke.cb 28
scoreboard players set $bsy dke.cb 23
execute store result score $bdx dke.cb run random value 0..1
execute store result score $bdy dke.cb run random value 0..1
execute store result score $bdz dke.cb run random value 0..1
scoreboard players operation $bdx dke.cb *= $c2 dke.cb
scoreboard players operation $bdy dke.cb *= $c2 dke.cb
scoreboard players operation $bdz dke.cb *= $c2 dke.cb
scoreboard players remove $bdx dke.cb 1
scoreboard players remove $bdy dke.cb 1
scoreboard players remove $bdz dke.cb 1
function dke:cb/glow_cd
scoreboard players set $aph dke.cb 2
scoreboard players set $aw dke.cb 0
scoreboard players set $alv dke.cb -1
scoreboard players set $vm dke.cb 100
scoreboard players set $vsw dke.cb 0
scoreboard players set $vlast dke.cb 100
function dke:cb/ai_spd
