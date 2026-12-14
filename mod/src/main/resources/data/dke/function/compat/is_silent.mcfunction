# DPB mod 1.0.69: devuelve 1 si el ejecutor esta en silencio (sustituye a nbt={Silent:1b}, que serializa la entidad entera) / ejecutor: la entidad / forzar: /execute as @n[type=ender_dragon] if function dke:compat/is_silent
return run dpbhook dget silent
