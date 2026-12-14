# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# explosion de creeper cargado (vanilla, encendido, fuse 0) en el breeze y aparece la magic charge de Illager Invasion encima
summon minecraft:creeper ~ ~ ~ {powered:1b,Fuse:0,ignited:1b,ExplosionRadius:3b,Tags:["dke.cr.nbc"]}
summon minecraft:item_display ~ ~4.5 ~ {Tags:["dke.cr.nc"],item:{id:"illagerinvasion:magical_fire_charge",count:1},billboard:"center",teleport_duration:1,view_range:8.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[4f,4f,4f]}}
playsound minecraft:entity.evoker.prepare_summon hostile @a[distance=..80] ~ ~ ~ 2 0.7
