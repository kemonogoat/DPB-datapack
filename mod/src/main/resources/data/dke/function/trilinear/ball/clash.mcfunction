# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:trilinear/ball/clash (as crema, at crema) choque entre dos cremas: destello grande + sonido
particle minecraft:end_rod ~ ~ ~ 0.7 0.7 0.7 0.35 40 force
particle minecraft:dust{color:[1.0,0.882,0.302],scale:1.0} ~ ~ ~ 0.9 0.9 0.9 0 30 force
particle minecraft:dust{color:[1.0,0.882,0.302],scale:0.9} ~ ~ ~ 0.9 0.9 0.9 0 20 force
execute if score #sndcd ender_tri matches 0 run playsound minecraft:item.trident.thunder master @a ~ ~ ~ 1.5 1.3
execute if score #sndcd ender_tri matches 0 run playsound minecraft:block.sculk_catalyst.bloom master @a ~ ~ ~ 1.5 0.8
execute if score #sndcd ender_tri matches 0 run playsound minecraft:entity.generic.explode master @a ~ ~ ~ 0.6 1.7
scoreboard players set #sndcd ender_tri 4
