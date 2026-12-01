# Ultimate v177: INVOCACION DE CRISTALES: perla de ender (marcador + item_display) que sale del centro hacia el cristal nuevo / ejecutor: servidor, sobre el pincho / forzar: function dke:sm/next {...}
summon minecraft:marker ~ ~ ~ {Tags:["dke.sm","dke.smp"]}
summon minecraft:item_display ~ ~ ~ {Tags:["dke.sm","dke.smpd"],item:{id:"minecraft:ender_pearl",count:1},billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]},teleport_duration:1,brightness:{sky:15,block:15}}
particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.15 25 force
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
playsound minecraft:entity.ender_pearl.throw neutral @a ~ ~ ~ 4 0.6
