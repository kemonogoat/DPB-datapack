# DPB mod 1.0.69: ATAQUE ENDER BLADE | Prime (fase 3) | id 2
# DPB mod 1.0.69: ATAQUE que hace: espadas de ender que cortan en X alrededor del jugador; QTE propio (/dpbqte, W 12 veces en 60 ticks) para bloquearlas / ejecutor: dragon / forzar: /dpb attack ender_blade
# DPB mod 1.0.31: QTE propio del mod (/dpbqte) en vez de qte_engine; ya no hace falta crear los QTE al empezar (se borro qte/ebl_setup). Ejecutor: el de siempre. Forzar: /function dke:force/ender_blade
# Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ebl/start
# v112: el ataque afecta a TODOS los jugadores del lair (no espectadores): cada uno tiene su propia espada (marcador dke.ebl.c enlazado por la puntuacion dke.ebl = id del jugador)
execute if score $act dke.ebl matches 1 run return 0
tag @a remove dke.ebl.t
kill @e[type=minecraft:marker,tag=dke.ebl.c]
kill @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.bed]
# Ultimate v143: borra hachas voladoras viejas y crea los QTE del mod (sin el mod solo falla la macro). Ejecutor: dragon. Forzar: /function dke:force/ender_blade
# Ultimate v148: las hachas del QTE (dke.ebx) ya no se borran aqui: viven despues del ataque. Ejecutor: ver abajo. Forzar: /function dke:force/ender_blade
scoreboard players set $n dke.ebl 0
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator] at @s run function dke:ebl/mk
execute unless entity @e[type=minecraft:marker,tag=dke.ebl.c,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.ebl.mark
# Ultimate v106: colores del ataque (cambiar aqui [r,g,b]): rc anillo de aviso, s0 estela, s1 estela apagada, hc punta/chispas, ac anillo del hacha
data modify storage dke:ebl fx set value {rc:"[0.8,0.35,1.0]",s0:"[1.0,0.45,0.8]",s1:"[0.55,0.2,0.5]",hc:"[1.0,0.9,0.97]",ac:"[0.85,0.3,1.0]"}
scoreboard players set $act dke.ebl 1
scoreboard players set $t dke.ebl 0
