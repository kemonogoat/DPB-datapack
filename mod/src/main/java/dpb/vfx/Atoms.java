package dpb.vfx;

import java.util.HashSet;
import java.util.Set;

/**
 * DPB mod 1.0.16: proyectiles del dragon que el cliente dibuja como un atomo (Fx.ATOM): ids de entidad. Sus mixins ocultan el
 * modelo de la carga ignea (EntityRenderDispatcherMixin) y su estela de particulas (HurtingProjectileMixin).
 */
public final class Atoms {
    public static final Set<Integer> IDS = new HashSet<>();

    private Atoms() {}
}
