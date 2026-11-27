function dke:cb/vs_tick
# un tick: avanza en x,y,z; si pasa un limite se queda en el y la direccion de ese eje se invierte (rebote); despues tp
scoreboard players operation $a dke.cb = $bsx dke.cb
scoreboard players operation $a dke.cb *= $bdx dke.cb
scoreboard players operation $a dke.cb *= $vm dke.cb
scoreboard players operation $a dke.cb /= $c100 dke.cb
scoreboard players operation $bpx dke.cb += $a dke.cb
scoreboard players operation $a dke.cb = $bsy dke.cb
scoreboard players operation $a dke.cb *= $bdy dke.cb
scoreboard players operation $a dke.cb *= $vm dke.cb
scoreboard players operation $a dke.cb /= $c100 dke.cb
scoreboard players operation $bpy dke.cb += $a dke.cb
scoreboard players operation $a dke.cb = $bsz dke.cb
scoreboard players operation $a dke.cb *= $bdz dke.cb
scoreboard players operation $a dke.cb *= $vm dke.cb
scoreboard players operation $a dke.cb /= $c100 dke.cb
scoreboard players operation $bpz dke.cb += $a dke.cb
execute if score $bpx dke.cb matches 7000.. run function dke:cb/bb_xp
execute if score $bpx dke.cb matches ..-7000 run function dke:cb/bb_xn
execute if score $bpz dke.cb matches 7000.. run function dke:cb/bb_zp
execute if score $bpz dke.cb matches ..-7000 run function dke:cb/bb_zn
execute if score $bpy dke.cb matches 11000.. run function dke:cb/bb_yp
execute if score $bpy dke.cb matches ..6000 run function dke:cb/bb_yn
execute store result storage dke:cb bb.x double 0.01 run scoreboard players get $bpx dke.cb
execute store result storage dke:cb bb.y double 0.01 run scoreboard players get $bpy dke.cb
execute store result storage dke:cb bb.z double 0.01 run scoreboard players get $bpz dke.cb
function dke:cb/bb_tp with storage dke:cb bb
