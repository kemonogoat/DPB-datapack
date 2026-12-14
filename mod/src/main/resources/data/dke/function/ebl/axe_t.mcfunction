# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v152: crea el hacha lanzada (dke.ebl.ath) aqui, mirando al marcador dke.ebl.tg, y guarda su salida (dke.ebsx/sy/sz) y el id dke.ebl. Ejecutor: marcador C, en el punto de salida. Forzar: /function dke:force/ender_blade
summon minecraft:item_display ~ ~ ~ {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,0f,0f]},brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:1,Tags:["dke.ebl.d","dke.ebl.di","dke.ebl.axa","dke.ebl.ath","dke.ebl.atn"]}
execute as @e[type=minecraft:item_display,tag=dke.ebl.atn] at @s facing entity @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] feet run tp @s ~ ~ ~ ~ 0
scoreboard players operation @e[type=minecraft:item_display,tag=dke.ebl.atn] dke.ebl = @s dke.ebl
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.atn] dke.eblL 45
execute as @e[type=minecraft:item_display,tag=dke.ebl.atn] store result score @s dke.ebsx run data get entity @s Pos[0] 1000
execute as @e[type=minecraft:item_display,tag=dke.ebl.atn] store result score @s dke.ebsy run dpbhook dget y 1000
execute as @e[type=minecraft:item_display,tag=dke.ebl.atn] store result score @s dke.ebsz run data get entity @s Pos[2] 1000
tag @e[type=minecraft:item_display,tag=dke.ebl.atn] remove dke.ebl.atn
playsound minecraft:item.trident.throw hostile @a[distance=..128] ~ ~ ~ 4 0.5
playsound minecraft:entity.ender_dragon.flap hostile @a[distance=..128] ~ ~ ~ 4 0.7
dpbvfx shape portal 1 0 00E5FF 0,0,0,1,1,1,0.2,60
