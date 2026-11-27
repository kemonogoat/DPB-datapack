# golpe de entrada a la Chaos Prison (dke:music.cp_intro, 1,09 s): empieza 22 ticks antes de romperse la estrella
function dke:p1s/orb_glow
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
