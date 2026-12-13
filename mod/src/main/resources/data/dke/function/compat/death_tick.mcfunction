# DPB mod 1.0.44: espera de la muerte vanilla del dragon de Chaos Prison (200 ticks, compat/egg_drop + vfx.client.CpDeath; sin particulas vanilla propias); al acabar el dragon se oculta y nace el huevo / ejecutor: marcador dke.eggw / forzar: /dpb skip chaos
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 200.. run tag @e[type=minecraft:ender_dragon,tag=dke.cpdie] remove dke.cpdie
execute if score @s dke.f1b matches 200.. run dpbhook cpdeath stop
execute if score @s dke.f1b matches 200.. run function dke:compat/egg_birth
