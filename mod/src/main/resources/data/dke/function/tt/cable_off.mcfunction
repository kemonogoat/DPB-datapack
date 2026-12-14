# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
scoreboard players operation $k dke.tt = @s dke.tt
execute as @e[type=minecraft:item_display,tag=dke.tt.t] if score @s dke.tt = $k dke.tt at @s run particle minecraft:poof ^ ^ ^-1.2 0.3 0.3 0.8 0.05 25 force @a[distance=..96]
execute as @e[type=minecraft:item_display,tag=dke.tt.t] if score @s dke.tt = $k dke.tt run kill @s
execute as @e[type=minecraft:marker,tag=dke.tt.s] if score @s dke.tt = $k dke.tt run kill @s
kill @s
