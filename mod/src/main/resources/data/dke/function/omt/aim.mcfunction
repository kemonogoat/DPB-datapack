# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ejecutor: tridente en el aire sobre el dragon (no lo sigue), en su posicion. 30 ticks apuntando al jugador mas cercano y sale
scoreboard players add @s dke.omt 1
execute unless entity @s[tag=dke.omt.cs] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet
# v253 Corona Shotgun: solo el tridente de arriba del centro (id 2) apunta al jugador; v253b: el de abajo del centro copia su rotacion y los de los lados (1,4 a -30 grados de yaw, 3,6 a +30) salen en abanico
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=5}] rotated as @n[type=minecraft:item_display,tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ ~ ~
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=1}] rotated as @n[type=minecraft:item_display,tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ ~-30 ~
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=4}] rotated as @n[type=minecraft:item_display,tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ ~-30 ~
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=3}] rotated as @n[type=minecraft:item_display,tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ ~30 ~
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=6}] rotated as @n[type=minecraft:item_display,tag=dke.omt.cs,scores={dke.omc=2}] run tp @s ~ ~ ~ ~30 ~
execute if score $m2 dke.omt matches 0 run function dke:omt/draw
execute if score @s dke.omt matches 30.. run function dke:omt/launch
