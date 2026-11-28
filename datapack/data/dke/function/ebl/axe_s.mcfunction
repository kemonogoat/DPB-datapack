# Ultimate v148: el hacha clavada ya no es dke.ebl.d: es dke.ebq (QTE: brillo negro/rojo, acercarse y pulsar W; ebl/q_axe), vive 7 s si nadie la usa. Ejecutor: marcador en C. Forzar: /function dke:force/ender_blade
# v230: hacha 3D CLAVADA en el suelo (mango hacia el este, cabeza hundida ~1 bloque). Una sola vez en el impacto. Ejecutor: marcador en C.
summon minecraft:item_display ~3.75 ~4.74 ~0.00 {item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:custom_model_data":4210061}},item_display:"fixed",transformation:[-7.36529,-4.11632,0.0,0.0,4.11632,-7.36529,0.0,0.0,0.0,0.0,8.4375,0.0,0.0,0.0,0.0,1.0],brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,Tags:["dke.ebl.axs","dke.ebq","dke.ebqx","dke.ebq.new"]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebq.new] dke.ebx 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.ebq.new] dke.ebqi 0
tag @e[type=minecraft:item_display,tag=dke.ebq.new] remove dke.ebq.new
