# Ultimate v184: cada segundo: pone las 4 perlas si se puede invocar al dragon (sin dragon, sin Set of Fools, isla hecha, alguien cerca) y las quita si no / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_pearls
scoreboard players set $pc dke.si 0
# DPB mod 1.0.4: el dragon de vanilla (sin pelea empezada) se quita para que salgan las perlas
execute unless score $p1s dke.compat matches 1.. unless score $go dke.si matches 1 if entity @e[type=minecraft:ender_dragon,tag=!dke.started,limit=1] unless entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run dpbhook nofight
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run function dke:si/pl_off
execute if score $p1s dke.compat matches 1.. run return run function dke:si/pl_off
execute unless score $init dke.isl matches 4 run return 0
# DPB mod 1.0.2g: tras matar al dragon de verdad ($dead 1) no vuelven las perlas: se revive con 4 cristales del End en esos mismos sitios (si/cr_chk)
execute if score $dead dke.si matches 1 run return run function dke:si/cr_chk
execute if entity @e[type=minecraft:item_display,tag=dke.si.pl,limit=1] run return 0
execute in minecraft:the_end unless loaded 0 64 0 run return 0
execute in minecraft:the_end unless entity @a[x=0,y=64,z=0,distance=..160,gamemode=!spectator,limit=1] run return 0
function dke:si/pl_spawn
