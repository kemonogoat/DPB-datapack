package dpb.core;

import com.mojang.logging.LogUtils;
import net.minecraft.resources.ResourceLocation;
import org.slf4j.Logger;

/** Constantes compartidas por todas las secciones del mod. */
public final class Dpb {
    public static final String MODID = "dpb";
    /** Espacio de nombres de las texturas y del paquete de red de los VFX (heredado de DPB AI: las funciones y los assets lo usan). */
    public static final String VFX_NAMESPACE = "dpb_ai";
    /** Espacio de nombres de las funciones (data/dke). */
    public static final String FUNCTIONS_NAMESPACE = "dke";
    public static final Logger LOG = LogUtils.getLogger();

    private Dpb() {}

    public static ResourceLocation id(String path) {
        return ResourceLocation.fromNamespaceAndPath(MODID, path);
    }
}
