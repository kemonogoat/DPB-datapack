# v308: el huevo llega a la bedrock: suena broken_soul (cristal rompiendose: algo se ha liberado) y empieza el dialogo
execute align xyz run setblock ~ ~ ~ minecraft:dragon_egg
kill @e[type=minecraft:block_display,tag=dke.egg,distance=..2]
# DPB mod 1.0.44: sin particulas vanilla: explosion = orbe 16 de "orb recurso" (dpbvfx orb spark), se apaga el orbe de caida y el huevo queda con el aura del orbe 2 (halo, hasta compat/seq_cleanup) / ejecutor: marcador dke.eggm / forzar: /dpb skip chaos
dpbvfx orb seqfall off ~ ~ ~ b04cff 1 1 1
dpbvfx orb seqland spark ~ ~0.5 ~ b04cff 2.6 30 1
dpbvfx orb seqegg halo ~ ~0.5 ~ b04cff 1.3 0 1
dpbvfx shake 0.6 10 fade
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:soul.broken_soul master @s ~ ~ ~ 3 1 1
summon minecraft:marker ~ ~ ~ {Tags:["dke.seqpos"]}
function dke:compat/seq_land
kill @s
