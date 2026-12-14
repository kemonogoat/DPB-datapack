# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ejecutor: dragon real de fase 2 (quieto). $epm = probabilidad por tick en milesimas.
execute store result score $er dke.ebl run random value 1..1000
execute if score $er dke.ebl <= $epm dke.ebl run function dke:ebl/start
