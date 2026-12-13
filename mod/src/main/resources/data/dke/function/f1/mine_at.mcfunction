# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/mine
summon minecraft:item_display ~ ~ ~ {Tags:[dke.entity,dke.landmine,dke.ticking,dke.requires_dragon,smithed.entity,smithed.strict],item:{id:"minecraft:fire_charge",count:1},teleport_duration:1,transformation:{translation:[0f,0.05f,0f],left_rotation:[-0.70711f,0f,0f,0.70711f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]},Glowing:1b,glow_color_override:10561803}
