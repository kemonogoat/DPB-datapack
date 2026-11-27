# ender_attacks:bilinear/ball/col_b1_b10 (GENERADO) colision b1 vs b10 (xy); R = 6 bloques
scoreboard players operation #cx ender_bil = #b1x ender_bil
scoreboard players operation #cx ender_bil -= #b10x ender_bil
scoreboard players operation #ax ender_bil = #cx ender_bil
execute if score #ax ender_bil matches ..-1 run scoreboard players operation #ax ender_bil *= #m1 ender_bil
scoreboard players operation #cy ender_bil = #b1y ender_bil
scoreboard players operation #cy ender_bil -= #b10y ender_bil
scoreboard players operation #ay ender_bil = #cy ender_bil
execute if score #ay ender_bil matches ..-1 run scoreboard players operation #ay ender_bil *= #m1 ender_bil
execute unless score #ax ender_bil matches ..599 run return 0
execute unless score #ay ender_bil matches ..599 run return 0
scoreboard players operation #tx ender_bil = #b1dx ender_bil
scoreboard players operation #tx ender_bil -= #b10dx ender_bil
scoreboard players operation #tx ender_bil *= #cx ender_bil
scoreboard players operation #ty ender_bil = #b1dy ender_bil
scoreboard players operation #ty ender_bil -= #b10dy ender_bil
scoreboard players operation #ty ender_bil *= #cy ender_bil
scoreboard players set #done ender_bil 0
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #b1dx ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #b1dx ender_bil = #b10dx ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #b10dx ender_bil = #sw ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #b1b ender_bil 2
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #b10b ender_bil 2
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #b1dy ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #b1dy ender_bil = #b10dy ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #b10dy ender_bil = #sw ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #b1b ender_bil 2
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #b10b ender_bil 2
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #b1dx ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #b1dx ender_bil = #b10dx ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #b10dx ender_bil = #sw ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #b1b ender_bil 2
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #b10b ender_bil 2
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #b1dy ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #b1dy ender_bil = #b10dy ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #b10dy ender_bil = #sw ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #b1b ender_bil 2
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #b10b ender_bil 2
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
scoreboard players set #flx ender_bil 0
scoreboard players set #fly ender_bil 0
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #b1dx ender_bil = #b10dx ender_bil run scoreboard players set #flx ender_bil 1
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #b1dy ender_bil = #b10dy ender_bil run scoreboard players set #fly ender_bil 1
execute if score #flx ender_bil matches 1 run scoreboard players operation #b1dx ender_bil *= #m1 ender_bil
execute if score #flx ender_bil matches 1 run scoreboard players set #b1b ender_bil 2
execute if score #flx ender_bil matches 1 run scoreboard players set #b10b ender_bil 2
execute if score #fly ender_bil matches 1 run scoreboard players operation #b1dy ender_bil *= #m1 ender_bil
execute if score #fly ender_bil matches 1 run scoreboard players set #b1b ender_bil 2
execute if score #fly ender_bil matches 1 run scoreboard players set #b10b ender_bil 2
