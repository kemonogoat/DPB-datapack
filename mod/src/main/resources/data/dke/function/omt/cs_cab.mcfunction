# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# los 6 clavados: puntos extremos (cola) y 7 cables al instante. Blancos (fila): 1-2, 2-3, 4-5, 5-6. Azules (columna): 1-4, 2-5, 3-6
scoreboard players set $ph dke.omt 5
scoreboard players set $et dke.omt 0
execute as @e[type=minecraft:item_display,tag=dke.omt.cs,tag=dke.omt.st] at @s positioned ^ ^ ^-2.4 run function dke:omt/cs_pt
scoreboard players set $cc dke.omt 1
scoreboard players set $ca dke.omt 1
scoreboard players set $cb dke.omt 2
function dke:omt/cs_mk
scoreboard players set $ca dke.omt 2
scoreboard players set $cb dke.omt 3
function dke:omt/cs_mk
scoreboard players set $ca dke.omt 4
scoreboard players set $cb dke.omt 5
function dke:omt/cs_mk
scoreboard players set $ca dke.omt 5
scoreboard players set $cb dke.omt 6
function dke:omt/cs_mk
scoreboard players set $cc dke.omt 2
scoreboard players set $ca dke.omt 1
scoreboard players set $cb dke.omt 4
function dke:omt/cs_mk
scoreboard players set $ca dke.omt 2
scoreboard players set $cb dke.omt 5
function dke:omt/cs_mk
scoreboard players set $ca dke.omt 3
scoreboard players set $cb dke.omt 6
function dke:omt/cs_mk
