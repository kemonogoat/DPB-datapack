# Ultimate v210: REGENERACION DEL TERRENO: el marcador sigue a su cristal; si el cristal ya no esta (exploto), deja una zona a regenerar de radio 8 / ejecutor: marcador dke.rgc / forzar: romper un cristal en Chaos Prison o Prime
scoreboard players operation $c dke.rg = @s dke.rgid
execute as @e[type=minecraft:end_crystal,tag=dke.rgk] if score @s dke.rgid = $c dke.rg run tag @s add dke.rgf
execute unless entity @e[type=minecraft:end_crystal,tag=dke.rgf,limit=1] run return run function dke:rg/c_gone
tp @s @e[type=minecraft:end_crystal,tag=dke.rgf,limit=1]
tag @e[type=minecraft:end_crystal,tag=dke.rgf] remove dke.rgf
