# DPB mod 1.0.69: devuelve 1 si el ejecutor (dragon) esta en DragonPhase 9 = muriendo (sustituye a nbt={DragonPhase:9}) / ejecutor: dragon / forzar: /execute as @n[type=ender_dragon] if function dke:compat/is_phase9
execute store result score #dp dke.compat run dpbhook dget phase
return run execute if score #dp dke.compat matches 9
