playsound entity.ender_dragon.growl hostile @a[distance=..128] ~ ~ ~ 4.9 .6
playsound entity.ender_dragon.growl hostile @a[distance=..128] ~ ~ ~ 4.9 .5
playsound entity.ender_dragon.growl hostile @a[distance=..128] ~ ~ ~ 4.9 1

playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 .6
playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 .8
playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 1
playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 1.1
playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 1.2
playsound ambient.basalt_deltas.mood hostile @a[distance=..128] ~ ~ ~ 4.2 1.3

#particle dragon_breath ~ ~1.5 ~ 0 0 0 0.4 100 force @a[distance=..128]
#particle dragon_breath ~ ~1.5 ~ 0 0 0 0.2 100 force @a[distance=..128]
function true_ending:boss/shockwave/summon

data modify entity @s Invulnerable set value 0b