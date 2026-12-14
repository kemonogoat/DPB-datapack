# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v152: borra la espada que crecia girando (dke.ebl.sg) al aparecer la espada del corte. Ejecutor: marcador C o jugador en ~ ~1 ~. Forzar: /function dke:force/ender_blade
# v230: espada 3D (ender_sword.bbmodel, CMD 4210060) del tajo IZQUIERDO, plana en horizontal. Ejecutor: marcador/jugador en C+1 (positioned ~ ~1 ~). Vive 10 ticks (dke:ebl/dtick la mata).
kill @e[type=minecraft:item_display,tag=dke.ebl.sg,distance=..10]
summon minecraft:item_display ~3.18 ~ ~-3.23 {item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",transformation:[-1.22745,-5.7782,0.0,0.0,0.0,0.0,5.90434,0.0,-5.7782,1.22745,0.0,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,Tags:["dke.ebl.d","dke.ebl.sw"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] dke.eblL 10
tag @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] add dke.ebl.di
