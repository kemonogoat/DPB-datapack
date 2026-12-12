scoreboard players set $hk dke.f1 4
scoreboard players add $hn dke.f1 1
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1t
execute positioned ~ ~1 ~ run function dke:f1/shoot_skull_d
scoreboard players operation $m3 dke.f1 = $hn dke.f1
scoreboard players operation $m3 dke.f1 %= $10 dke.f1
execute if score $m3 dke.f1 matches 0 run function dke:f1/d_shotgun
function dke:f1/untag
