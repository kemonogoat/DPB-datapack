execute unless score $hcb dke.hc matches 2..3 run particle explosion ~ ~0.5 ~ 1 0.3 1 0 2 force @a[distance=..200]
execute unless score $hcb dke.hc matches 2..3 run particle end_rod ~ ~1 ~ 0.5 1.5 0.5 0.1 6 force @a[distance=..200]
# Ultimate v119: explosion con anillo de color (radio 4,5) y humo de colores. Forzar: /function dke:force/ghastmine
execute unless score $hcb dke.hc matches 2..3 positioned over motion_blocking run function dke:gm/impact_fx
execute positioned ~ ~-1 ~ as @a[gamemode=!spectator,distance=..4.5] at @s run function dke:gm/hit
