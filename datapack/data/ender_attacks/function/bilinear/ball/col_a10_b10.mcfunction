# ender_attacks:bilinear/ball/col_a10_b10 (GENERADO) colision a10 vs b10 (cross); R = 6 bloques
scoreboard players operation #ax ender_bil = #a10x ender_bil
execute if score #ax ender_bil matches ..-1 run scoreboard players operation #ax ender_bil *= #m1 ender_bil
scoreboard players operation #bx ender_bil = #b10x ender_bil
execute if score #bx ender_bil matches ..-1 run scoreboard players operation #bx ender_bil *= #m1 ender_bil
scoreboard players operation #cy ender_bil = #a10y ender_bil
scoreboard players operation #cy ender_bil -= #b10y ender_bil
scoreboard players operation #ay ender_bil = #cy ender_bil
execute if score #ay ender_bil matches ..-1 run scoreboard players operation #ay ender_bil *= #m1 ender_bil
execute unless score #ax ender_bil matches ..599 run return 0
execute unless score #bx ender_bil matches ..599 run return 0
execute unless score #ay ender_bil matches ..599 run return 0
scoreboard players operation #ty ender_bil = #a10dy ender_bil
scoreboard players operation #ty ender_bil -= #b10dy ender_bil
scoreboard players operation #ty ender_bil *= #cy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a10dy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #a10dy ender_bil = #b10dy ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players operation #b10dy ender_bil = #sw ender_bil
execute if score #ty ender_bil matches ..-1 run scoreboard players set #a10b ender_bil 2
execute if score #ty ender_bil matches ..-1 run scoreboard players set #b10b ender_bil 2
