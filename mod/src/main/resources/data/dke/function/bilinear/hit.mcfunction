# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:bilinear/hit (as player) 10 corazones, tipo magic = ignora armadura; 2 s de respiro por jugador
damage @s 20 minecraft:magic
scoreboard players set @s ender_bil_imm 40
particle minecraft:end_rod ~ ~1 ~ 0.3 0.7 0.3 0.25 40
particle minecraft:dust{color:[0.0,0.898,1.0],scale:0.9} ~ ~1 ~ 0.5 0.8 0.5 0 30
playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1.5 1.6
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1 1.2
