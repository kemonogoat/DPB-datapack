# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/tnt
playsound minecraft:entity.tnt.primed hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
data modify storage dke:f1 x set value {L:"1.5"}
execute if entity @a[tag=dke.f1xt,distance=..45,limit=1] run data modify storage dke:f1 x.L set value "1.15"
execute if entity @a[tag=dke.f1xt,distance=..30,limit=1] run data modify storage dke:f1 x.L set value "0.85"
execute if entity @a[tag=dke.f1xt,distance=..20,limit=1] run data modify storage dke:f1 x.L set value "0.6"
execute if entity @a[tag=dke.f1xt,distance=..10,limit=1] run data modify storage dke:f1 x.L set value "0.35"
function dke:f1/x5t_tnt with storage dke:f1 x
