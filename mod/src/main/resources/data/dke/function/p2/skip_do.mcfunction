# Ejecutor: dragon real (en su posicion). Deja el estado como al terminar el dialogo de la fase 1 y llama al final normal de la secuencia (seq_end: seq_release, regenera cristales, musica de la fase 2)
# --- apagar la fase 1 y sus intros
function dke:compat/phase_clean
# DPB mod 1.0.26: isla yerma (antes se quedaba el jardin o la raid al saltar a Prime) / ejecutor: dragon / forzar: /dpb skip prime
function dke:isl/to_barren
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
function dke:raid/stop
scoreboard players set $p1s dke.compat 0
scoreboard players reset @s dke.lph
function dke:compat/music_off
scoreboard players set @s dke.intro 210
scoreboard players set @s dke.shield 0
kill @e[type=minecraft:warden,tag=dke.intromob]
kill @e[type=minecraft:wither,tag=dke.intromob]
tag @s remove dke.freed
tag @s remove dke.ret
kill @e[type=minecraft:marker,tag=dke.retm]
function dke:f1/off
# --- estado de fase 2
scoreboard players set @s dke.phase 3
scoreboard players set $dke.f1 dke.compat 0
tag @s add dke.seqd
item replace entity @s weapon.mainhand with totem_of_undying
tag @s remove trueEnding_halfhealth
tag @s remove trueEnding_quarterhealth
tag @s remove trueEnding_inattack
tag @s remove trueEnding_inattack_doubledive
scoreboard players set $seq dke.compat 1
function dke:compat/seq_end
# DPB mod 1.0.3: durante Prime el cielo queda limpio (sin niebla ni color cambiado: se ve la skybox) / forzar: /dpbvfx skyclear 1
execute in minecraft:the_end run dpbvfx fog 0 1
execute in minecraft:the_end run dpbvfx skyclear 1
effect clear @a minecraft:darkness
