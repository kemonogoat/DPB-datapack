# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# 3 s tras la caida: circulo de 5 beacons negros (radio 4) girando alrededor del tridente
scoreboard players set $r dke.ev 400
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.9 0.9
playsound dke:evolved_vortex.curse_reversed hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
summon minecraft:marker ~ ~ ~ {Rotation:[0f,0f],Tags:["dke.ev","dke.ev.arm","dke.ev.new"]}
function dke:ev/mk
summon minecraft:marker ~ ~ ~ {Rotation:[72f,0f],Tags:["dke.ev","dke.ev.arm","dke.ev.new"]}
function dke:ev/mk
summon minecraft:marker ~ ~ ~ {Rotation:[144f,0f],Tags:["dke.ev","dke.ev.arm","dke.ev.new"]}
function dke:ev/mk
summon minecraft:marker ~ ~ ~ {Rotation:[216f,0f],Tags:["dke.ev","dke.ev.arm","dke.ev.new"]}
function dke:ev/mk
summon minecraft:marker ~ ~ ~ {Rotation:[288f,0f],Tags:["dke.ev","dke.ev.arm","dke.ev.new"]}
function dke:ev/mk
