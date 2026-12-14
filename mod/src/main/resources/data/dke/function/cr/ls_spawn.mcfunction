# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v47 LIFE STEAL. Ejecutor: jugador alcanzado, en su posicion. El blaze nace detras de la torre mas lejana del jugador, en su base (v48)
function dke:cr/ls_mk
summon minecraft:blaze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:1b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cr.nsh","dke.ls.b"]}
execute at @e[type=minecraft:marker,tag=dke.ls.tw,sort=furthest,limit=1] run function dke:cr/ls_place
kill @e[type=minecraft:marker,tag=dke.ls.tw]
