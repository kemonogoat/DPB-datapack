# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:bilinear/ball/bounce (as crema, at crema) rebote en un borde: destello + sonido
particle minecraft:end_rod ~ ~ ~ 0.4 0.4 0.4 0.2 18 force
particle minecraft:dust{color:[0.0,0.898,1.0],scale:1.1} ~ ~ ~ 0.6 0.6 0.6 0 12 force
particle minecraft:dust{color:[0.0,0.898,1.0],scale:1.0} ~ ~ ~ 0.6 0.6 0.6 0 10 force
execute if score #sndcd ender_bil matches 0 run playsound minecraft:block.conduit.attack.target master @a ~ ~ ~ 1.2 1.6
execute if score #sndcd ender_bil matches 0 run playsound minecraft:block.sculk_sensor.clicking master @a ~ ~ ~ 1.2 1.4
scoreboard players set #sndcd ender_bil 3
