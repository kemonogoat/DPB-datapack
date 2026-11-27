function dke:cb/pick_v
execute if score $vx dke.cb = $v1 dke.cb run return run function dke:cb/pick_2
scoreboard players operation $v2 dke.cb = $vx dke.cb
