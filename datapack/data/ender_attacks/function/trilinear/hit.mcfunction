# ender_attacks:trilinear/hit (as player) 10 corazones, tipo magic = ignora armadura; 2 s de respiro por jugador
damage @s 20 minecraft:magic
scoreboard players set @s ender_tri_imm 40
particle minecraft:end_rod ~ ~1 ~ 0.3 0.7 0.3 0.25 40
particle minecraft:dust{color:[0.65,0.2,1.0],scale:0.9} ~ ~1 ~ 0.5 0.8 0.5 0 30
playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1.5 1.6
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1 1.2
