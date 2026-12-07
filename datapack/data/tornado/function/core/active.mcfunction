# tornado:core/active   (as core, at core)

# DPB mod 1.0: el tornado lo dibuja el mod (dpbvfx spin tornado: embudo de cintas que giran, escombros que suben, polvo que entra y el anillo de captura de 10 bloques); antes ~200 particulas por tick / ejecutor: nucleo / forzar: /function dke:force/tornado
dpbvfx spin @s tornado 10 c14cff 4

# Captura: jugadores a 10 bloques o menos (v276: radio x2) del centro (no hace falta estar dentro del embudo)
# que no estan ya capturados ni son inmunes. El radio debe coincidir con el del anillo (dpbvfx spin tornado 10)
execute as @a[gamemode=!spectator,distance=..10,tag=!tornado_caught] unless score @s tornado_imm matches 1.. at @s run function tornado:core/capture
