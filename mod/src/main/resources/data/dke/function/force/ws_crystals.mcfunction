# DPB mod 1.0.26: SALTA las torres: en Set of Fools (ya sin cristales desde 1.0.20) salta la raid; en la Chaos Prison revienta los cristales de las torres y el escudo cae solo (compat/shield_check). Antes solo buscaba cristales dke.p1c, que ya no existen / ejecutor: jugador / forzar: /dpb skip towers
# DPB mod 1.0.53: tambien con el ojo del centro fuera ($p1s 2: raid_skip lo golpea) / ejecutor: jugador / forzar: /dpb skip towers
execute if score $p1s dke.compat matches 1..2 run return run function dke:force/raid_skip
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1},limit=1] run return 0
execute in minecraft:the_end positioned 0 65 0 as @e[type=minecraft:end_crystal,distance=..160,nbt={ShowBottom:1b}] at @s run function dke:force/ws_boom
