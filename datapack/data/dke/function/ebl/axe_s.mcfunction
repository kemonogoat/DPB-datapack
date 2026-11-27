# v230: hacha 3D CLAVADA en el suelo (mango hacia el este, cabeza hundida ~1 bloque). Una sola vez en el impacto. Ejecutor: marcador en C.
summon minecraft:item_display ~3.75 ~4.74 ~0.00 {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:[-7.36529,-4.11632,0.0,0.0,4.11632,-7.36529,0.0,0.0,0.0,0.0,8.4375,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,Tags:["dke.ebl.d","dke.ebl.axs"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] dke.eblL 150
tag @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.di] add dke.ebl.di
