# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# DPB mod 1.0.8: el impacto lo dibuja el mod (laser violeta: destello, anillos y trozos pixelados); aqui solo el dano de area
# y un chisporroteo. Ejecutor: punto de impacto. Forzar: /function dke:force/ghastmine
execute if predicate dke:chance40 run playsound minecraft:block.fire.extinguish hostile @a[distance=..40] ~ ~ ~ 1 0.6
execute positioned ~ ~-1 ~ as @a[gamemode=!spectator,distance=..4.5] at @s run function dke:gm/hit
