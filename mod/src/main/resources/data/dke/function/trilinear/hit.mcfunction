# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:trilinear/hit (as player) 10 corazones, tipo magic = ignora armadura; 2 s de respiro por jugador
damage @s 20 minecraft:magic
scoreboard players set @s ender_tri_imm 40
particle minecraft:end_rod ~ ~1 ~ 0.3 0.7 0.3 0.25 40
particle minecraft:dust{color:[1.0,0.882,0.302],scale:0.9} ~ ~1 ~ 0.5 0.8 0.5 0 30
playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1.5 1.6
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1 1.2
