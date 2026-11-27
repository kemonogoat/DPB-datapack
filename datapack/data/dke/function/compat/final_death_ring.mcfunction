# anillo de onda de energia de la carga del dragon (horizontal, ejecutor: dragon). Marcadores que salen y se apagan solos con sn_loop
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1.5
particle minecraft:end_rod ~ ~3 ~ 0.3 0.3 0.3 0.8 60 force @a[distance=..160]
particle minecraft:firework ~ ~3 ~ 0.3 0.3 0.3 0.6 40 force @a[distance=..160]
particle minecraft:dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.8,0.3,1.0],scale:4} ~ ~3 ~ 1 1 1 3 80 force @a[distance=..160]
