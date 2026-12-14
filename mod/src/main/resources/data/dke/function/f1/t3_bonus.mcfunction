# DPB mod 1.0.69: parte de TOWER EYES (torres)
# Torre (ejecutor: el cristal): 5 calaveras wither en abanico (-24,-12,0,12,24 grados) hacia el jugador mas lejano
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1t
playsound minecraft:entity.wither.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1.2
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~-24 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~-12 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~12 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~24 ~ run function dke:f1/sk_s
function dke:f1/untag
