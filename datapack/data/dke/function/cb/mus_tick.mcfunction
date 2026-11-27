# 2 = tema de Chimera (2482 ticks) -> 3 = tema de Prime (4053 ticks) -> 2 ...
scoreboard players add $cmt dke.cb 1
execute if score $cmm dke.cb matches 2 if score $cmt dke.cb matches 2482.. run function dke:cb/mus_to_prime
execute if score $cmm dke.cb matches 3 if score $cmt dke.cb matches 4053.. run function dke:cb/mus_to_cb
