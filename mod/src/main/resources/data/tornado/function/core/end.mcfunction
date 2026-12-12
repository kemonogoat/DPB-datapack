# tornado:core/end   (as core, at core)
# DPB mod 1.0.6: el agujero negro se cierra (el cliente lo encoge en sus ultimos ticks) con un destello
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2.1 0.7
playsound minecraft:block.beacon.deactivate hostile @a ~ ~ ~ 3 0.5
dpbvfx flash ~ ~3.5 ~ ff4fd8 8 10
dpbvfx ring ~ ~3.5 ~ b04cff 14 14
kill @s
