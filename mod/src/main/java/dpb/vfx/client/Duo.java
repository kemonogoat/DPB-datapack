package dpb.vfx.client;

import net.minecraft.util.Mth;

/**
 * DPB mod 1.0.28: parejas de colores complementarios para los laseres, pilares y jaula de la Chaos Prison (y el laser de TRU.E):
 * en vez de un solo morado, cada efecto pasa despacio de una pareja a otra y usa los dos colores a la vez.
 * Ejecutor: cliente. Forzar: /dpb attack cp/all_a (Chaos Prison) o mirar la jaula en la fase 1.
 */
final class Duo {
    private Duo() {}

    /** {color, complementario}: morado/amarillo, celeste/naranja, magenta/verde, azul/dorado, rojo/turquesa, violeta/lima. */
    static final int[][] PAIRS = {{0xB04CFF, 0xFFD23C}, {0x3CE8FF, 0xFF8A24}, {0xFF2FD0, 0x3DFF7A}, {0x3D6BFF, 0xFFB43D},
            {0xFF3D5A, 0x3DFFD8}, {0x8A3DFF, 0xC8FF3D}};

    // DPB mod 1.0.28: color k (0 o 1) de la pareja en la posicion x (una unidad por pareja, con la mitad del tiempo quieta) / ejecutor: cliente / forzar: ver cabecera
    static int at(float x, int k) {
        int i = Mth.floor(x), n = PAIRS.length;
        float f = x - i, s = Mth.clamp(f * 2 - 1, 0, 1);
        s = s * s * (3 - 2 * s);
        return mix(PAIRS[Math.floorMod(i, n)][k & 1], PAIRS[Math.floorMod(i + 1, n)][k & 1], s);
    }

    // DPB mod 1.0.28: paleta de 4 (principal, medio, nucleo, halo) para DeathVfx con la pareja en x / ejecutor: cliente / forzar: ver cabecera
    static int[] pal4(float x) {
        int a = at(x, 0), b = at(x, 1);
        return new int[]{a, mix(a, 0xFFFFFF, 0.4f), mix(b, 0xFFFFFF, 0.75f), b};
    }

    // DPB mod 1.0.33: complementario de c (tono girado 180 grados, misma saturacion y brillo) / ejecutor: cliente (AttackLines) /
    // forzar: cualquier /dpbvfx lines de los ataques nuevos (inkx, charge, crown, zap, atom, uiring)
    static int comp(int c) {
        float r = (c >> 16 & 255) / 255f, g = (c >> 8 & 255) / 255f, b = (c & 255) / 255f;
        float mx = Math.max(r, Math.max(g, b)), mn = Math.min(r, Math.min(g, b));
        return (int) ((mx + mn - r) * 255) << 16 | (int) ((mx + mn - g) * 255) << 8 | (int) ((mx + mn - b) * 255);
    }

    static int mix(int a, int b, float k) {
        int r = (int) Mth.lerp(k, a >> 16 & 255, b >> 16 & 255), g = (int) Mth.lerp(k, a >> 8 & 255, b >> 8 & 255), l = (int) Mth.lerp(k, a & 255, b & 255);
        return r << 16 | g << 8 | l;
    }
}
