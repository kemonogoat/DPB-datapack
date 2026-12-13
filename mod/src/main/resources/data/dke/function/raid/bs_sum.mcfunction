# DPB mod 1.0.42: el orbe baja del pincho al suelo (BossOrb.land, marcador dke.rbland) y estalla alli (explosion mas grande, 4,5 / 5,5, + orbe burst y temblor); el jefe sale en ese punto (bs_warden/bs_wither) / ejecutor: servidor (raid/run) / forzar: /dpb skip wave hasta la 5 o la 7 y matar la oleada
# DPB mod 1.0.34: muerta toda la oleada 5 ($rbs 1, warden) o 7 ($rbs 2, wither), el orbe del jefe (dpb.island.BossOrb, lo dibuja
# vfx.client.BossOrbFx) late 30 ticks, estalla (dpbvfx fx bossboom) y suelta al jefe (bs_warden / bs_wither; bs_free lo libera
# al tick siguiente) / ejecutor: servidor (raid/run) / forzar: /dpb skip wave hasta la 5 o la 7 y matar la oleada
scoreboard players add $rbt dke.raid 1
execute if score $rbt dke.raid matches 1 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4
execute if score $rbt dke.raid matches 1 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run playsound minecraft:entity.illusioner.prepare_mirror hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.4
execute if score $rbt dke.raid matches 15 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run playsound minecraft:block.portal.trigger hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.6 0.3
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 1 unless entity @e[type=minecraft:marker,tag=dke.rbland,limit=1] in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run dpbvfx fx bossboom ~ ~1.2 ~ ~ ~1.2 ~ 1fc8c0 4.5 50
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 1 at @e[type=minecraft:marker,tag=dke.rbland,limit=1] run dpbvfx fx bossboom ~ ~1.6 ~ ~ ~1.6 ~ 1fc8c0 4.5 50
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 1 at @e[type=minecraft:marker,tag=dke.rbland,limit=1] run dpbvfx orb rbboom burst ~ ~1.6 ~ 1fc8c0 3.2 26 1
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 2 unless entity @e[type=minecraft:marker,tag=dke.rbland,limit=1] in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run dpbvfx fx bossboom ~ ~2.5 ~ ~ ~2.5 ~ b8a8ff 5.5 50
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 2 at @e[type=minecraft:marker,tag=dke.rbland,limit=1] run dpbvfx fx bossboom ~ ~1.6 ~ ~ ~1.6 ~ b8a8ff 5.5 50
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 2 at @e[type=minecraft:marker,tag=dke.rbland,limit=1] run dpbvfx orb rbboom burst ~ ~1.6 ~ b8a8ff 3.8 26 1
execute if score $rbt dke.raid matches 30 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.4
execute if score $rbt dke.raid matches 30 in minecraft:the_end positioned 0 0 0 run dpbvfx shake 0.8 14 fade
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 1 run function dke:raid/bs_warden
execute if score $rbt dke.raid matches 30 if score $rbs dke.raid matches 2 run function dke:raid/bs_wither
execute if score $rbt dke.raid matches 30 run kill @e[type=minecraft:marker,tag=dke.rbland]
execute if score $rbt dke.raid matches 30 run scoreboard players set $rbs dke.raid 0
execute if score $rbt dke.raid matches 30 run scoreboard players set $rbt dke.raid 0
