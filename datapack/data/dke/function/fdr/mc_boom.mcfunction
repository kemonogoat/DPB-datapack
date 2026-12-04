# Ultimate v200: explosion de la carga: golpe 7 (f1/cph) en 4x4 y magic fire en 4x4 (fdr/mc_fire), sin romper bloques / ejecutor: item_display dke.fdr.mc / forzar: /function dke:force/furious_drill
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:soul_fire_flame ~ ~ ~ 1.5 0.6 1.5 0.05 90 force @a[distance=..160]
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.0} ~ ~ ~ 1.5 0.6 1.5 0 50 force @a[distance=..160]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.7
playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute positioned ~-2 ~-2 ~-2 as @a[gamemode=!spectator,dx=3,dy=4,dz=3] run function dke:f1/cph {d:7}
function dke:vfx/burst {r:2,c:"[0.6,0.1,0.9]"}
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.em"]}
execute positioned over motion_blocking run kill @e[type=minecraft:marker,tag=dke.lng.mk,distance=..6,limit=1,sort=nearest]
function dke:fdr/mc_fire
kill @s
