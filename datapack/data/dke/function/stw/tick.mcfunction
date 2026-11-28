# SNIPER TOWER en curso ($sta >= 1), llamado cada tick desde p2/sched. Termina cuando el blaze/breeze ya no existe (10 disparos hechos o destruido por el jugador) o a los 60 s
scoreboard players add $stt dke.stw 1
execute if score $stt dke.stw matches 5.. unless entity @e[tag=dke.st,limit=1] run function dke:stw/end
execute if score $stt dke.stw matches 1200.. run function dke:stw/end
# Ultimate v119: efectos de la torre. Forzar: /function dke:force/sniper_tower
execute as @e[tag=dke.st,type=!minecraft:marker,type=!minecraft:item_display] at @s run function dke:stw/fx
