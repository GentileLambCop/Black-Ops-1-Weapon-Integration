Black Ops 1 Weapon Integration

Load Black Ops 1 Weapon Integration from the BO2 Mods menu.
This folder includes the 361 custom BO1 image files in `images`. For this package to display correctly, copy those `.iwi` files into `%LOCALAPPDATA%\Plutonium\storage\t6\images` (create the folder if needed); Plutonium loads custom images from shared storage, not from this package subfolder.
All 42 BO1 Multiplayer weapon definitions are included in their corresponding T6 Create-a-Class categories.
The stock T6 statstable drives the class menu and random bot weapon pool; the mod adds unique localized weapon labels and descriptions.
Weapon descriptions are concise original summaries of the BO1 models' roles; class-menu ratings use BO1 fire interval, damage and falloff, spread, recoil, and sway tunings rather than inherited T6 values.
Create-a-Class attachment selection remains disabled because unique BO1 attachment classifications are not verified; random Gun Game attachments apply only to BO2 weapons.
The port uses converted BO1 models and all nonempty BO1 Multiplayer viewmodel animations found in the verified extraction.
The combined soundbank maps 169 animation notetracks (115 use weapon-specific samples and 54 use generic BO1 Foley where an exact sample was unavailable). Commando has no weapon-specific WAVs in the supplied exports.
Magazine insert/remove notetracks use same-length native T6 magazine Foley aliases; actual playback still needs in-game confirmation. Other BO1 animation events retain their mapped BO1 samples. The dual CZ75 links its converted left-hand weapon and uses T6 dual-wield flags.
Magazine size, base damage, fire cadence, and supported reload timings are copied from the BO1 weapon definitions. T6-only damage tiers absent from BO1 are cleared; the HK21 retains its BO1 30-round magazine and T6 MK48 reserve-ammo pool.
Each weapon also uses the BO1 fireType (for example, Single Shot or 3-Round Burst) instead of inheriting its T6 base firing mode.
SPAS-12 is configured as semi-automatic: Single Shot, a 0.192-second firing interval, zero hold-fire delay, and the BO1 non-pump player animation type.
When an unambiguous unsuppressed BO1 player-fire sample is available, its alias uses only that sample; otherwise the compatible T6 base sound is retained.
Sniper weapons retain compatible T6 scope-overlay shaders and reticles; the RPG-7 uses its separate BO1 loaded-rocket model and both launchers retain their T6 world-round models.
T5 environment-map textures are not substituted for T6 ambient-occlusion maps.
No bo1_weapon post-spawn grant is used, so a selected custom class is not replaced.
Use only in local/private Multiplayer or on servers you control. Never use public matchmaking.
Each weapon uses its original transparent BO1 Create-a-Class preview image, converted to a collision-safe T6 image with both standard and _big stock-state T6 weapon-preview materials. Create-a-Class attachments remain disabled because unique BO1 classifications are not verified.

BO1 Multiplayer weapon names:
  bo1_ak47_mp
  bo1_ak74u_mp
  bo1_asp_mp
  bo1_aug_mp
  bo1_china_lake_mp
  bo1_commando_mp
  bo1_cz75_mp
  bo1_cz75dw_mp
  bo1_cz75lh_mp
  bo1_dragunov_mp
  bo1_enfield_mp
  bo1_famas_mp
  bo1_fnfal_mp
  bo1_g11_mp
  bo1_galil_mp
  bo1_hk21_mp
  bo1_hs10_mp
  bo1_ithaca_mp
  bo1_kiparis_mp
  bo1_l96a1_mp
  bo1_m14_mp
  bo1_m16_mp
  bo1_m1911_mp
  bo1_m202_flash_mp
  bo1_m60_mp
  bo1_m72_law_mp
  bo1_mac11_mp
  bo1_makarov_mp
  bo1_mp5k_mp
  bo1_mpl_mp
  bo1_pm63_mp
  bo1_psg1_mp
  bo1_python_mp
  bo1_rottweil72_mp
  bo1_rpg_mp
  bo1_rpk_mp
  bo1_skorpion_mp
  bo1_spas_mp
  bo1_spectre_mp
  bo1_stoner63_mp
  bo1_uzi_mp
  bo1_wa2000_mp

Converted BO1 texture images: 319 T6 IWI files.
Gun Game Settings > Weapon Selection: choose Normal for the stock BO2 Gun Game progression, or Random for the mixed BO1/BO2 progression.
Random Gun Game uses 20 tiers: 3 pistols, 2 shotguns, 3 SMGs, 3 assault rifles, 2 LMGs, 3 snipers, 2 launchers, then Crossbow and Ballistic Knife. Each tier mixes BO1 and BO2 weapons from its category except the two launcher tiers, which use the stock Gun Game SMAW and USRPG launchers to avoid launcher kill events that did not advance progression. Random compatible attachments are added only to BO2 firearms; BO1 weapons receive no random attachment, launchers have none, and the final two weapons stay fixed.
