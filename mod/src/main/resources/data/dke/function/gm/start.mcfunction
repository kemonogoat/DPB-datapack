# DPB mod 1.0.69: ATAQUE GHASTMINE | Prime (fase 3) | id 14
# DPB mod 1.0.69: ATAQUE que hace: deja un rastro de 3 ghasts (uno cada 3 s) que viven por su cuenta / ejecutor: dragon / forzar: /dpb attack ghastmine
# GHASTMINE (v195). Ejecutor: dragon. Deja un rastro de 3 ghasts (30 HP) = 1 cada 3 s (ticks 1, 61, 121). Los ghasts viven por su cuenta (gm/g); el ataque (cooldown) termina al soltar el tercero.
execute if score $gta dke.gm matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add dke.gm.mark
scoreboard players set $gta dke.gm 1
