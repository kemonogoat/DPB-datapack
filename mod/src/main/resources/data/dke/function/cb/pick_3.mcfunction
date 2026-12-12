function dke:cb/pick_v
execute if score $vx dke.cb = $v1 dke.cb run return run function dke:cb/pick_3
execute if score $vx dke.cb = $v2 dke.cb run return run function dke:cb/pick_3
scoreboard players operation $v3 dke.cb = $vx dke.cb
