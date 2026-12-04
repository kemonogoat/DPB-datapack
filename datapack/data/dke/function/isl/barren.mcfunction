# Ultimate v169: ISLA JARDIN: el pasto, la tierra, las flores, el glowstone y la lana van desapareciendo desde el centro y quedan de end stone (Chaos Prison) / ejecutor: servidor / forzar: function dke:isl/barren (v169: quita antes postes y bancos)
scoreboard players set $md dke.isl 2
scoreboard players set $first dke.isl 0
function dke:isl/deco_clear
function dke:isl/begin
# Ultimate v193: terremoto (dke:fx.earthquake) para todos los jugadores del End cuando el suelo empieza a volverse end stone / ejecutor: servidor / forzar: function dke:isl/barren
execute as @a at @s if dimension minecraft:the_end run playsound dke:fx.earthquake hostile @s ~ ~ ~ 1 1
