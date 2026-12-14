# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
scoreboard players operation $k dke.tt = @s dke.tt
execute as @e[type=minecraft:item_display,tag=dke.tt.t] if score @s dke.tt = $k dke.tt at @s run playsound dke:omt.electric hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
