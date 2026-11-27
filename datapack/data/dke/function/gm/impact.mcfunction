execute unless score $hcb dke.hc matches 2..3 run particle explosion ~ ~0.5 ~ 1 0.3 1 0 2 force @a[distance=..200]
execute unless score $hcb dke.hc matches 2..3 run particle end_rod ~ ~1 ~ 0.5 1.5 0.5 0.1 6 force @a[distance=..200]
execute positioned ~ ~-1 ~ as @a[gamemode=!spectator,distance=..4.5] at @s run function dke:gm/hit
