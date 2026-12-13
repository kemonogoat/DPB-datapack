# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v32: ejecutor: calavera wither del dragon que va a chocar con un cristal del end. Se elimina sin explotar para que no lo rompa
particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.02 6 force @a[distance=..96]
kill @s
