# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# ejecutor: dragon (quieto), en su posicion. $fx = progreso 0-99 (fa*100/fb) para efectos/cubo; $fbig = 1 en la 3a de FURIOUS FISSION
scoreboard players operation $fx dke.fi = $fa dke.fi
scoreboard players operation $fx dke.fi *= $100 dke.fi
scoreboard players operation $fx dke.fi /= $fb dke.fi
# v343: carga a velocidad normal (4,08 s = 82 ticks); en la 3a de FURIOUS FISSION se repite al terminar (tick 83) y a 2 s de explotar se corta y suena en reversa y acelerada
execute if score $fa dke.fi matches 1 run playsound dke:ender_fission.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fa dke.fi matches 1 run playsound dke:ender_fission.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 83 run playsound dke:ender_fission.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 83 run playsound dke:ender_fission.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fbig dke.fi matches 1 if score $fa dke.fi = $frv dke.fi run stopsound @a hostile dke:ender_fission.charge
execute if score $fbig dke.fi matches 1 if score $fa dke.fi = $frv dke.fi run playsound dke:ender_fission.charge_rev hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fbig dke.fi matches 1 if score $fa dke.fi = $frv dke.fi run playsound dke:ender_fission.charge_rev hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score $fa dke.fi matches 1 if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 1 run function dke:fi/ff_spears
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 21 run playsound minecraft:item.trident.riptide_3 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1
execute unless score $fbig dke.fi matches 1 if score $fx dke.fi matches 1..99 if score 2tick trueEnding_clock matches 1 run function dke:fi/cube
execute unless score $fbig dke.fi matches 1 if score $fx dke.fi matches 80..99 unless score 2tick trueEnding_clock matches 1 run function dke:fi/cube
execute if score $fbig dke.fi matches 1 if score $fx dke.fi matches 1..99 if score 2tick trueEnding_clock matches 1 run function dke:fi/cube_big
execute if score $fbig dke.fi matches 1 if score $fx dke.fi matches 80..99 unless score 2tick trueEnding_clock matches 1 run function dke:fi/cube_big
# DPB mod 1.0.33: CARGA dibujada por el mod (lines charge: nucleo que crece y tiembla, energia que cae, orbitas y chispas; dura toda la carga) en vez de las particulas de fx/fission (borrada). Ejecutor: dragon, en el centro. Forzar: /dpb attack ender_fission (o furious_fission)
execute if score $fa dke.fi matches 1 unless score $fbig dke.fi matches 1 run dpbvfx lines charge ~ ~ ~ 1 0 FF8A1A 100
execute if score $fa dke.fi matches 1 if score $fbig dke.fi matches 1 run dpbvfx lines charge ~ ~ ~ 2 0 FF8A1A 140
# v353: al explotar el dragon aparece (tp) en el centro del cubo
execute if score $fa dke.fi = $fb dke.fi run tp @s ~ ~ ~
execute if score $fa dke.fi = $fb dke.fi run function dke:fi/boom
# v340: 3a fision: paredes de particulas que suben (un anillo nuevo cada 20 ticks) en los 4 lados del cubo
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 2..120 run scoreboard players operation $fw dke.fi = $fa dke.fi
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 2..120 run scoreboard players operation $fw dke.fi %= $20 dke.fi
execute if score $fbig dke.fi matches 1 if score $fa dke.fi matches 2..120 if score $fw dke.fi matches 0 positioned ~ ~-32 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.ffw"]}
execute if score $fbig dke.fi matches 1 as @e[type=minecraft:marker,tag=dke.ffw] at @s run function dke:fi/ring_tick
# v340: onda expansiva tras la explosion (ticks $fb+1 .. $fb+14, solo 3a FURIOUS FISSION)
scoreboard players operation $fw dke.fi = $fa dke.fi
scoreboard players operation $fw dke.fi -= $fb dke.fi
execute if score $fbig dke.fi matches 1 if score $fw dke.fi matches 1..14 run function dke:fi/wave
# Ultimate v121: cuenta atras visual. Forzar: /function dke:force/ender_fission (o furious_fission)
scoreboard players set $14 dke.fi 14
execute if score $fx dke.fi matches 1..99 run function dke:fi/fx
