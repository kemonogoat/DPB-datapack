# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# tiempo agotado: arranca la secuencia (25 caidas de ender grid, ritmo normal sin pausa extra)
# Ultimate v122: explosion de transicion. Forzar: /function dke:force/furious_hypercharge
execute as @e[tag=dke.hce,limit=1] at @s run function dke:hc/go_fx
execute as @e[tag=dke.hce] at @s run function dke:hc/rm_e
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 5 0.6
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.roar hostile @s ~ ~ ~ 5 0.7
scoreboard players set $hcb dke.hc 2
scoreboard players set $hcbz dke.hc 1
tag @a remove dke.hct
scoreboard players set $hcl dke.hc 0
scoreboard players set $hcn dke.hc 0
scoreboard players set $hcd dke.hc 20
scoreboard players set $hcff dke.hc 0
scoreboard players set $hcdv dke.hc 0
scoreboard players set $hcg dke.hc 1
function dke:grid/init
scoreboard players operation $hcw dke.hc = #waves ender_grid
scoreboard players set #waves ender_grid 30
scoreboard players set #hc ender_grid 1
function dke:grid/start
