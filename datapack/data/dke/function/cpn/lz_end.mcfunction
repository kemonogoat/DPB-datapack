# Ultimate v198: a23: fin del laser / ejecutor: dragon / forzar: /function dke:force/cp/a23
execute at @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run particle minecraft:end_rod ~ ~ ~ 0.5 0.5 0.5 0.3 60 force @a[distance=..128]
playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.2
kill @e[type=minecraft:marker,tag=dke.cpnlr]
function dke:f1/atk_end
