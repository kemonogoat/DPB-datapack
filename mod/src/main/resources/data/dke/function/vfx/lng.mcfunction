# Ultimate v120: LIBRERIA: restos visuales que duran unos segundos (grietas dke.lng.ck, brasas dke.lng.em, marca de meteorito dke.lng.mk, brillo de amatista dke.lng.gl). Vida en dke.cgt. Ejecutor: marcador dke.lng. Se crean desde SHOCKTRAIN, METEOR BURST y RAIN AMETHYST.
scoreboard players add @s dke.cgt 1
execute if entity @s[tag=dke.lng.ck] if score @s dke.cgt matches 80.. run return run kill @s
execute if entity @s[tag=dke.lng.em] if score @s dke.cgt matches 80.. run return run kill @s
execute if entity @s[tag=dke.lng.mk] if score @s dke.cgt matches 40.. run return run kill @s
execute if entity @s[tag=dke.lng.gl] if score @s dke.cgt matches 100.. run return run kill @s
# Ultimate v122: grieta roja de DEATHSTRIKE (dke.lng.rc, 5 s).
execute if entity @s[tag=dke.lng.rc] if score @s dke.cgt matches 100.. run return run kill @s
scoreboard players operation $lq dke.sq = @s dke.cgt
scoreboard players set $4 dke.sq 4
scoreboard players operation $lq dke.sq %= $4 dke.sq
execute if entity @s[tag=dke.lng.ck] if score $lq dke.sq matches 0 run particle minecraft:dust{color:[1.0,0.075,0.973],scale:0.9} ~ ~0.1 ~ 0.4 0 0.4 0 2 force @a[distance=..160]
execute if entity @s[tag=dke.lng.ck] if score $lq dke.sq matches 2 run particle minecraft:dust{color:[0.1,0.0,0.12],scale:1.2} ~ ~0.05 ~ 0.5 0 0.5 0 2 force @a[distance=..160]
execute if entity @s[tag=dke.lng.em] if score $lq dke.sq matches 0 run particle minecraft:lava ~ ~0.2 ~ 1.2 0.1 1.2 0 1 force @a[distance=..160]
execute if entity @s[tag=dke.lng.em] if score $lq dke.sq matches 2 run particle minecraft:lava ~ ~0.2 ~ 1.2 0.1 1.2 0 1 force @a[distance=..160]
execute if entity @s[tag=dke.lng.em] if score $lq dke.sq matches 1 run particle minecraft:soul_fire_flame ~ ~0.3 ~ 1.4 0.1 1.4 0.01 2 force @a[distance=..160]
execute if entity @s[tag=dke.lng.em] if score $lq dke.sq matches 3 run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 1 0.1 1 0.01 1 force @a[distance=..160]
execute if entity @s[tag=dke.lng.mk] if score $lq dke.sq matches 0 run function dke:vfx/gr_3 {c:"[0.75,0.2,1.0]",s:1.4}
execute if entity @s[tag=dke.lng.mk] if score $lq dke.sq matches 2 run function dke:vfx/gr_3 {c:"[0.75,0.2,1.0]",s:1.4}
execute if entity @s[tag=dke.lng.mk] run particle minecraft:dust{color:[1.0,0.3,0.3],scale:1.5} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..160]
execute if entity @s[tag=dke.lng.gl] if score $lq dke.sq matches 0 run particle minecraft:end_rod ~ ~0.8 ~ 1.5 0.6 1.5 0.01 2 force @a[distance=..160]
execute if entity @s[tag=dke.lng.gl] if score $lq dke.sq matches 2 run particle minecraft:dust{color:[0.75,0.35,1.0],scale:1.4} ~ ~0.6 ~ 1.8 0.5 1.8 0 3 force @a[distance=..160]
execute if entity @s[tag=dke.lng.rc] if score $lq dke.sq matches 0 run particle minecraft:dust{color:[1.0,0.0,0.0],scale:1.3} ~ ~0.1 ~ 0.6 0 0.6 0 3 force @a[distance=..160]
execute if entity @s[tag=dke.lng.rc] if score $lq dke.sq matches 2 run particle minecraft:dust{color:[1.0,0.0,0.0],scale:1.3} ~ ~0.1 ~ 0.6 0 0.6 0 3 force @a[distance=..160]
execute if entity @s[tag=dke.lng.rc] if score $lq dke.sq matches 1 run particle minecraft:dust{color:[0.15,0.0,0.0],scale:1.5} ~ ~0.05 ~ 0.7 0 0.7 0 2 force @a[distance=..160]
execute if entity @s[tag=dke.lng.rc] if score $lq dke.sq matches 3 run particle minecraft:small_flame ~ ~0.2 ~ 0.5 0 0.5 0.01 1 force @a[distance=..160]
