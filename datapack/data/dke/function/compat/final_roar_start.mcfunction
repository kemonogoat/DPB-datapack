# DPB mod 1.0: THE FINAL ROAR: al perder Prime el dragon no muere: le sale la luz, vuela al centro, ruge (temblor, rayos, empujon) y queda suspendido en un pilar de luz lanzando la espiral de pilares hasta el golpe cuerpo a cuerpo final (todo en el mod: dpb.ai.dragon.FinalRoar) / ejecutor: dragon / forzar: /dpb skip prime y quitarle la vida, o /execute as @e[type=ender_dragon] run dpbhook roar
dpbhook roar

# DPB mod 1.0.2g: en The Final Roar no suena musica, solo las explosiones (el cliente tambien la corta mientras dura: ClientVfx) / ejecutor: dragon / forzar: automatico
function dke:music/stop_all
stopsound @a music
stopsound @a record
