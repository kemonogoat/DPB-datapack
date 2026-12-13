# Ultimate v89: flechas de los pillagers de t20: se borran al clavarse o a los 3 s (no se pueden recoger). Ejecutor: global, cada tick desde compat/phase_tick si hay alguna. Forzar: /function dke:force/cp/t20
scoreboard players add @e[type=minecraft:arrow,tag=dke.f1ar] dke.f1b 1
kill @e[type=minecraft:arrow,tag=dke.f1ar,scores={dke.f1b=60..}]
kill @e[type=minecraft:arrow,tag=dke.f1ar,nbt={inGround:1b}]
