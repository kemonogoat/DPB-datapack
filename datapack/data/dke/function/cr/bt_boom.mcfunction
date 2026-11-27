# ejecutor: jugador con 100 de carga, en su posicion. v42: EXPLOSION DE CREEPER NORMAL (creeper vanilla ignited, fuse 0, radio 3: dano y visual vanilla; mobGriefing esta desactivado mientras vive el dragon) 1,5 bloques justo delante del jugador (horizontal)
scoreboard players set @s dke.cbc 0
scoreboard players set @s dke.cbt 0
execute rotated ~ 0 positioned ^ ^ ^1.5 run summon minecraft:creeper ~ ~ ~ {Fuse:0,ignited:1b,ExplosionRadius:3b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.bt.cre"]}
