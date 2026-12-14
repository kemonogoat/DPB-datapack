# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.23: las grietas las dibuja el VFX fx crack (fbl/impact); aqui solo el tiempo de vida del centro. Ejecutor: marcador dke.fbl.z. Forzar: /dpb attack furious_blast
# Ultimate v130: grietas segun la forma (dke.fbl.v1..4). Antes v129: centro del suelo de obsidiana: dibuja las grietas cada 2 ticks y las encoge junto al suelo. Ejecutor: marcador dke.fbl.z (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fbl 1
execute if score @s dke.fbl matches 141 run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..48] ~ ~ ~ 1 1.4
execute if score @s dke.fbl matches 153.. run kill @s
