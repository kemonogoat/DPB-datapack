# DPB mod 1.0.69: parte de SNIPER TOWER (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: global, posicionado sobre la cima de la torre. $cvr: 0 fuego (blaze) / 1 hielo (breeze). Mismo estado inicial que el de Crystal Raid (cr/hit_raid) y objetivo = jugador elegido (dke.stw.t)
execute if score $cvr dke.cr matches 0 run summon minecraft:blaze ~ ~0.1 ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.st","dke.stw.new"]}
execute if score $cvr dke.cr matches 1 run summon minecraft:breeze ~ ~0.1 ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.st","dke.stw.new"]}
scoreboard players set $stf dke.stw 1
scoreboard players operation @e[tag=dke.stw.new] dke.crp = @a[tag=dke.stw.t,limit=1] dke.pid
scoreboard players set @e[tag=dke.stw.new] dke.crt 0
scoreboard players set @e[tag=dke.stw.new] dke.crs 0
scoreboard players set @e[tag=dke.stw.new] dke.crw 0
scoreboard players set @e[tag=dke.stw.new] dke.crn 0
scoreboard players set @e[tag=dke.stw.new] dke.crhit 0
scoreboard players operation @e[tag=dke.stw.new] dke.crv = $cvr dke.cr
team join dke_cr_fire @e[tag=dke.stw.new,scores={dke.crv=0}]
team join dke_cr_ice @e[tag=dke.stw.new,scores={dke.crv=1}]
tag @e[tag=dke.stw.new] remove dke.stw.new
dpbvfx puff flash ~ ~1 ~ 0 0 0 0 1 1 8B9FFF
dpbvfx shape spark 1 0 A0E8FF 0,1,0,1,1,1,0.3,30
