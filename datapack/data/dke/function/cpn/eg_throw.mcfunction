# Ultimate v198: a24: alcance del lanzamiento segun la distancia al jugador (como la TNT de x5t) / ejecutor: dragon / forzar: /function dke:force/cp/a24
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.cpnt
playsound minecraft:entity.snowball.throw hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.5
data modify storage dke:f1 x set value {L:"1.5"}
execute if entity @a[tag=dke.cpnt,distance=..45,limit=1] run data modify storage dke:f1 x.L set value "1.15"
execute if entity @a[tag=dke.cpnt,distance=..30,limit=1] run data modify storage dke:f1 x.L set value "0.85"
execute if entity @a[tag=dke.cpnt,distance=..20,limit=1] run data modify storage dke:f1 x.L set value "0.6"
function dke:cpn/eg_shot with storage dke:f1 x
tag @a remove dke.cpnt
