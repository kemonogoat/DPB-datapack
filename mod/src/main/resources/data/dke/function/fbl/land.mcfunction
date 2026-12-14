# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v129: la mina cae: pone una mina igual a las de Mines Blaze (dke.cr.mn, se arma a 2 s, explota al tocarla, dura 30 s). Ejecutor: item_display dke.fbl.m. Forzar: /function dke:force/furious_blast
execute positioned over motion_blocking_no_leaves positioned ~ ~0.05 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.cr.mn","dke.cr.mo","dke.fbl.nm"],glow_color_override:11141290,item:{id:"illagerinvasion:magical_fire_charge",count:1},item_display:"fixed",billboard:"fixed",teleport_duration:1,view_range:6f,brightness:{sky:7,block:7},transformation:{left_rotation:[-0.70711f,0f,0f,0.70711f],right_rotation:[0f,0f,0f,1f],scale:[2.2f,2.2f,2.2f],translation:[0f,0f,0f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.fbl.nm] dke.lst 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.fbl.nm] dke.lsh 600
tag @e[type=minecraft:item_display,tag=dke.fbl.nm] remove dke.fbl.nm
playsound minecraft:block.piston.contract hostile @a[distance=..40] ~ ~ ~ 1 1.4
# DPB mod 1.0.23: la mina cae (VFX flash + sparks). Forzar: /dpb attack furious_blast
dpbvfx flash ~ ~0.3 ~ FFA62E 1.6 5
dpbvfx sparks ~ ~0.3 ~ F29E2C 10 0.35 12
kill @s
