/* zf_shim.c - linker glue for the zyberflux reconstruction.
 *
 * zf_weapon_control_shoot_torpedo() is referenced by zf_game_loop.c but
 * its definition is missing from this source snapshot (the torpedo
 * weapon was dropped from src/Makefile DEPS and the function vanished
 * with it).  Observed shipped behaviour: weapon slot 5 exists but fires
 * nothing, so the no-op stub below matches the released game.  */
void
zf_weapon_control_shoot_torpedo(void)
{
    /* torpedo module not present in the shipped build */
}
