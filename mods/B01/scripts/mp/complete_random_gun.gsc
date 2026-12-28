#include maps\mp\_utility;
#include maps\mp\gametypes\_hud_util;
#include common_scripts\utility;

/*
 * Gun Game Preset: "Complete Random"
 * Tiers (24 total):
 *   4 Pistols -> 3 Shotguns -> 4 SMGs -> 4 Assault Rifles
 *   -> 3 LMGs -> 2 Snipers -> 2 Launchers
 *   -> Base Crossbow -> Ballistic Knife
 * Every gun (except Base Crossbow & Ballistic Knife) gets 1 random valid attachment.
 * BO2 weapons get 1 random non-DLC MP camo (indices 1..16).
 * Toggle via dvar: set gun_complete_random 1 (default) / 0
 */

init()
{
    if ( getDvar( "g_gametype" ) != "gun" )
        return;

    if ( getGameTypeSetting( "gunSelection" ) != 3 )
        return;

    level thread setup_complete_random_progression();
    level thread on_player_connect();
}

setup_complete_random_progression()
{
    // Wait a frame so gun.gsc finishes building its default level.gunprogression
    wait 0.05;

    if ( !isDefined( level.gunprogression ) )
        level.gunprogression = [];

    prog = [];

    // 4 Pistols (all BO1 + BO2 single pistols)
    pistols = [];
    pistols[pistols.size] = make_entry( "bo1_asp_mp", [] );
    pistols[pistols.size] = make_entry( "bo1_cz75_mp", array( "extclip", "silencer", "reflex" ) );
    pistols[pistols.size] = make_entry( "bo1_m1911_mp", array( "extclip", "silencer", "reflex" ) );
    pistols[pistols.size] = make_entry( "bo1_makarov_mp", array( "extclip", "silencer", "reflex" ) );
    pistols[pistols.size] = make_entry( "bo1_python_mp", [] );
    pistols[pistols.size] = make_entry( "kard_mp", array( "reflex", "extclip", "steadyaim", "extbarrel", "fmj", "dualclip", "silencer", "tacknife", "dw" ) );
    pistols[pistols.size] = make_entry( "fnp45_mp", array( "reflex", "extclip", "steadyaim", "extbarrel", "fmj", "dualclip", "silencer", "tacknife", "dw" ) );
    pistols[pistols.size] = make_entry( "beretta93r_mp", array( "reflex", "extclip", "steadyaim", "extbarrel", "fmj", "dualclip", "silencer", "tacknife", "dw" ) );
    pistols[pistols.size] = make_entry( "judge_mp", array( "reflex", "steadyaim", "extbarrel", "fmj", "dualclip", "silencer", "tacknife", "dw" ) );
    pistols[pistols.size] = make_entry( "fiveseven_mp", array( "reflex", "extclip", "steadyaim", "extbarrel", "fmj", "dualclip", "silencer", "tacknife", "dw" ) );
    prog = add_random_from_pool( prog, pistols, 4 );

    // 3 Shotguns (all BO1 + BO2 shotguns)
    shotguns = [];
    shotguns[shotguns.size] = make_entry( "bo1_hs10_mp", [] );
    shotguns[shotguns.size] = make_entry( "bo1_ithaca_mp", [] );
    shotguns[shotguns.size] = make_entry( "bo1_rottweil72_mp", [] );
    shotguns[shotguns.size] = make_entry( "bo1_spas_mp", array( "silencer" ) );
    shotguns[shotguns.size] = make_entry( "870mcs_mp", array( "reflex", "extbarrel", "dualclip", "steadyaim", "stalker", "silencer", "extclip", "fastads", "mms" ) );
    shotguns[shotguns.size] = make_entry( "srm1216_mp", array( "reflex", "extbarrel", "dualclip", "steadyaim", "stalker", "silencer", "extclip", "fastads", "mms" ) );
    shotguns[shotguns.size] = make_entry( "saiga12_mp", array( "reflex", "extbarrel", "dualclip", "steadyaim", "stalker", "silencer", "extclip", "fastads", "mms" ) );
    shotguns[shotguns.size] = make_entry( "ksg_mp", array( "reflex", "extbarrel", "dualclip", "steadyaim", "stalker", "silencer", "extclip", "fastads", "mms" ) );
    prog = add_random_from_pool( prog, shotguns, 4 );

    // 4 SMGs (all BO1 + BO2 SMGs)
    smgs = [];
    smgs[smgs.size] = make_entry( "bo1_ak74u_mp", array( "dualclip", "holo", "extclip", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_kiparis_mp", array( "holo", "extclip", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_mac11_mp", array( "holo", "extclip", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_mp5k_mp", array( "holo", "extclip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_mpl_mp", array( "dualclip", "holo", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_pm63_mp", array( "extclip", "grip", "rf" ) );
    smgs[smgs.size] = make_entry( "bo1_skorpion_mp", array( "extclip", "grip", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_spectre_mp", array( "holo", "extclip", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "bo1_uzi_mp", array( "holo", "extclip", "grip", "reflex", "rf", "silencer" ) );
    smgs[smgs.size] = make_entry( "mp7_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    smgs[smgs.size] = make_entry( "evoskorpion_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    smgs[smgs.size] = make_entry( "pdw57_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    smgs[smgs.size] = make_entry( "qcw05_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    smgs[smgs.size] = make_entry( "insas_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    smgs[smgs.size] = make_entry( "vector_mp", array( "reflex", "steadyaim", "silencer", "dualclip", "holo", "grip", "fastads", "fmj", "extbarrel", "rangefinder", "stalker", "extclip", "sf", "rf", "mms" ) );
    prog = add_random_from_pool( prog, smgs, 4 );

    // 4 Assault Rifles (all BO1 + BO2 ARs)
    ars = [];
    ars[ars.size] = make_entry( "bo1_ak47_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_aug_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_commando_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_enfield_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_famas_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_fnfal_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_g11_mp", [] );
    ars[ars.size] = make_entry( "bo1_galil_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_m14_mp", array( "acog", "holo", "extclip", "grip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "bo1_m16_mp", array( "acog", "dualclip", "holo", "extclip", "reflex", "silencer" ) );
    ars[ars.size] = make_entry( "xm8_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "scar_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "an94_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "sig556_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "type95_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "sa58_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "saritch_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "hk416_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    ars[ars.size] = make_entry( "tar21_mp", array( "reflex", "fastads", "dualclip", "acog", "grip", "stalker", "rangefinder", "steadyaim", "sf", "holo", "silencer", "fmj", "dualoptic", "extclip", "mms" ) );
    prog = add_random_from_pool( prog, ars, 4 );

    // 3 LMGs (all BO1 + BO2 LMGs)
    lmgs = [];
    lmgs[lmgs.size] = make_entry( "bo1_hk21_mp", array( "acog", "holo", "extclip", "ir", "reflex" ) );
    lmgs[lmgs.size] = make_entry( "bo1_m60_mp", array( "acog", "holo", "extclip", "grip", "ir", "reflex" ) );
    lmgs[lmgs.size] = make_entry( "bo1_rpk_mp", array( "acog", "holo", "extclip", "ir", "reflex" ) );
    lmgs[lmgs.size] = make_entry( "bo1_stoner63_mp", array( "acog", "holo", "extclip", "ir", "reflex" ) );
    lmgs[lmgs.size] = make_entry( "mk48_mp", array( "holo", "grip", "fmj", "reflex", "fastads", "rangefinder", "stalker", "acog", "steadyaim", "silencer", "vzoom", "extclip", "dualoptic", "rf", "ir" ) );
    lmgs[lmgs.size] = make_entry( "qbb95_mp", array( "holo", "grip", "fmj", "reflex", "fastads", "rangefinder", "stalker", "acog", "steadyaim", "silencer", "vzoom", "extclip", "dualoptic", "rf", "ir" ) );
    lmgs[lmgs.size] = make_entry( "lsat_mp", array( "holo", "grip", "fmj", "reflex", "fastads", "rangefinder", "stalker", "acog", "steadyaim", "silencer", "vzoom", "extclip", "dualoptic", "rf", "ir" ) );
    lmgs[lmgs.size] = make_entry( "hamr_mp", array( "holo", "grip", "fmj", "reflex", "fastads", "rangefinder", "stalker", "acog", "steadyaim", "silencer", "vzoom", "extclip", "dualoptic", "rf", "ir" ) );
    prog = add_random_from_pool( prog, lmgs, 3 );

    // 2 Snipers (all BO1 + BO2 snipers)
    snipers = [];
    snipers[snipers.size] = make_entry( "bo1_dragunov_mp", array( "acog", "extclip", "ir", "silencer", "vzoom" ) );
    snipers[snipers.size] = make_entry( "bo1_l96a1_mp", array( "acog", "extclip", "ir", "silencer", "vzoom" ) );
    snipers[snipers.size] = make_entry( "bo1_psg1_mp", array( "acog", "extclip", "ir", "silencer", "vzoom" ) );
    snipers[snipers.size] = make_entry( "bo1_wa2000_mp", array( "acog", "extclip", "ir", "silencer", "vzoom" ) );
    snipers[snipers.size] = make_entry( "ballista_mp", array( "silencer", "swayreduc", "vzoom", "dualclip", "fmj", "acog", "extclip", "steadyaim", "ir", "is" ) );
    snipers[snipers.size] = make_entry( "svu_mp", array( "silencer", "swayreduc", "vzoom", "dualclip", "fmj", "acog", "extclip", "steadyaim", "ir" ) );
    snipers[snipers.size] = make_entry( "dsr50_mp", array( "silencer", "swayreduc", "vzoom", "dualclip", "fmj", "acog", "extclip", "steadyaim", "ir" ) );
    snipers[snipers.size] = make_entry( "as50_mp", array( "silencer", "swayreduc", "vzoom", "dualclip", "fmj", "acog", "extclip", "steadyaim", "ir" ) );
    prog = add_random_from_pool( prog, snipers, 2 );

    // 2 Launchers (all kill-capable BO1 + BO2 launchers; excludes FHJ-18 lock-on only)
    launchers = [];
    launchers[launchers.size] = make_entry( "bo1_china_lake_mp", [] );
    launchers[launchers.size] = make_entry( "bo1_m202_flash_mp", [] );
    launchers[launchers.size] = make_entry( "bo1_m72_law_mp", [] );
    launchers[launchers.size] = make_entry( "bo1_rpg_mp", [] );
    launchers[launchers.size] = make_entry( "smaw_mp", [] );
    launchers[launchers.size] = make_entry( "usrpg_mp", [] );
    launchers[launchers.size] = make_entry( "m32_wager_mp", [] );
    prog = add_random_from_pool( prog, launchers, 2 );

    // Final 2 tiers: Base Crossbow -> Ballistic Knife
    prog = add_progression_weapon( prog, "crossbow_mp", false );
    prog = add_progression_weapon( prog, "knife_ballistic_mp", false );

    // Replace Gun Game progression and update UI tier count + scorelimit (25 tiers * 10 pts = 250)
    apply_progression_and_limits( prog );

    level.complete_random_camo_map = [];
    for ( i = 0; i < prog.size; i++ )
    {
        wname = prog[i].names[0];
        if ( !is_bo1_weapon( wname ) )
        {
            // Non-DLC BO2 MP camos: indices 1..16
            // 1..9 base pattern, 10 carbon fiber, 11..14 base pattern, 15 gold, 16 diamond
            level.complete_random_camo_map[wname] = randomIntRange( 1, 17 );
        }
    }
    level.complete_random_ready = true;

    // Re-apply after prematch so nothing in gun.gsc/globallogic resets scorelimit back to 200
    level waittill( "prematch_over" );
    apply_progression_and_limits( prog );
    iprintln( "^2Complete Random: ^7" + prog.size + " weapons (scorelimit " + ( prog.size * 10 ) + ")" );
}

apply_progression_and_limits( prog )
{
    level.gunprogression = prog;
    new_limit = prog.size * 10;
    level.scorelimit = new_limit;
    level.scorelimitoverride = new_limit;
    registerScoreLimit( new_limit, new_limit );
    setDvar( "ui_weapon_tiers", prog.size );
    setDvar( "scr_gun_scorelimit", new_limit );
    setDvar( "g_scorelimit", new_limit );
}

make_entry( base_name, atts )
{
    s = spawnStruct();
    s.base = base_name;
    s.atts = atts;
    return s;
}

add_random_from_pool( prog, pool, count )
{
    shuffled = array_randomize( pool );
    if ( count > shuffled.size )
        count = shuffled.size;

    for ( i = 0; i < count; i++ )
    {
        entry = shuffled[i];
        wname = entry.base;
        if ( isDefined( entry.atts ) && entry.atts.size > 0 )
        {
            att = entry.atts[ randomInt( entry.atts.size ) ];
            wname = wname + "+" + att;
        }
        prog = add_progression_weapon( prog, wname, true );
    }
    return prog;
}

add_progression_weapon( prog, wname, allow_camo )
{
    item = spawnStruct();
    item.names = [];
    item.names[0] = wname;
    item.allow_camo = allow_camo;
    prog[prog.size] = item;
    return prog;
}

is_bo1_weapon( wname )
{
    return getSubStr( wname, 0, 4 ) == "bo1_";
}

on_player_connect()
{
    for ( ;; )
    {
        level waittill( "connected", player );
        player thread watch_camo_apply();
    }
}

watch_camo_apply()
{
    self endon( "disconnect" );

    for ( ;; )
    {
        self waittill_any( "spawned_player", "weapon_change" );
        wait 0.05;

        if ( !isAlive( self ) )
            continue;
        if ( !isDefined( level.complete_random_ready ) )
            continue;

        cur = self getCurrentWeapon();
        if ( !isDefined( cur ) || cur == "none" || cur == "" )
            continue;
        if ( is_bo1_weapon( cur ) )
            continue;
        if ( cur == "crossbow_mp" || cur == "knife_ballistic_mp" )
            continue;

        // Avoid re-giving if we already applied camo to this exact weapon instance
        if ( isDefined( self.cr_last_camo_wpn ) && self.cr_last_camo_wpn == cur )
            continue;

        if ( isDefined( level.complete_random_camo_map[cur] ) )
        {
            camo_idx = level.complete_random_camo_map[cur];
            opts = self calcWeaponOptions( camo_idx, 0, 0, 0, 0 );
            ammo_clip = self getWeaponAmmoClip( cur );
            ammo_stock = self getWeaponAmmoStock( cur );
            self takeWeapon( cur );
            self giveWeapon( cur, 0, opts );
            self setWeaponAmmoClip( cur, ammo_clip );
            self setWeaponAmmoStock( cur, ammo_stock );
            self switchToWeaponImmediate( cur );
            self.cr_last_camo_wpn = cur;
        }
    }
}
