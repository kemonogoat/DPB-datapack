scoreboard players operation $rr dke.cb = @s dke.cbw
scoreboard players operation $rr dke.cb /= $c20 dke.cb
execute store result storage dke:cb w.r int 1 run scoreboard players get $rr dke.cb
function dke:cb/wv_ring_m with storage dke:cb w
