# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# v94: ejecutor posicionado en el suelo bajo la figura. El haz mide 145 y llega de y-24 a y+121, asi toca el suelo y cubre la figura
summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrv.bc"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
# v361: FURIOUS VIRTUE-V: 3 beacons en el mismo lugar
execute if score $fvv dke.vrt matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrv.bc"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if score $fvv dke.vrt matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrv.bc"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
# DPB mod 1.0: el beacon ya no se ve (escala 0, sigue marcando la zona): haz de luz muy brillante del mod que lo sigue y sacude la camara a quien este cerca; rayo de neon al aparecer / ejecutor: suelo bajo la figura / forzar: /function dke:force/virtue_v
dpbvfx lightbeam @e[type=minecraft:item_display,tag=dke.vrv.bc,distance=..1,limit=1] 3dff6e 0.9 24 121 400
function dke:compat/neon_bolt
