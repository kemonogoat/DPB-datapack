# ender_attacks:bilinear/ball/col_a2_b9 (GENERADO) colision a2 vs b9 (cross); R = 6 bloques
scoreboard players operation #ax ender_bil = #a2x ender_bil
execute if score #ax ender_bil matches ..-1 run scoreboard players operation #ax ender_bil *= #m1 ender_bil
scoreboard players operation #bx ender_bil = #b9x ender_bil
execute if score #bx ender_bil matches ..-1 run scoreboard players operation #bx ender_bil *= #m1 ender_bil
scoreboard players operation #cy ender_bil = #a2y ender_bil
scoreboard players operation #cy ender_bil -= #b9y ender_bil
scoreboard players operation #ay ender_bil = #cy ender_bil
execute if score #ay ender_bil matches ..-1 run scoreboard players operation #ay ender_bil *= #m1 ender_bil
execute unless score #ax ender_bil matches ..599 run return 0
execute unless score #bx ender_bil matches ..599 run return 0
execute unless score #ay ender_bil matches ..599 run return 0
scoreboard players operation #ty ender_bil = #a2dy ender_bil
scoreboard players operation #ty ender_bil -= #b9dy ender_bil
scoreboard players operation #ty ender_bil *= #cy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a2dy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #a2dy ender_bil = #b9dy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #b9dy ender_bil = #sw ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players set #a2b ender_bil 2
execute if score #ty ender_bil matches ..-1 run scoreboard players set #b9b ender_bil 2
