# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# DPB mod 1.0.33: sin destello, anillo de polvo, humo ni chispas: solo la onda sqboom (carmesi). Ejecutor: marcador dke.ui.c rotado. Forzar: /dpb attack ugly_impact
# Ultimate v127: explosion de la X: destello, anillo blanco y ONDA EXPANSIVA ROSA (ui/wave); quitadas las grietas amarillas/rojas del suelo. Ejecutor: marcador dke.ui.c (rotado como el). Forzar: /function dke:force/ugly_impact
playsound dke:fx.ebl.swing hostile @a[distance=..64] ~ ~ ~ 2 0.7
# DPB mod 1.0.32: onda expansiva CUADRADA que explota (lineas VFX sqboom, medio lado 10 = area) con humo y chispas / ejecutor: marcador dke.ui.c rotado / forzar: /dpb attack ugly_impact
dpbvfx lines sqboom ~ ~ ~ 10 0 FF2E4D 28
playsound minecraft:entity.warden.sonic_boom hostile @a[distance=..64] ~ ~ ~ 0.8 1.8
