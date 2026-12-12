# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:trilinear/ball/bounce (as crema, at crema) rebote en una cara: destello + sonido
particle minecraft:end_rod ~ ~ ~ 0.5 0.5 0.5 0.25 20 force
particle minecraft:dust{color:[1.0,0.882,0.302],scale:1.1} ~ ~ ~ 0.8 0.8 0.8 0 14 force
particle minecraft:dust{color:[1.0,0.882,0.302],scale:1.0} ~ ~ ~ 0.8 0.8 0.8 0 12 force
execute if score #sndcd ender_tri matches 0 run playsound minecraft:block.conduit.attack.target master @a ~ ~ ~ 1.2 1.6
execute if score #sndcd ender_tri matches 0 run playsound minecraft:block.sculk_sensor.clicking master @a ~ ~ ~ 1.2 1.4
scoreboard players set #sndcd ender_tri 3
