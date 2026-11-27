# ender_attacks:trilinear/tick   (as server, in the_end)
scoreboard players remove @a[scores={ender_tri_imm=1..}] ender_tri_imm 1
scoreboard players remove @a[scores={ender_tri_push=1..}] ender_tri_push 1
execute as @a at @s run function ender_attacks:trilinear/sound
execute as @e[type=minecraft:marker,tag=tl_core,limit=1] at @s run function ender_attacks:trilinear/step
