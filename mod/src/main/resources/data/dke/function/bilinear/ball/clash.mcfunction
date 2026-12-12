# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:bilinear/ball/clash (as crema, at crema) choque entre dos cremas: destello grande + sonido
particle minecraft:end_rod ~ ~ ~ 0.6 0.6 0.6 0.35 40 force
particle minecraft:dust{color:[0.0,0.898,1.0],scale:1.0} ~ ~ ~ 0.8 0.8 0.8 0 30 force
particle minecraft:dust{color:[0.0,0.898,1.0],scale:0.9} ~ ~ ~ 0.8 0.8 0.8 0 20 force
execute if score #sndcd ender_bil matches 0 run playsound minecraft:item.trident.thunder master @a ~ ~ ~ 1.5 1.3
execute if score #sndcd ender_bil matches 0 run playsound minecraft:block.sculk_catalyst.bloom master @a ~ ~ ~ 1.5 0.8
execute if score #sndcd ender_bil matches 0 run playsound minecraft:entity.generic.explode master @a ~ ~ ~ 0.6 1.7
scoreboard players set #sndcd ender_bil 4
