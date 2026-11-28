# Ultimate v152: espada del tajo que aparece pequena (15 %) y crece girando 10 ticks hasta el corte (fotogramas ebl/sg_r_1..9 via ebl/sg_tick); la borra la espada real (sword_r) o blk_*. Ejecutor: marcador C (o jugador del tajo sorpresa) en ~ ~1 ~. Forzar: /function dke:force/ender_blade
summon minecraft:item_display ~-3.18 ~ ~-3.23 {item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",transformation:[0.86673,0.18412,0.0,0.0,0.0,0.0,0.88565,0.0,0.18412,-0.86673,0.0,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:1,Tags:["dke.ebl.d","dke.ebl.di","dke.ebl.sg","dke.ebl.sgr","dke.ebl.sgn"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.sgn] dke.eblL 13
tag @e[type=minecraft:item_display,tag=dke.ebl.sgn] remove dke.ebl.sgn
playsound minecraft:item.trident.riptide_1 hostile @a[distance=..32] ~-3.18 ~ ~-3.23 1.2 1.6
