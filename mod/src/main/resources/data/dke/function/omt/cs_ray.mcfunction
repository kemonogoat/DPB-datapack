# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# recta de 1 bloque por paso hasta el extremo con id $id (max 100). Blanco / azul
scoreboard players add $n dke.omt 1
# DPB mod 1.0.4: el cable son mini rayos de neon del mod (boltline, un tramo por bloque, se renueva cada 6 ticks) en vez de particulas / forzar: /function dke:force/omnitrident
# DPB mod 1.0.33: cables oro (fila) y azul (columna), colores complementarios en vez de blanco/azul. Ejecutor: marcador de cable. Forzar: /dpb attack corona_shotgun
execute if score $pr dke.omt matches 1 if entity @s[tag=dke.omt.cw] run dpbvfx boltline ~ ~ ~ ^ ^ ^1 FFC23D 7
execute if score $pr dke.omt matches 1 if entity @s[tag=dke.omt.cbl] run dpbvfx boltline ~ ~ ~ ^ ^ ^1 3D6BFF 7
execute if score $lethal dke.omt matches 1 as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.omt matches 1.. run function dke:omt/zap
execute as @e[type=minecraft:marker,tag=dke.omt.cpt,distance=..0.9] if score @s dke.omc = $id dke.omt run return 0
execute unless score $n dke.omt matches 100.. positioned ^ ^ ^1 run function dke:omt/cs_ray
