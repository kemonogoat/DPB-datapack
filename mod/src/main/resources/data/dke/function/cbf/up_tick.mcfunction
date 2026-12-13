# Ultimate v220: fireshot vertical: sube; golpea a un jugador a 1,3 bloques del pecho; desaparece a los 26 ticks / ejecutor: item_display dke.cbf.up / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
tp @s ~ ~1.5 ~
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..1.3] run return run function dke:cbf/up_hit
execute if score @s dke.cbf matches 26.. run kill @s
