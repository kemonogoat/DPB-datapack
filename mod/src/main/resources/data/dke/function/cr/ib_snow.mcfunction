# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v234: nevada suave debajo del ice breeze: cada segundo renueva el emisor del mod (snowfall, 30 ticks) / ejecutor: ice breeze / forzar: /function dke:force/crystal_raid_mob_v {v:1}
scoreboard players set $20 dke.cr 20
execute store result score $g dke.cr run time query gametime
scoreboard players operation $g dke.cr %= $20 dke.cr
execute if score $g dke.cr matches 0 run function dke:dv/c {c:"snowfall @s 30"}
