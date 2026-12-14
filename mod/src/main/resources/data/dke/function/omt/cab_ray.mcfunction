# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFC23D, blanco -> 3D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
scoreboard players add $n dke.omt 1
# cable = una linea de particulas wax_off (no caen), 1 por bloque, solo en los ticks de renovacion ($pr=1)
# DPB mod 1.0.4: el cable son mini rayos de neon del mod (boltline, un tramo por bloque, se renueva cada 6 ticks) en vez de particulas / forzar: /function dke:force/omnitrident
execute if score $pr dke.omt matches 1 run dpbvfx boltline ~ ~0.3 ~ ^ ^0.3 ^1 ffc23d 7
# danio: 6 (dke:cable) cada 10 ticks por jugador (cooldown en su score dke.omt), una vez por jugador y tick
execute if score $lethal dke.omt matches 1 as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.omt matches 1.. run function dke:omt/zap
# llegada: el extremo del dorado esta en horizontal (cualquier altura)
execute positioned ~-1.2 -64 ~-1.2 if entity @e[type=minecraft:marker,tag=dke.omt.gt,dx=2.4,dy=400,dz=2.4,limit=1] run return 0
execute unless score $n dke.omt matches 200.. positioned ^ ^ ^1 positioned over motion_blocking run function dke:omt/cab_ray
