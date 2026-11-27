# ender_attacks:bilinear/ball/col_a1_a9 (GENERADO) colision a1 vs a9 (xy); R = 6 bloques
scoreboard players operation #cx ender_bil = #a1x ender_bil
scoreboard players operation #cx ender_bil -= #a9x ender_bil
scoreboard players operation #ax ender_bil = #cx ender_bil
execute if score #ax ender_bil matches ..-1 run scoreboard players operation #ax ender_bil *= #m1 ender_bil
scoreboard players operation #cy ender_bil = #a1y ender_bil
scoreboard players operation #cy ender_bil -= #a9y ender_bil
scoreboard players operation #ay ender_bil = #cy ender_bil
execute if score #ay ender_bil matches ..-1 run scoreboard players operation #ay ender_bil *= #m1 ender_bil
execute unless score #ax ender_bil matches ..599 run return 0
execute unless score #ay ender_bil matches ..599 run return 0
scoreboard players operation #tx ender_bil = #a1dx ender_bil
scoreboard players operation #tx ender_bil -= #a9dx ender_bil
scoreboard players operation #tx ender_bil *= #cx ender_bil
scoreboard players operation #ty ender_bil = #a1dy ender_bil
scoreboard players operation #ty ender_bil -= #a9dy ender_bil
scoreboard players operation #ty ender_bil *= #cy ender_bil
scoreboard players set #done ender_bil 0
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a1dx ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #a1dx ender_bil = #a9dx ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #a9dx ender_bil = #sw ender_bil
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #a1b ender_bil 2
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #a9b ender_bil 2
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a1dy ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #a1dy ender_bil = #a9dy ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #a9dy ender_bil = #sw ender_bil
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #a1b ender_bil 2
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #a9b ender_bil 2
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a1dx ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #a1dx ender_bil = #a9dx ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players operation #a9dx ender_bil = #sw ender_bil
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #a1b ender_bil 2
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #a9b ender_bil 2
execute if score #done ender_bil matches 0 if score #tx ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #sw ender_bil = #a1dy ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #a1dy ender_bil = #a9dy ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players operation #a9dy ender_bil = #sw ender_bil
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #a1b ender_bil 2
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #a9b ender_bil 2
execute if score #done ender_bil matches 0 if score #ty ender_bil matches ..-1 run scoreboard players set #done ender_bil 1
scoreboard players set #flx ender_bil 0
scoreboard players set #fly ender_bil 0
execute if score #ax ender_bil >= #ay ender_bil if score #done ender_bil matches 0 if score #a1dx ender_bil = #a9dx ender_bil run scoreboard players set #flx ender_bil 1
execute if score #ay ender_bil > #ax ender_bil if score #done ender_bil matches 0 if score #a1dy ender_bil = #a9dy ender_bil run scoreboard players set #fly ender_bil 1
execute if score #flx ender_bil matches 1 run scoreboard players operation #a1dx ender_bil *= #m1 ender_bil
execute if score #flx ender_bil matches 1 run scoreboard players set #a1b ender_bil 2
execute if score #flx ender_bil matches 1 run scoreboard players set #a9b ender_bil 2
execute if score #fly ender_bil matches 1 run scoreboard players operation #a1dy ender_bil *= #m1 ender_bil
execute if score #fly ender_bil matches 1 run scoreboard players set #a1b ender_bil 2
execute if score #fly ender_bil matches 1 run scoreboard players set #a9b ender_bil 2
