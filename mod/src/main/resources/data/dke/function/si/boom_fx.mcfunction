# Ultimate v184: efectos de la explosion del cielo / ejecutor: punto de la explosion / forzar: execute positioned ~ ~10 ~ run function dke:si/boom_fx
particle minecraft:explosion_emitter ~ ~ ~ 2 2 2 0 6 force
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.5} ~ ~ ~ 10 5 10 0 250 force
particle minecraft:dust{color:[0.95,1.0,0.4],scale:1.8} ~ ~ ~ 7 4 7 0 120 force
# DPB mod 1.0.9: tambien cian, y cola de destellos que se apaga / ejecutor: punto de la explosion / forzar: function dke:si/boom_fx
particle minecraft:dust{color:[0.36,0.94,0.92],scale:2.2} ~ ~ ~ 9 5 9 0 120 force
playsound minecraft:entity.firework_rocket.twinkle_far hostile @a ~ ~ ~ 12 0.8 0.5
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.6 150 force
particle minecraft:reverse_portal ~ ~ ~ 3 3 3 2 300 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 12 0.6 0.6
playsound minecraft:entity.firework_rocket.large_blast hostile @a ~ ~ ~ 12 0.7 0.6
