# Ultimate v113: los ojos de GRAVITY-SHOCK (dke.gs.eye) explotan con color. Ejecutor: ojo. Forzar: /function dke:force/gravity_shock
execute if entity @s[tag=dke.gs.eye] run function dke:gsh/eye_burst with storage dke:dvx fx
playsound entity.ender_eye.death block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
playsound entity.dragon_fireball.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1
# DPB mod 1.0.35: estallido VFX en vez de particulas vanilla / ejecutor: ojo / forzar: /dpb attack cp/t3
dpbvfx burst ~ ~ ~ 2BD9C4 2.2
execute as @a[distance=..5] if entity @n[type=minecraft:end_crystal] run damage @s 10.0 magic by @n[type=minecraft:end_crystal]
execute as @a[distance=..5] unless entity @n[type=minecraft:end_crystal] run damage @s 10.0 magic
kill @s