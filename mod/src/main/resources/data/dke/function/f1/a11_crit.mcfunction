# DPB mod 1.0.69: parte de TOWER BEACONS (Chaos Prison)
# t101-110: las 3 filas se sustituyen por particulas de critico (cada 2 ticks)
scoreboard players operation $m2 dke.f1 = $t dke.f1
scoreboard players operation $m2 dke.f1 %= $2 dke.f1
execute if score $m2 dke.f1 matches 1 as @e[type=minecraft:marker,tag=dke.f1bpos] at @s positioned ~ ~1 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet run function dke:f1/crit_go
