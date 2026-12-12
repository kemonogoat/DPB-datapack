# Ultimate v160: un jugador dano al shulker invisible del ojo (proyectil o golpe; advancement dke:p1s_eye_hit) -> eye_go / ejecutor: el jugador / forzar: function dke:p1s/eye_go
advancement revoke @s only dke:p1s_eye_hit
execute if score $p1s dke.compat matches 2 run function dke:p1s/eye_go
