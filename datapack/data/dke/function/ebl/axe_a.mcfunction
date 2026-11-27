# v230: hacha 3D (Great_axe.bbmodel, CMD 4210061) LEVANTADA, de pie en el plano E-O e inclinada 12 grados. Una sola vez (antes se dibujaba con particulas cada 2 ticks). Ejecutor: marcador en C.
summon minecraft:item_display ~-1.43 ~5.22 ~0.00 {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:[7.07628,-4.59539,0.0,0.0,4.59539,7.07628,0.0,0.0,0.0,0.0,8.4375,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,Tags:["dke.ebl.d","dke.ebl.axa"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] dke.eblL 45
tag @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] add dke.ebl.di
