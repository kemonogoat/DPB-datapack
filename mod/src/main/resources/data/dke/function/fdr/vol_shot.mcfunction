# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: el volcan escupe una carga magica (item_display dke.fdr.mc) hacia arriba / ejecutor: marcador dke.fdr.v / forzar: /function dke:force/furious_drill
summon minecraft:item_display ~ ~4.5 ~ {Tags:["dke.fdr.mc"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,brightness:{sky:15,block:15},Glowing:1b,glow_color_override:11141375,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.5f,2.5f,2.5f]},Rotation:[0f,0f]}
scoreboard players set @e[type=minecraft:item_display,tag=dke.fdr.mc,distance=..5] dke.sdi 0
dpbvfx puff flame ~ ~4.2 ~ 0.4 0.2 0.4 0 12 1.4 FF5A00
dpbvfx puff soul ~ ~4.5 ~ 0.2 1 0.2 0.15 30 1 3FD0FF
dpbvfx puff boom ~ ~4.5 ~ 0 0 0 0 1 1 FFD0A0
playsound minecraft:entity.blaze.shoot hostile @a[distance=..96] ~ ~ ~ 3 0.5
playsound minecraft:item.firecharge.use hostile @a[distance=..96] ~ ~ ~ 2 0.6
