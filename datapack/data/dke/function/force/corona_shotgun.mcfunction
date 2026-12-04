# forzar CORONA SHOTGUN (variante de omnitrident) (v262: corta antes cualquier omnitrident/corona en curso, crea el marcador dke.omc si faltara y avisa si no hay dragon en fase 3)
scoreboard objectives add dke.omc dummy
scoreboard players set $gap dke.sq 0
execute if score $act dke.omt matches 1 run function dke:omt/end
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run tellraw @a {"text":"[DKE] No hay Ender Dragon Prime (fase 3) activo: el ataque no puede empezar.","color":"red"}
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] at @s run function dke:omt/start
scoreboard players set $cs dke.omt 1
