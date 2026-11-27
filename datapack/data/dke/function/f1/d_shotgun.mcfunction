# Dragon (ejecutor): 5 calaveras wither en abanico (-24,-12,0,12,24) hacia el jugador con dke.f1t
playsound minecraft:entity.wither.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~-24 ~ run function dke:f1/sk_d
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~-12 ~ run function dke:f1/sk_d
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes run function dke:f1/sk_d
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~12 ~ run function dke:f1/sk_d
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] eyes rotated ~24 ~ run function dke:f1/sk_d
