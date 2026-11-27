execute store result storage dke:cb dp.x float 0.1 run scoreboard players get $dx dke.cb
execute store result storage dke:cb dp.y float 0.1 run scoreboard players get $dy dke.cb
execute store result storage dke:cb dp.z float 0.1 run scoreboard players get $dz dke.cb
function dke:cb/dr_tp with storage dke:cb dp
data modify entity @s NoAI set value 0b
