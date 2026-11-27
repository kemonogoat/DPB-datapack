# ender_attacks:bilinear/tick   (as server, in the_end)
scoreboard players remove @a[scores={ender_bil_imm=1..}] ender_bil_imm 1
execute as @a at @s run function ender_attacks:bilinear/sound
execute as @e[type=minecraft:marker,tag=bl_core,limit=1] at @s run function ender_attacks:bilinear/step
