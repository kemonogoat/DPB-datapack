# tornado:core/tick   (as marker tornado_core, at @s)
# DPB mod 1.0.6: el tornado ahora es un AGUJERO NEGRO (dpb.ai.dragon.BlackHole + ClientVfx): 2 s formandose (aviso) y 15 s
# activo; atrae cada vez mas fuerte cuanto mas cerca, y si te traga te manda a y 200 y te deja caer. Se queda quieto
# donde impacta la wind charge mientras se forma. 1.0.16: 3,5 s de formacion, mas grande, atrae desde 30 bloques y despues persigue a 1 bloque/s
# al jugador mas cercano. Forzar: /function dke:force/blackhole (/dpb attack blackhole)
scoreboard players add @s tornado_t 1
execute if score @s tornado_t matches 1 run playsound minecraft:entity.warden.sonic_charge hostile @a ~ ~ ~ 2.8 0.6
execute if score @s tornado_t matches 1..370 run dpbhook blackhole
execute if score @s tornado_t matches 371.. run function tornado:core/end
