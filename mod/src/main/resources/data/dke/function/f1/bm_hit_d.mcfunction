# DPB mod 1.0.43: sin creeper ni nube: dano de explosion y estallido del mod / ejecutor: jugador tocado / forzar: /dpb attack cp/a<N>
# Jugador tocado por un beacon morado oscuro: explosion de creeper normal (sin cargar)
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
tag @s add dke.f1bhit
damage @s 8.0 minecraft:explosion by @e[type=minecraft:ender_dragon,tag=dke.started,limit=1]
dpbvfx lines blast ~ ~0.5 ~ 0.5 0 6a2cff 16
playsound minecraft:entity.generic.explode hostile @a[distance=..40] ~ ~ ~ 1.2 1.2
