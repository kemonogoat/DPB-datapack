# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: el bloque de magma cae: quita el bloque donde entro y deja lava (fdk/m_hole) y desaparece / ejecutor: block_display dke.fdk.m / forzar: /function dke:force/furious_disk
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function dke:fdk/m_hole
particle minecraft:lava ~ ~ ~ 0.3 0.2 0.3 0 6 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:magma_block"} ~ ~ ~ 0.3 0.3 0.3 0.2 15 force @a[distance=..96]
playsound minecraft:block.lava.extinguish hostile @a[distance=..48] ~ ~ ~ 1 0.8
kill @s
