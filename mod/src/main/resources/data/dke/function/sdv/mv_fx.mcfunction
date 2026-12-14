# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# Ultimate v118: rayo animado sobre cada "beacon" del SUPER DIVE: columna de dust que late y sube, y chispas. Ejecutor: beacon (item_display dke.sdv.mv). Forzar: /function dke:force/triple_dive (o super_dive)
scoreboard players operation $bq dke.sq = @s dke.hzang
scoreboard players set $6 dke.sq 6
scoreboard players operation $bq dke.sq %= $6 dke.sq
$particle minecraft:dust{color:$(rc),scale:1.8} ~ ~1 ~ 0.15 0.6 0.15 0 3 force @a[distance=..128]
$execute if score $bq dke.sq matches 0 run particle minecraft:dust{color:$(tc),scale:2.6} ~ ~3 ~ 0.1 2.5 0.1 0 10 force @a[distance=..128]
execute if score $bq dke.sq matches 3 run particle minecraft:end_rod ~ ~0.5 ~ 0 1 0 0.35 0 force @a[distance=..128]
