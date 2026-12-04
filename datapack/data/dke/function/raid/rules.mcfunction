# v236: reglas de la raid, cada tick mientras esta en curso
# v333: solo si la raid sigue en curso. Antes, al ganar la ultima oleada, run seguia ejecutando estas reglas en el MISMO tick y volvian a poner en aventura (y re-etiquetar) a los jugadores que victory acababa de devolver a supervivencia
execute unless score $rd dke.raid matches 1 run return 0
# 1. los evokers no pueden invocar vex
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
# 4. nadie pone ni quita bloques: los jugadores en supervivencia pasan a aventura hasta el fin de la raid (creativo no se toca)
tag @a[gamemode=survival,predicate=dke:dragon_lair] add dke.rsv
gamemode adventure @a[tag=dke.rsv,gamemode=survival]
# 3. nada mas que no sea raider (hijos de cubos de magma, esbirros de nigromantes...) suelta items
execute as @e[type=#dke:raid_kids,tag=!dke.nl,tag=!dke.raider,predicate=dke:dragon_lair] run function dke:raid/nl
# Ultimate v1: el Invoker (Illager Invasion) no muestra barra de vida ni nombre
execute as @e[type=illagerinvasion:invoker,tag=!dke.nm] run data modify entity @s CustomName set value '{"text":""}'
execute as @e[type=illagerinvasion:invoker,tag=!dke.nm] run tag @s add dke.nm
# 5. experiencia x3
execute as @e[type=minecraft:experience_orb,tag=!dke.x3,predicate=dke:dragon_lair] at @s run function dke:raid/x3
# 7. con 6 o menos mobs vivos: Glow
# v353: el unico brillo de los objetivos es el efecto Glowing (como el de la flecha espectral: 10 s), renovado cada segundo mientras queden 6 o menos
# Ultimate v155: el brillo solo cuando ya salieron todos los mobs de la cola ($rq 0) / ejecutor: servidor / forzar: function dke:raid/rules
execute if score $rt dke.raid matches -1 if score $rq dke.raid matches 0 if score $ra dke.raid matches 1..6 if score 20tick trueEnding_clock matches 1 run effect give @e[tag=dke.raider] minecraft:glowing 10 0 true
# v332: ghasts y blazes 30 bloques por encima del suelo al aparecer (una vez; cubre tambien los respaldos de aparicion)
execute as @e[type=#dke:raid_high,tag=dke.raider,tag=!dke.highd] at @s run function dke:raid/lift
# Ultimate v175: ghasts y blazes disparan el doble: disparo extra por script entre los suyos (hs_tick) / ejecutor: servidor / forzar: automatico
execute as @e[type=#dke:raid_high,tag=dke.raider,tag=dke.highd] at @s run function dke:raid/hs_tick
# v333: partes del cuerpo (mutantmonsters:body_part) de los esqueletos mutantes: se eliminan al tocar el suelo
execute as @e[type=mutantmonsters:body_part,nbt={OnGround:1b},predicate=dke:dragon_lair] run kill @s
# v335: red de seguridad: cualquier zombie/piglin bebe de la raid pasa a adulto
execute as @e[type=#dke:raid_adult,tag=dke.raider,nbt={IsBaby:1b}] run data modify entity @s IsBaby set value 0b
