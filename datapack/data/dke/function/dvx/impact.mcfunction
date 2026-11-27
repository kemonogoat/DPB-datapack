# Ultimate v112: rayo de luz que baja sobre el impacto (end_gateway temporal, dvx/gw_start). Forzar: /function dke:force/dive_combo
# Ultimate v111: +5 bloques que caen cerca del centro (deb_near) y onda de impacto animada (marcador dke.dvsw, dvx/waves). Ejecutor: dragon/senuelo en el impacto. Forzar: /function dke:force/dive_combo
# Ultimate v109: ahora 14 bloques de end stone grandes con brillo rosa. Ejecutor: dragon/senuelo en el impacto. Forzar: /function dke:force/dive_combo
# Ultimate v108: impacto de cada dive del combo (dragon y senuelos): flash, anillo de end_rod y humo hacia fuera, trozos de end stone, fx.dive.slam (junto al explode y sb9 originales) y 6 bloques de end stone que saltan. Ejecutor: dragon/senuelo en el impacto (llamado desde true_ending:boss/dive/hit). Forzar: /function dke:force/dive_combo
execute positioned over motion_blocking run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.000 0 1.000 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.259 0 0.966 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.500 0 0.866 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.707 0 0.707 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.866 0 0.500 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.966 0 0.259 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 1.000 0 0.000 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.966 0 -0.259 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.866 0 -0.500 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.707 0 -0.707 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.500 0 -0.866 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.259 0 -0.966 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ 0.000 0 -1.000 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.259 0 -0.966 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.500 0 -0.866 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.707 0 -0.707 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.866 0 -0.500 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.966 0 -0.259 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -1.000 0 -0.000 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.966 0 0.259 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.866 0 0.500 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.707 0 0.707 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.500 0 0.866 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:end_rod ~ ~0.3 ~ -0.259 0 0.966 1.2 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.259 0.05 0.966 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.707 0.05 0.707 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.966 0.05 0.259 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.966 0.05 -0.259 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.707 0.05 -0.707 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 0.259 0.05 -0.966 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.259 0.05 -0.966 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.707 0.05 -0.707 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.966 0.05 -0.259 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.966 0.05 0.259 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.707 0.05 0.707 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ -0.259 0.05 0.966 0.3 0 force @a[distance=..128]
execute positioned over motion_blocking run particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.5 ~ 2.5 0.3 2.5 1 50 force @a[distance=..96]
playsound dke:fx.dive.slam hostile @a[distance=..128] ~ ~ ~ 5 1
# bloques de end stone que salen volando (14) y prenden magic fire al caer (dvx/items)
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb
execute positioned over motion_blocking run function dke:dvx/deb_near
execute positioned over motion_blocking run function dke:dvx/deb_near
execute positioned over motion_blocking run function dke:dvx/deb_near
execute positioned over motion_blocking run function dke:dvx/deb_near
execute positioned over motion_blocking run function dke:dvx/deb_near
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n
execute positioned over motion_blocking run function dke:dvx/gw_start
