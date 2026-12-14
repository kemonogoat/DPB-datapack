# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v198: a20: una bala de shulker con objetivo = jugador al azar y dueno = dragon (no le pega al dragon) / ejecutor: dragon, posicion de la bala / forzar: /function dke:force/cp/a20
summon minecraft:shulker_bullet ~ ~ ~ {Tags:["dke.cpn","dke.cpnsb","dke.cpnn"]}
data modify entity @e[type=minecraft:shulker_bullet,tag=dke.cpnn,limit=1] Owner set from entity @s UUID
data modify entity @e[type=minecraft:shulker_bullet,tag=dke.cpnn,limit=1] Target set from entity @r[gamemode=!spectator,gamemode=!creative,predicate=dke:dragon_lair] UUID
tag @e[type=minecraft:shulker_bullet,tag=dke.cpnn] remove dke.cpnn
particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.08 12 force @a[distance=..96]
particle minecraft:dust{color:[0.467,1.0,0.902],scale:1.4} ~ ~ ~ 0.4 0.4 0.4 0 8 force @a[distance=..96]
# DPB mod 1.0: circulo pixelado color warden en el suelo bajo cada bala / ejecutor: dragon, posicion de la bala / forzar: /function dke:force/cp/a20
execute positioned over motion_blocking run dpbvfx zone ~ ~ ~ 1.4 1fc8c0 20
