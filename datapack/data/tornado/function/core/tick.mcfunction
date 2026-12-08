# tornado:core/tick   (as marker tornado_core, at @s)
# DPB mod 1.0.6: el tornado ahora es un AGUJERO NEGRO (dpb.ai.dragon.BlackHole + ClientVfx): 2 s formandose (aviso) y 15 s
# activo; atrae cada vez mas fuerte cuanto mas cerca, y si te traga te manda a y 200 y te deja caer. Se queda quieto
# donde impacta la wind charge (ya no persigue). Forzar: /function dke:force/blackhole (/dpb attack blackhole)
scoreboard players add @s tornado_t 1
execute if score @s tornado_t matches 1 run playsound minecraft:entity.warden.sonic_charge hostile @a ~ ~ ~ 2.8 0.6
execute if score @s tornado_t matches 1..340 run dpbhook blackhole
execute if score @s tornado_t matches 341.. run function tornado:core/end
