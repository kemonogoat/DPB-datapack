# DPB mod 1.0.43: sin creeper ni nube: dano de explosion y estallido del mod / ejecutor: jugador tocado / forzar: /dpb attack cp/a<N>
# Jugador tocado por un beacon rosado: explosion de creeper CARGADO (cooldown 1 s por jugador; el beacon desaparece)
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
tag @s add dke.f1bhit
damage @s 12.0 minecraft:explosion by @e[type=minecraft:ender_dragon,tag=dke.started,limit=1]
dpbvfx lines blast ~ ~0.5 ~ 0.5 0 ff5cd8 16
playsound minecraft:entity.generic.explode hostile @a[distance=..40] ~ ~ ~ 1.2 1.2
