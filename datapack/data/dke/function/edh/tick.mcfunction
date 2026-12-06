# Ultimate v211: EYE DASH: tick global: ojo, ruedas y fin del ataque; se limpia si no hay dragon en Prime / ejecutor: servidor (compat/phase_tick) / forzar: /function dke:force/eye_dash
execute if score $eha dke.edh matches 1.. run scoreboard players remove $eha dke.edh 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:edh/clean
execute as @e[type=minecraft:item_display,tag=dke.edh.e,tag=!dke.edh.ef] at @s run function dke:edh/e_tick
execute as @e[type=minecraft:marker,tag=dke.edh.w] at @s run function dke:edh/w_tick
execute unless entity @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] unless entity @e[type=minecraft:marker,tag=dke.edh.w,limit=1] run function dke:edh/clean
