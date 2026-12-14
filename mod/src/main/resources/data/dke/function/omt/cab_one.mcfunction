# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
execute positioned ^ ^ ^-2.4 run summon minecraft:marker ~ ~ ~ {Tags:["dke.omt","dke.omt.cb","dke.omt.cn"]}
execute as @e[type=minecraft:marker,tag=dke.omt.cn] at @s run tp @s ~ ~ ~ facing entity @n[type=minecraft:marker,tag=dke.omt.gt] feet
tag @e[type=minecraft:marker,tag=dke.omt.cn] remove dke.omt.cn
