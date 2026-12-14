# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# Ultimate v122: efectos de FURIOUS DIVE: estela roja de los dragones espejo, anillo rojo bajo cada ojo objetivo y pulso de los faros. Ejecutor: global (desde p2/fd_tick). Forzar: /function dke:force/furious_dive
scoreboard players operation $fq dke.sq = $fd dke.sq
scoreboard players set $4 dke.sq 4
scoreboard players operation $fq dke.sq %= $4 dke.sq
execute as @e[type=minecraft:ender_dragon,tag=dke.fd] at @s run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.5} ~ ~1 ~ 1.5 0.8 1.5 0 6 force @a[distance=..160]
execute as @e[type=minecraft:ender_dragon,tag=dke.fd] at @s run particle minecraft:flame ~ ~1 ~ 1.2 0.6 1.2 0.02 3 force @a[distance=..160]
execute if score $fq dke.sq matches 0 as @e[type=minecraft:item_display,tag=dke.fdeye] at @s positioned over motion_blocking run function dke:vfx/gr_5 {c:"[1.0,0.1,0.1]",s:1.6}
execute if score $fq dke.sq matches 2 as @e[type=minecraft:item_display,tag=dke.fdeye] at @s positioned over motion_blocking run function dke:vfx/gr_3 {c:"[1.0,0.55,0.1]",s:1.3}
execute if score $fq dke.sq matches 0 as @e[type=minecraft:item_display,tag=dke.fdb] at @s run particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.8} ~ ~1 ~ 0.3 1.5 0.3 0 6 force @a[distance=..160]
