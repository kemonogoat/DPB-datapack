# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v1: grieta grande que sigue el relieve, aparece con la onda (radio = t-160) y se difumina (color/tamano/densidad) hacia fuera y al final. $cw = t-160, $cp = paridad de frame
execute if score $cw dke.ebl matches 4..129 run function dke:ebl/crack_b0a
execute if score $cw dke.ebl matches 4..129 run function dke:ebl/crack_b0b
execute if score $cw dke.ebl matches 8..123 run function dke:ebl/crack_b1a
execute if score $cw dke.ebl matches 8..123 run function dke:ebl/crack_b1b
execute if score $cw dke.ebl matches 12..117 run function dke:ebl/crack_b2a
execute if score $cw dke.ebl matches 12..117 run function dke:ebl/crack_b2b
execute if score $cw dke.ebl matches 16..111 if score $cp dke.ebl matches 0 run function dke:ebl/crack_b3a
execute if score $cw dke.ebl matches 16..111 if score $cp dke.ebl matches 1 run function dke:ebl/crack_b3b
execute if score $cw dke.ebl matches 20..105 if score $cp dke.ebl matches 0 run function dke:ebl/crack_b4a
execute if score $cw dke.ebl matches 20..105 if score $cp dke.ebl matches 1 run function dke:ebl/crack_b4b
execute if score $cw dke.ebl matches 24..99 if score $cp dke.ebl matches 0 run function dke:ebl/crack_b5a
execute if score $cw dke.ebl matches 24..99 if score $cp dke.ebl matches 1 run function dke:ebl/crack_b5b
