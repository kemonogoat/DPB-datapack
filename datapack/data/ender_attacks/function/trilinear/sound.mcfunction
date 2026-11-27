# ender_attacks:trilinear/sound   (as player, at player, cada tick). Paleta oscura-moderna: sculk + warden + respawn anchor + conduit + trueno (sin rugidos, notas, amatista ni beacon)
execute if score #t ender_tri matches 0 run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1.2 0.7
execute if score #t ender_tri matches 0 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.6
execute if score #t ender_tri matches 5 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 0.8
execute if score #t ender_tri matches 10 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.0
execute if score #t ender_tri matches 15 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.3
execute if score #t ender_tri matches 20 run playsound minecraft:block.sculk_catalyst.bloom master @s ~ ~ ~ 1.5 0.7
execute if score #t ender_tri matches 20 run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1.5 0.8
execute if score #t ender_tri matches 20 run playsound minecraft:entity.illusioner.cast_spell master @s ~ ~ ~ 1.2 0.8
execute if score #t ender_tri matches 20 run playsound minecraft:item.trident.thunder master @s ~ ~ ~ 1.0 1.1
execute if score #t ender_tri matches 20 run playsound minecraft:block.trial_spawner.ominous_activate master @s ~ ~ ~ 0.8 1.0
execute if score #t ender_tri matches 21 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.9 0.7
execute if score #t ender_tri matches 25 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.9 0.9
execute if score #t ender_tri matches 29 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.9 1.1
execute if score #t ender_tri matches 33 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.9 1.3
execute if score #t ender_tri matches 30 run playsound minecraft:entity.wind_charge.wind_burst master @s ~ ~ ~ 1.0 0.6
execute if score #t ender_tri matches 31 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.9
execute if score #t ender_tri matches 51 run playsound minecraft:block.end_portal_frame.fill master @s ~ ~ ~ 1.2 0.6
scoreboard players operation #h ender_tri = #t ender_tri
scoreboard players operation #h ender_tri %= #40 ender_tri
execute if score #t ender_tri matches 52.. if score #t ender_tri < #endtick ender_tri if score #h ender_tri matches 0 run playsound minecraft:block.conduit.ambient master @s ~ ~ ~ 1.0 0.75
execute if score #t ender_tri matches 52.. if score #t ender_tri < #endtick ender_tri if score #h ender_tri matches 20 run playsound minecraft:block.conduit.ambient master @s ~ ~ ~ 1.0 0.8
execute if score #t ender_tri matches 52.. if score #t ender_tri < #endtick ender_tri if score #h ender_tri matches 10 run playsound minecraft:block.respawn_anchor.ambient master @s ~ ~ ~ 1.0 0.6
execute if score #t ender_tri matches 52.. if score #t ender_tri < #endtick ender_tri if score #h ender_tri matches 30 run playsound minecraft:block.respawn_anchor.ambient master @s ~ ~ ~ 1.0 0.65
execute if score #t ender_tri = #endtick ender_tri run stopsound @s master minecraft:block.conduit.ambient
execute if score #t ender_tri = #endtick ender_tri run stopsound @s master minecraft:block.respawn_anchor.ambient
execute if score #t ender_tri = #endtick ender_tri run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1.2 0.7
execute if score #t ender_tri = #endtick ender_tri run playsound minecraft:block.sculk_catalyst.bloom master @s ~ ~ ~ 1.0 0.5
