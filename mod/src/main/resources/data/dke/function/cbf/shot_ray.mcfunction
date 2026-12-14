# Ultimate v220: rayo instantaneo de 100 bloques (atraviesa bloques) dibujado con el mod (rayo + destello) / ejecutor: Chimera (en el origen, mirando al objetivo) / forzar: /function dke:force/chimera_fire
function dke:cbf/vfx {c:"beam ~ ~ ~ ^ ^ ^100 ffa020 0.7 9"}
function dke:cbf/vfx {c:"flash ~ ~ ~ ffd070 4 6"}
playsound dke:cr.fire_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
scoreboard players set $n dke.cr 0
scoreboard players set $cv dke.cr 0
function dke:cbf/ray
