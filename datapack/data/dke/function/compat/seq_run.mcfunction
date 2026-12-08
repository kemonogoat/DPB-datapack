scoreboard players add $qt dke.compat 1
# ---- salto: dano al mob de la secuencia (vida < 1024) o su desaparicion durante el monologo -> invocacion (compat/seq_skip)
# DPB mod 1.0: saltar el monologo (golpe al mob o desaparicion) lleva a la invocacion (qt 1549: intro y rayos que convergen); despues los golpes ya no saltan nada, la pelea empieza al acabar (qt 1976)
execute if score $qt dke.compat matches 78..1311 unless entity @e[tag=dke.seqmob,limit=1] run return run function dke:compat/seq_skip
execute as @e[tag=dke.seqmob] store result score @s dke.f1b run data get entity @s Health
execute if score $qt dke.compat matches ..1548 if entity @e[tag=dke.seqmob,scores={dke.f1b=..1023},limit=1] run return run function dke:compat/seq_skip
# v188: Darkness (el del warden) durante el dialogo: UNA sola aplicacion larga (78 s = 1560 ticks) en qt=1, sin renovarla cada segundo (renovarla reiniciaba el pulso y palpitaba muy rapido); asi el pulso es el nativo y lento. El efecto agota su duracion justo al empezar la pista intro (qt~1549) y se desvanece solo con el fundido nativo de ~1 s (no de golpe).
execute if score $qt dke.compat matches 1 run effect give @a[predicate=dke:dragon_lair] minecraft:darkness 78 0 true
# v188: rayos aleatorios (separados por varios segundos) desde que empieza la pista intro de Trial of the Insane hasta el final del dialogo
# ---- dialogo v57 (dialogo.txt): cada linea dura 40 ticks + 8 por palabra (tiempo de lectura medio ~180 ppm)
execute if score $qt dke.compat matches 1 run tellraw @a[predicate=dke:dragon_lair] {"text": "Ahhh... libre al fin...", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 72 run tellraw @a[predicate=dke:dragon_lair] {"text": "esos humanos", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 128 run tellraw @a[predicate=dke:dragon_lair] {"text": "robaron toda la vitalidad de todos los seres vivos de este lugar", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 264 run tellraw @a[predicate=dke:dragon_lair] {"text": "para salvar su enferma existencia", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 344 run tellraw @a[predicate=dke:dragon_lair] {"text": "me aprisionaron en mi propio cuerpo y colocaron torres con todas las magias que tenían", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 504 run tellraw @a[predicate=dke:dragon_lair] {"text": "con tal de asegurarse que así sea hasta el fin de los tiempos y no interferir en su camino", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 696 run tellraw @a[predicate=dke:dragon_lair] {"text": "pero todo eso falló gracias a ti, pequeña creatura", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 808 run tellraw @a[predicate=dke:dragon_lair] {"text": "todo el poder que acumulé hasta este momento sirvió para ralentizar esta prisión", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 952 run tellraw @a[predicate=dke:dragon_lair] {"text": "ahora iré al overworld", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1024 run tellraw @a[predicate=dke:dragon_lair] {"text": "aplastaré toda su existencia y ni siquiera Steve podrá detenerme", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1144 run tellraw @a[predicate=dke:dragon_lair] {"text": "solo así podré restaurar esta dimensión..", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1232 run tellraw @a[predicate=dke:dragon_lair] {"text": "THE HEAVEN", "color": "dark_purple", "italic": true, "bold": true}
execute if score $qt dke.compat matches 1312 run tellraw @a[predicate=dke:dragon_lair] {"text": "aunque antes de realizar dicho acto, como podría olvidarlo, como podría olvidarme de ti", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1464 run tellraw @a[predicate=dke:dragon_lair] {"text": "pequeña creatura...", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1520 run tellraw @a[predicate=dke:dragon_lair] {"text": "solamente tú podrías tener tal atrevimiento de liberarme y darme la oportunidad de hacer justicia", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1680 run tellraw @a[predicate=dke:dragon_lair] {"text": "pero lo hecho, hecho está", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1760 run tellraw @a[predicate=dke:dragon_lair] {"text": "acércate y recibe la recompensa más grande de todas", "color": "dark_purple", "italic": true}
execute if score $qt dke.compat matches 1872 run tellraw @a[predicate=dke:dragon_lair] {"text": "la recompensa de..", "color": "dark_purple", "italic": true}
execute if predicate dke:chance40 if score $qt dke.compat matches 72 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 1 0.5
# ---- musica: pista intro (Trial of the Insane, 22,04 s = 441 ticks) en qt=1507; su golpe (429 ticks) cae en qt=1936 = "LA MUERTE"; fase 2 en qt=1976 (2 s despues)
# DPB 1.0: al empezar a parpadear la oscuridad la camara vibra cada vez mas hasta la sacudida al aparecer el dragon (seq_release)
execute if score $qt dke.compat matches 1549 in minecraft:the_end run dpbvfx shake 1.8 427 ramp
execute if score $qt dke.compat matches 1549 as @a[predicate=dke:music_zone] at @s run playsound dke:music.trial_intro music @s ~ ~ ~ 1 1 1
# ---- transformacion: huevo -> shulker (DPB 1.0: ya no pasa por endermite ni enderman)
execute if score $qt dke.compat matches 72 run function dke:compat/seq_m1
# v146: el dragon ya NO aparece durante el dialogo (sigue el enderman); solo aparece al empezar la fase 2 (seq_release)
# ---- ultimo dialogo: chat + titulo grande al golpe de la pista; la fase 2 empieza 2 s despues
execute if score $qt dke.compat matches 1936 run tellraw @a[predicate=dke:dragon_lair] {"text": "LA MUERTE", "color": "dark_red", "italic": false, "bold": true}
execute if score $qt dke.compat matches 1936 run title @a[predicate=dke:dragon_lair] times 3 30 7
execute if score $qt dke.compat matches 1936 run title @a[predicate=dke:dragon_lair] title {"text": "LA MUERTE", "color": "dark_red", "bold": true}
execute if score $qt dke.compat matches 1936 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @s ~ ~ ~ 3 0.6
execute if score $qt dke.compat matches 1549..1975 run function dke:compat/sp_emit
execute if score $qt dke.compat matches 1976 run function dke:compat/sp_drop
# DPB mod 1.0.8: onda expansiva gigante al aparecer el dragon (compat/sp_wave) y la isla que se agrieta el ultimo minuto (compat/seq_quake)
execute if score $qt dke.compat matches 1976 run function dke:compat/sp_wave
execute if score $qt dke.compat matches 1 run scoreboard players set $crk dke.compat 0
execute if score $qt dke.compat matches 776..1975 run function dke:compat/seq_quake
# v362: rayos aleatorios (caos) desde que empieza la musica, y varios mas seguidos en la invocacion
execute if score $qt dke.compat matches 1549..1975 if score 10tick trueEnding_clock matches 1 if predicate dke:chance40 run function dke:compat/seq_bolt
execute if score $qt dke.compat matches 1549..1975 if score 20tick trueEnding_clock matches 1 if predicate true_ending:chance/33_percent run function dke:compat/seq_bolt
execute if score $qt dke.compat matches 1976..2060 if score 5tick trueEnding_clock matches 1 run function dke:compat/seq_bolt
execute if score $qt dke.compat matches 1976 run function dke:compat/seq_end
