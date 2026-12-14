# DPB mod 1.0.51: explosion de la TNT (roja; el humo lo pone el mod al desaparecer la entidad) / ejecutor: item_display dke.f1eye / forzar: automatico en Chaos Prison
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v350: impacto del ojo de ender del dragon de Chaos Prison: explosion de 10 HP (5 corazones) de dano tipo explosion. Ejecutor: el ojo
playsound entity.generic.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.6 1.1
playsound entity.dragon_fireball.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1
# DPB mod 1.0.33: el atomo estalla con lineas (lines blast pequeno + zap) en vez de particulas portal y explosion. Ejecutor: el proyectil. Forzar: /dpb attack cp/all_a
dpbvfx lines blast ~ ~ ~ 0.45 0 FF3A1A 14
dpbvfx lines zap ~ ~ ~ 0.8 0 FF5A3D 10
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] run damage @s 10.0 minecraft:explosion
kill @s
