# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# marca del disparo anterior (origen po -> marca pm, +$pext bloques): bordes blancos, hasta que se dispare el siguiente
scoreboard players set $mode dke.sk 0
scoreboard players set $sn dke.sk 0
scoreboard players set $past dke.sk 0
scoreboard players set $sx dke.sk 0
scoreboard players operation $ext dke.sk = $pext dke.sk
tag @e[type=minecraft:marker,tag=dke.sk.pm] add dke.sk.rm
execute at @e[type=minecraft:marker,tag=dke.sk.po,limit=1] facing entity @e[type=minecraft:marker,tag=dke.sk.pm,limit=1] feet run function dke:sk/ray
kill @e[type=minecraft:marker,tag=dke.sk.e]
tag @e[type=minecraft:marker,tag=dke.sk.pm] remove dke.sk.rm
