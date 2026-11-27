# ender_attacks:bilinear/sound   (as player, at player, cada tick). Paleta oscura-moderna: sculk + warden + respawn anchor + conduit + trueno (sin rugidos, notas, amatista ni beacon)
execute if score #t ender_bil matches 0 run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1.2 0.8
execute if score #t ender_bil matches 0 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.6
execute if score #t ender_bil matches 5 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 0.8
execute if score #t ender_bil matches 10 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.0
execute if score #t ender_bil matches 15 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.3
execute if score #t ender_bil matches 20 run playsound minecraft:block.sculk_catalyst.bloom master @s ~ ~ ~ 1.5 0.7
execute if score #t ender_bil matches 20 run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1.5 0.9
execute if score #t ender_bil matches 20 run playsound minecraft:entity.illusioner.cast_spell master @s ~ ~ ~ 1.2 0.8
execute if score #t ender_bil matches 20 run playsound minecraft:item.trident.thunder master @s ~ ~ ~ 1.0 1.2
execute if score #t ender_bil matches 20 run playsound minecraft:block.trial_spawner.ominous_activate master @s ~ ~ ~ 0.8 1.2
scoreboard players operation #h ender_bil = #t ender_bil
scoreboard players operation #h ender_bil %= #40 ender_bil
execute if score #t ender_bil matches 21.. if score #t ender_bil < #endtick ender_bil if score #h ender_bil matches 0 run playsound minecraft:block.conduit.ambient master @s ~ ~ ~ 1.0 0.75
execute if score #t ender_bil matches 21.. if score #t ender_bil < #endtick ender_bil if score #h ender_bil matches 20 run playsound minecraft:block.conduit.ambient master @s ~ ~ ~ 1.0 0.8
execute if score #t ender_bil matches 21.. if score #t ender_bil < #endtick ender_bil if score #h ender_bil matches 10 run playsound minecraft:block.respawn_anchor.ambient master @s ~ ~ ~ 1.0 0.6
execute if score #t ender_bil matches 21.. if score #t ender_bil < #endtick ender_bil if score #h ender_bil matches 30 run playsound minecraft:block.respawn_anchor.ambient master @s ~ ~ ~ 1.0 0.65
execute if score #t ender_bil = #endtick ender_bil run stopsound @s master minecraft:block.conduit.ambient
execute if score #t ender_bil = #endtick ender_bil run stopsound @s master minecraft:block.respawn_anchor.ambient
execute if score #t ender_bil = #endtick ender_bil run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1.2 0.7
execute if score #t ender_bil = #endtick ender_bil run playsound minecraft:block.sculk_catalyst.bloom master @s ~ ~ ~ 1.0 0.5
