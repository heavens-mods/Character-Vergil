local sf2 = require("sf2")
local subtitles = require("subtitles")

local voice_enabled = sf2.settings.toggle {
    id = "vergil_voice",
    label = sf2.text.get("setting.vergil_voice"),
    description = sf2.text.get("setting.vergil_voice_description"),
    default = true,
}

local grunts_mode = sf2.settings.choice {
    id = "vergil_grunts",
    label = sf2.text.get("setting.vergil_grunts"),
    description = sf2.text.get("setting.vergil_grunts_description"),
    choices = {
        { id = "player",  label = sf2.text.get("setting.vergil_grunts_player") },
        { id = "replace", label = sf2.text.get("setting.vergil_grunts_replace") },
        { id = "off",     label = sf2.text.get("setting.vergil_grunts_off") },
    },
    default = "player",
}

local voice_volume = sf2.settings.choice {
    id = "vergil_voice_volume",
    label = sf2.text.get("setting.vergil_voice_volume"),
    description = sf2.text.get("setting.vergil_voice_volume_description"),
    choices = {
        { id = "50",  label = "50%" },
        { id = "75",  label = "75%" },
        { id = "100", label = "100%" },
        { id = "125", label = "125%" },
        { id = "150", label = "150%" },
        { id = "175", label = "175%" },
        { id = "200", label = "200%" },
    },
    default = "100",
}

local volume_scales = {
    ["50"]  = 0.50,
    ["75"]  = 0.75,
    ["100"] = 1.00,
    ["125"] = 1.25,
    ["150"] = 1.50,
    ["175"] = 1.75,
    ["200"] = 2.00,
}

local function load_clips(names)
    local list = {}
    for _, name in ipairs(names) do
        list[#list + 1] = sf2.assets.audio("audio/" .. name)
    end
    return list
end

local crit_clips = load_clips({ "crit_1", "crit_2", "crit_3", "crit_4", "crit_5", "crit_6" })
local combo_clips = {
    [5]  = load_clips({ "combo_5a", "combo_5b" }),
    [6]  = load_clips({ "combo_6a", "combo_6b" }),
    [7]  = load_clips({ "combo_7a", "combo_7b" }),
    [8]  = load_clips({ "combo_8a", "combo_8b" }),
    [9]  = load_clips({ "combo_9a", "combo_9b" }),
    [10] = load_clips({ "combo_10a", "combo_10b", "combo_10c" }),
}
local win_clips = load_clips({ "win_1", "win_2", "win_3", "win_4", "win_5" })
local lose_clips = load_clips({ "lose_1", "lose_2", "lose_3", "lose_4", "lose_5" })

local light_atk_clips = load_clips({ "grunt_atk_1", "grunt_atk_2", "grunt_atk_3", "grunt_atk_4", "grunt_atk_5", "grunt_atk_7" })
local heavy_atk_clips = load_clips({ "grunt_atk_5", "grunt_atk_6", "grunt_atk_7", "grunt_atk_8" })
local jump_clips = load_clips({ "grunt_jmp_1", "grunt_jmp_2", "grunt_jmp_3" })
local hit_clips = load_clips({ "grunt_hit_1", "grunt_hit_2", "grunt_hit_3", "grunt_hit_4", "grunt_hit_5" })
local ko_clip = sf2.assets.audio("audio/grunt_ko_1")

-- Optional full native male grunt replacement (active when vergil_grunts == "replace", works in Dojo & Local Versus too)
local native_sound_swaps = {
    { "snd_m_pl_attack1",   light_atk_clips[1] },
    { "snd_m_pl_attack2",   light_atk_clips[2] },
    { "snd_m_pl_attack3",   light_atk_clips[3] },
    { "snd_m_pl_attack4",   light_atk_clips[4] },
    { "snd_m_pl_attack5",   heavy_atk_clips[2] },
    { "snd_m_pl_attack6",   heavy_atk_clips[4] },
    { "snd_m_pl_jump1",     jump_clips[1] },
    { "snd_m_pl_jump2",     jump_clips[2] },
    { "snd_m_pl_jump3",     jump_clips[3] },
    { "snd_m_pl_hit2",      hit_clips[2] },
    { "snd_m_cough",        hit_clips[3] },
    { "snd_low_pl_attack1", light_atk_clips[1] },
    { "snd_low_pl_attack2", light_atk_clips[2] },
    { "snd_low_pl_attack3", light_atk_clips[3] },
    { "snd_low_pl_attack4", light_atk_clips[4] },
    { "snd_low_pl_attack5", heavy_atk_clips[2] },
    { "snd_low_pl_attack6", heavy_atk_clips[4] },
    { "snd_low_pl_jump1",   jump_clips[1] },
    { "snd_low_pl_jump2",   jump_clips[2] },
    { "snd_low_pl_jump3",   jump_clips[3] },
    { "snd_low_pl_hit1",    hit_clips[1] },
    { "snd_low_pl_hit2",    hit_clips[2] },
    { "snd_low_pl_hit3",    hit_clips[4] },
    { "snd_low_pl_hit4",    hit_clips[5] },
    { "snd_low_pl_death",   ko_clip },
}

for i = 1, #native_sound_swaps do
    local entry = native_sound_swaps[i]
    sf2.assets.replace {
        sound = entry[1],
        replacement = entry[2],
        setting = grunts_mode,
        choice = "replace",
    }
end

local light_attack_moves = {
    ["AirPunch"]=true, ["ArcaneMartialArtProjectileFlight"]=true, ["ArcaneMartialArtProjectileStart"]=true, ["ArcaneMartialArtPunchHitBox"]=true, ["BackKick"]=true, ["BatonsLowSlash"]=true,
    ["BatonsSlash"]=true, ["Bomb"]=true, ["BombElixir"]=true, ["BombGuardian"]=true, ["BombSentinel"]=true, ["ButcherEarthquakeStart"]=true,
    ["ChakramFly"]=true, ["CircularSawFly"]=true, ["ClawsLowSlash"]=true, ["ClawsSlash"]=true, ["ComboSphere3Start"]=true, ["CompositeScytheLowSlash"]=true,
    ["CompositeScytheSlash"]=true, ["CompositeSpearLowSlash"]=true, ["CompositeSpearSlash"]=true, ["CompositeSpearStartStance-Right"]=true, ["CompositeStaffStartStance-Right"]=true, ["CompositeSwordLowSlash"]=true,
    ["CompositeSwordSlash"]=true, ["DaggersLowSlash"]=true, ["DaggersSlash"]=true, ["DirectorEarthquakeStart"]=true, ["DirectorIcePinsMiddle_1"]=true, ["DirectorIcePinsMiddle_2"]=true,
    ["DirectorPerkHungerClaws"]=true, ["DirectorRatWaveMiddle"]=true, ["DirectorTeleportationEnd"]=true, ["DirectorWaterBallMiddle"]=true, ["DirectorWaterBallStart"]=true, ["DodgeKick"]=true,
    ["DodgeReverseKick"]=true, ["EarthStrikeMiddle"]=true, ["ElbowStrike"]=true, ["EnergyballMiddle"]=true, ["EnergyballStart"]=true, ["FansLowSlash"]=true,
    ["FansSlash"]=true, ["FirePillarMiddle"]=true, ["FireSplashMiddle"]=true, ["FireballMiddle"]=true, ["FireballStart"]=true, ["Fireball_2Middle"]=true,
    ["Fireball_2Start"]=true, ["FlowerRootStunStart"]=true, ["FrontKick"]=true, ["FuturistRayExtenderStart"]=true, ["FuturistRayStart"]=true, ["GiantSwordLowSlash"]=true,
    ["GiantSwordSlash"]=true, ["GlaiveLowSlash"]=true, ["GlaiveSlash"]=true, ["GlaivebowArrowMiddle"]=true, ["GlaivebowArrowStart"]=true, ["GroundPunchEarthquakeStart"]=true,
    ["HermitStormMiddle0"]=true, ["HermitStormMiddle0PVP"]=true, ["HermitStormMiddle150"]=true, ["HermitStormMiddle150PvP"]=true, ["HermitStormMiddle300"]=true, ["HermitStormMiddle300PvP"]=true,
    ["HermitStormMiddle400"]=true, ["HermitStormMiddle400PvP"]=true, ["HighKick"]=true, ["HighKneeUp"]=true, ["HighPunch"]=true, ["HunterClawsLowSlash"]=true,
    ["HunterClawsSlash"]=true, ["IcePinsMiddle_1"]=true, ["IcePinsMiddle_2"]=true, ["IceballMiddle"]=true, ["IceballStart"]=true, ["KaliHitShroutEnd"]=true,
    ["KatanaLowSlash"]=true, ["KatanaSlash"]=true, ["KatarsHighPunch"]=true, ["KatarsLowPunch"]=true, ["KnivesLowSlash"]=true, ["KnivesSlash"]=true,
    ["KnucklesHighPunch"]=true, ["KnucklesLowPunch"]=true, ["KunaiFly"]=true, ["KunaiOfWindFly"]=true, ["KusarigamaLowSlash"]=true, ["KusarigamaSlash"]=true,
    ["LightingChain150"]=true, ["LightingChain300"]=true, ["LightingChain400"]=true, ["LightingChain50"]=true, ["LightningArrowMiddle"]=true, ["LightningArrowStart"]=true,
    ["LowKick"]=true, ["LowPunch"]=true, ["MassBombMiddle"]=true, ["MineIdle"]=true, ["MineIdleBot"]=true, ["MinePlayer"]=true,
    ["MineStart"]=true, ["MineStartBot"]=true, ["MonkKatarLowPunch"]=true, ["MonkKatarsHighPunch"]=true, ["MushroomCloudAttack"]=true, ["MusketShotMiddle"]=true,
    ["MusketShotStart"]=true, ["NeedlesFlyDown"]=true, ["NeedlesFlyMiddle"]=true, ["NeedlesFlyUp"]=true, ["NunchakuLowSlash"]=true, ["NunchakuSlash"]=true,
    ["NunchakuStartStance-Right"]=true, ["OneHandedSwordLowSlash"]=true, ["OneHandedSwordSlash"]=true, ["PerkHungerClaws"]=true, ["PowerFistsHighPunch"]=true, ["PowerFistsLowPunch"]=true,
    ["PowerFistsStart"]=true, ["RULE_ENERGY_PILLAR_X-110"]=true, ["RULE_ENERGY_PILLAR_X-200"]=true, ["RULE_ENERGY_PILLAR_X-50"]=true, ["RULE_ENERGY_PILLAR_X0"]=true, ["RULE_ENERGY_PILLAR_X110"]=true,
    ["RULE_ENERGY_PILLAR_X200"]=true, ["RULE_ENERGY_PILLAR_X50"]=true, ["RakshasBlast"]=true, ["RangedBlasterBullet"]=true, ["RangedBlasterPlayer"]=true, ["RangedBlasterRedPlayer"]=true,
    ["RangedCircularSawPlayer"]=true, ["RangedCircularSawWeapon"]=true, ["RangedKunaiOfWindWeapon"]=true, ["RangedKunaiPlayer"]=true, ["RangedKunaiWeapon"]=true, ["RangedNeedlesPlayer"]=true,
    ["RangedNeedlesWeaponDown"]=true, ["RangedNeedlesWeaponMiddle"]=true, ["RangedNeedlesWeaponUp"]=true, ["RangedShurikenPlayer"]=true, ["RangedShurikenWeapon"]=true, ["RatWaveMiddle"]=true,
    ["RifleLowSlash"]=true, ["RifleShot2Middle"]=true, ["RifleShot2Start"]=true, ["RifleShotMiddle"]=true, ["RifleShotStart"]=true, ["RifleSlash"]=true,
    ["RifleStartStance-Right"]=true, ["RootPotionAttack"]=true, ["RootPotionTriggerFly"]=true, ["RootStunStart"]=true, ["RuleEarthquakeHit"]=true, ["SaiLowSpit"]=true,
    ["SaiSpit"]=true, ["SaturnBlasterModelStrike"]=true, ["SaturnProjectileStart1"]=true, ["SaturnProjectileStart2"]=true, ["ScytheStartStance-Right"]=true, ["ShadowHelpEnd"]=true,
    ["ShogunWakidzashi"]=true, ["ShortUpwardElbowStrike"]=true, ["ShurikenFly"]=true, ["SicklesLowSlash"]=true, ["SicklesSlash"]=true, ["SkullFly"]=true,
    ["SpearLowSlash"]=true, ["SpearSlash"]=true, ["SpearStartStance-Right"]=true, ["Sphere1Middle"]=true, ["Sphere1Start"]=true, ["Sphere2Middle"]=true,
    ["Sphere2Start"]=true, ["Sphere3Middle"]=true, ["StaffLowSlash"]=true, ["StaffSlash"]=true, ["StaffStartStance-Right"]=true, ["SuckerKick"]=true,
    ["SunBallMiddle"]=true, ["SunBallStart"]=true, ["Sweep"]=true, ["SwordsLowSlash"]=true, ["SwordsSlash"]=true, ["TitanGiantSwordLowSlash"]=true,
    ["TitanGiantSwordSlash"]=true, ["TitanHeadBlow"]=true, ["TitanKick"]=true, ["TitanLowKick"]=true, ["TitansHarpoonFly"]=true, ["TitansHarpoonPlayerMiddle"]=true,
    ["TitansHarpoonPlayerStart"]=true, ["TitansHarpoonPlayerStrike"]=true, ["TitansHarpoonWeapon"]=true, ["TonfaLowSlash"]=true, ["TonfaShotLowMiddle"]=true, ["TonfaShotLowStart"]=true,
    ["TonfaSlash"]=true, ["TridentStartStance-Right"]=true, ["TwoHandedLowSlash"]=true, ["TwoHandedSlash"]=true, ["VerticalGustEnd"]=true, ["WaterBallMiddle"]=true,
    ["WaterBallStart"]=true, ["WaterWaveMiddle"]=true, ["WidowTeleportationEnd"]=true,
}
local heavy_attack_moves = {
    ["AbilityBuffPotionPlayer"]=true, ["AbilityGateKeeperPowerField"]=true, ["AbilityRootPotionPlayer"]=true, ["AbilitySporeOfDecayMiddle"]=true, ["AbilitySporeOfDecayPlayer"]=true, ["AbilitySporeOfDecayStart"]=true,
    ["ArcaneMartialArtPunchPlayer"]=true, ["AssistantBigMagariYariStart"]=true, ["AssistantBigNaginataPlayer"]=true, ["AssistantBigNaginataStart"]=true, ["AssistantLeave"]=true, ["AssistantLongKatanaEnd"]=true,
    ["AssistantLongKatanaPlayer"]=true, ["AssistantUniqGlaiveEnd"]=true, ["AxeKick"]=true, ["AxeKickOld"]=true, ["AxesDoubleSlash"]=true, ["AxesHeavySlash"]=true,
    ["AxesLowSlash"]=true, ["AxesSlash"]=true, ["AxesSpinningSlash"]=true, ["AxesSuperSlash"]=true, ["AxesUpperSlash"]=true, ["BackFlipKick"]=true,
    ["BatonsDoubleSlash"]=true, ["BatonsHeavySlash"]=true, ["BatonsSpinningSlash"]=true, ["BatonsSuperSlash"]=true, ["BatonsUpperSlash"]=true, ["BattleHammersSuperSlash"]=true,
    ["BigSwordsSuperSlash"]=true, ["BlacknessGraspAbilityHandMove"]=true, ["BlacknessGraspAbilityPlayer"]=true, ["ButcherKnivesSuperSlash"]=true, ["ChineseSabersSuperSlash"]=true, ["ChineseSwordsSuperSlash"]=true,
    ["ClawsDoubleSlash"]=true, ["ClawsHeavySlash"]=true, ["ClawsSpinningSlash"]=true, ["ClawsSuperSlash"]=true, ["ClawsUpperSlash"]=true, ["ComboSphere3Player"]=true,
    ["CompositeScytheDoubleSlash"]=true, ["CompositeScytheHeavySlash"]=true, ["CompositeScytheSpinningSlash"]=true, ["CompositeScytheSuperSlash"]=true, ["CompositeScytheUpperSlash"]=true, ["CompositeSpearDoubleSlash"]=true,
    ["CompositeSpearHeavySlash"]=true, ["CompositeSpearSpinningSlash"]=true, ["CompositeSpearSuperSlash"]=true, ["CompositeSpearUpperSlash"]=true, ["CompositeStaffSuperSlash"]=true, ["CompositeSwordDoubleSlash"]=true,
    ["CompositeSwordHeavySlash"]=true, ["CompositeSwordSpinningSlash"]=true, ["CompositeSwordSuperSlash"]=true, ["CompositeSwordUpperSlash"]=true, ["CrescentKnivesSuperSlash"]=true, ["CudgelSuperSlash"]=true,
    ["DaggersDoubleSlash"]=true, ["DaggersHeavySlash"]=true, ["DaggersSpinningSlash"]=true, ["DaggersSuperSlash"]=true, ["DaggersUpperSlash"]=true, ["DirectorHoaxenSpikeStrikePlayer"]=true,
    ["DirectorMagicFearRayStart"]=true, ["DirectorMagicWarAbilityPlayer"]=true, ["DirectorPerkFearRayPlayer"]=true, ["DirectorPerkHungerClawsPlayer"]=true, ["DirectorRatWavePlayer"]=true, ["DoubleJumpKick"]=true,
    ["DoublePunch"]=true, ["DoubleScytheDoubleSlash"]=true, ["DoubleScytheHeavySlash"]=true, ["DoubleScytheLowSlash"]=true, ["DoubleScytheSlash"]=true, ["DoubleScytheSpinningSlash"]=true,
    ["DoubleScytheSuperSlash"]=true, ["DoubleScytheUpperSlash"]=true, ["DoubleSweep"]=true, ["EarthStrikePlayer"]=true, ["ElectroBatonsHeavySlash"]=true, ["ElectroBatonsSuperSlash"]=true,
    ["ElectroBatonsSuperSlashElectricity"]=true, ["ElectroHammersSuperSlash"]=true, ["EnergyballPlayer"]=true, ["FansDoubleSlash"]=true, ["FansHeavySlash"]=true, ["FansSpinningSlash"]=true,
    ["FansSuperSlash"]=true, ["FansUpperSlash"]=true, ["FireBatonsHeavySlash"]=true, ["FireBatonsSpinningSlash"]=true, ["FireBatonsSuperSlash"]=true, ["FireBatonsSuperSlashFlame"]=true,
    ["FirePillarPlayer"]=true, ["FireSplashPlayer"]=true, ["FireballPlayer"]=true, ["FlowerRootStunPlayer"]=true, ["FreezSlowAbilityPlayer"]=true, ["FrontJumpKick"]=true,
    ["FrontJumpScissorsKick"]=true, ["GiantSwordDoubleSlash"]=true, ["GiantSwordHeavySlash"]=true, ["GiantSwordSpinningSlash"]=true, ["GiantSwordSuperSlash"]=true, ["GiantSwordUpperSlash"]=true,
    ["GlaiveDoubleSlash"]=true, ["GlaiveHeavySlash"]=true, ["GlaiveSpinningSlash"]=true, ["GlaiveSuperSlash"]=true, ["GlaiveUpperSlash"]=true, ["GlaivebowSuperSlash"]=true,
    ["GroundPunchPlayer"]=true, ["HeavyPunch"]=true, ["HermitStormPlayer"]=true, ["HermitStormPlayerPvP"]=true, ["HermitSwordsSuperSlash"]=true, ["HoaxenSpikeStrikePlayer"]=true,
    ["HunterClawsDoubleSlash"]=true, ["HunterClawsHeavySlash"]=true, ["HunterClawsSpinningSlash"]=true, ["HunterClawsSuperSlash"]=true, ["HunterClawsUpperSlash"]=true, ["HunterFly_150"]=true,
    ["HunterFly_200"]=true, ["HunterFly_300"]=true, ["HunterFly_370"]=true, ["IcePinsPlayer"]=true, ["IceballPlayer"]=true, ["InvisibilityCloakPlayer"]=true,
    ["KatanaDoubleSlash"]=true, ["KatanaHeavySlash"]=true, ["KatanaSpinningSlash"]=true, ["KatanaSuperSlash"]=true, ["KatanaUpperSlash"]=true, ["KatarsHeavyPunch"]=true,
    ["KatarsSpinningPunch"]=true, ["KatarsSuperSlash"]=true, ["KatarsUpperCut"]=true, ["KerisSuperSlash"]=true, ["KnivesDoubleSlash"]=true, ["KnivesHeavySlash"]=true,
    ["KnivesSpinningSlash"]=true, ["KnivesSuperSlash"]=true, ["KnivesUpperSlash"]=true, ["KnobsticksSuperSlash"]=true, ["KnucklesHeavyPunch"]=true, ["KnucklesSpinningPunch"]=true,
    ["KnucklesSuperSlash"]=true, ["KnucklesUpperCut"]=true, ["KusarigamaDoubleSlash"]=true, ["KusarigamaHeavySlash"]=true, ["KusarigamaSpinningSlash"]=true, ["KusarigamaSuperSlash"]=true,
    ["KusarigamaUpperSlash"]=true, ["LightingChainPlayer"]=true, ["LightningArrowPlayer"]=true, ["MacheteSuperSlash"]=true, ["MagariYariSuperSlash"]=true, ["MagicAcidCloud"]=true,
    ["MagicAcidCloudPlayer"]=true, ["MagicArcaneMartialArtMagicKickHitBox"]=true, ["MagicArcaneMartialArtMagicKickPlayer"]=true, ["MagicAsteroidMiddle"]=true, ["MagicAsteroidPlayer"]=true, ["MagicBombMiddle"]=true,
    ["MagicBombPlayer"]=true, ["MagicBombStart"]=true, ["MagicCardsDownFly"]=true, ["MagicCardsMidFly"]=true, ["MagicCardsPlayer"]=true, ["MagicCardsUpFly"]=true,
    ["MagicCardsWeaponDown"]=true, ["MagicCardsWeaponMid"]=true, ["MagicCardsWeaponUp"]=true, ["MagicDarkWaveMiddle"]=true, ["MagicDarkWavePlayer"]=true, ["MagicDarkWaveStart"]=true,
    ["MagicDeathRayMiddle"]=true, ["MagicDeathRayPlayer"]=true, ["MagicDragonSentinel"]=true, ["MagicDragonSentinelPlayer"]=true, ["MagicFearRayStart"]=true, ["MagicFireAuraMiddle"]=true,
    ["MagicFuturistPlayer"]=true, ["MagicHungerClaws"]=true, ["MagicHungerClawsPlayer"]=true, ["MagicSawMiddle"]=true, ["MagicSawPlayer"]=true, ["MagicSawStart"]=true,
    ["MagicScythePlayer"]=true, ["MagicScytheStart"]=true, ["MagicThornsAttack"]=true, ["MagicVolcanoPlayer"]=true, ["MagicVolcanoStoneEnd"]=true, ["MagicVolcanoStoneStart"]=true,
    ["MagicWarAbilityPlayer"]=true, ["MagicWaveMiddle"]=true, ["MagicWavePlayer"]=true, ["MagicWaveStart"]=true, ["MassBombPlayer"]=true, ["MindThrowMiddle"]=true,
    ["MindThrowMiddleNormal"]=true, ["MindThrowPlayer"]=true, ["MindThrowPlayer2"]=true, ["MindThrowPlayer2Normal"]=true, ["MindThrowPlayerNormal"]=true, ["MindThrowStart"]=true,
    ["MindThrowStartNormal"]=true, ["MinePlayerBot"]=true, ["MonkKatarSuperSlash"]=true, ["MushroomPlayer"]=true, ["MusketSuperSlash"]=true, ["NaginataSuperSlash"]=true,
    ["NinjaSwordSuperSlash"]=true, ["NunchakuDoubleSlash"]=true, ["NunchakuHeavySlash"]=true, ["NunchakuSpinningSlash"]=true, ["NunchakuSuperSlash"]=true, ["NunchakuUpperSlash"]=true,
    ["OneHandedSwordDoubleSlash"]=true, ["OneHandedSwordHeavySlash"]=true, ["OneHandedSwordSpinningSlash"]=true, ["OneHandedSwordSuperSlash"]=true, ["OneHandedSwordUpperSlash"]=true, ["PerkFearRayPlayer"]=true,
    ["PerkHungerClawsPlayer"]=true, ["PowerFistsDoubleSlash"]=true, ["PowerFistsHeavyPunch"]=true, ["PowerFistsSpinningPunch"]=true, ["PowerFistsSuperSlash"]=true, ["PowerFistsUpperCut"]=true,
    ["PrinceMagicMiddle"]=true, ["PrinceMagicPlayer"]=true, ["PrinceMagicStart"]=true, ["RaidChargeSphere1Middle"]=true, ["RaidChargeSphere1Player"]=true, ["RaidChargeSphere1Start"]=true,
    ["RaidChargeSphere2Middle"]=true, ["RaidChargeSphere2Player"]=true, ["RaidChargeSphere2Start"]=true, ["RaidChargeSphere3Middle"]=true, ["RaidChargeSphere3Player"]=true, ["RangedHeavyPlayer"]=true,
    ["RangedHeavyWeapon"]=true, ["RatWavePlayer"]=true, ["ReverseJumpKick"]=true, ["RifleDoubleSlash"]=true, ["RifleHeavySlash"]=true, ["RifleSpinningSlash"]=true,
    ["RifleSuperSlash"]=true, ["RifleUpperSlash"]=true, ["RootStunPlayer"]=true, ["SaiDoubleSpit"]=true, ["SaiDoubleSuperSpit"]=true, ["SaiHeavySpit"]=true,
    ["SaiSpinningSpit"]=true, ["SaiUpperSpit"]=true, ["SaturnBlasterAbilityPlayer"]=true, ["SaturnBlasterAbilityPlayerHideWeapon"]=true, ["SaturnBlasterAbilityStrikePlayer"]=true, ["ScytheSuperSlash"]=true,
    ["ShadowCloakPlayer"]=true, ["ShockerClawsSuperSlash"]=true, ["ShogunDoubleSlash"]=true, ["ShogunSuperSlash"]=true, ["ShogunWakidzashiDoubleSlash"]=true, ["ShortJumpKick"]=true,
    ["ShuanGouSuperSlash"]=true, ["SicklesDoubleSlash"]=true, ["SicklesHeavySlash"]=true, ["SicklesSpinningSlash"]=true, ["SicklesSuperSlash"]=true, ["SicklesUpperSlash"]=true,
    ["SilverGlaiveSuperSlash"]=true, ["SpearDoubleSlash"]=true, ["SpearHeavySlash"]=true, ["SpearSpinningSlash"]=true, ["SpearSuperSlash"]=true, ["SpearUpperSlash"]=true,
    ["Sphere1Player"]=true, ["Sphere2Player"]=true, ["Sphere3Player"]=true, ["SpinningPunch"]=true, ["StaffDoubleSlash"]=true, ["StaffHeavySlash"]=true,
    ["StaffSpinningSlash"]=true, ["StaffSuperSlash"]=true, ["StaffUpperSlash"]=true, ["SteelClawsSuperSlash"]=true, ["SunBallPlayer"]=true, ["SwordsDoubleSlash"]=true,
    ["SwordsHeavySlash"]=true, ["SwordsSpinningSlash"]=true, ["SwordsSuperSlash"]=true, ["SwordsUpperSlash"]=true, ["TenebrisMagicMiddle"]=true, ["TenebrisMagicPlayer"]=true,
    ["TenebrisMagicStart"]=true, ["TitanGiantSwordDoubleSlash"]=true, ["TitanGiantSwordHeavySlash"]=true, ["TitanGiantSwordSpinningSlash"]=true, ["TitanGiantSwordSuperSlash"]=true, ["TitanGiantSwordUpperSlash"]=true,
    ["TitanThrowForward"]=true, ["TonfaDoubleSlash"]=true, ["TonfaGunsSuperSlash"]=true, ["TonfaHeavySlash"]=true, ["TonfaSpinningSlash"]=true, ["TonfaSuperSlash"]=true,
    ["TonfaUpperSlash"]=true, ["TridentSuperSpit"]=true, ["TwoFootJumpKick"]=true, ["TwoHandedBluntSuperSlash"]=true, ["TwoHandedBluntUpperSlash"]=true, ["TwoHandedDoubleSlash"]=true,
    ["TwoHandedHeavySlash"]=true, ["TwoHandedSpinningSlash"]=true, ["TwoHandedSuperSlash"]=true, ["TwoHandedUpperSlash"]=true, ["UpperCut"]=true, ["VerticalGustEnd_Heavy"]=true,
    ["WandererStaffSuperSlash"]=true, ["WaspFly_150"]=true, ["WaspFly_150_PVP"]=true, ["WaspFly_200"]=true, ["WaspFly_200_PVP"]=true, ["WaspFly_300"]=true,
    ["WaspFly_300_PVP"]=true, ["WaspFly_370"]=true, ["WaspFly_370_PVP"]=true, ["WaterBallPlayer"]=true, ["WaterWavePlayer"]=true,
}
local jump_moves = {
    ["AssistantBigMagariYariPlayer"]=true, ["AssistantLongKatanaStart"]=true, ["AssistantUniqGlaivePlayer"]=true, ["AssistantUniqGlaiveStart"]=true, ["BackFlip"]=true, ["BackHandflip"]=true,
    ["BackRoll"]=true, ["ForwardRoll"]=true, ["FrontFlip"]=true, ["JumpUp"]=true, ["KaliHitShroutStart"]=true, ["LossThrowBack"]=true,
    ["LossThrowForward"]=true, ["MagicFireAuraPlayer"]=true, ["ShadowHelpStart"]=true, ["ThrowForward"]=true, ["ThrowForwardProfile"]=true, ["ThrowForwardV"]=true,
    ["ThrowForwardVProfile"]=true, ["ThrowLegPush"]=true, ["ThrowLegPushProfile"]=true, ["ThrowLegPushV"]=true, ["ThrowLegPushVProfile"]=true, ["ThrowSuplex"]=true,
    ["ThrowSuplexProfile"]=true, ["ThrowThroughTheBack"]=true, ["ThrowThroughTheBackProfile"]=true, ["TitanThrowForwardV"]=true, ["WallJump_100"]=true, ["WallJump_100_PVP"]=true,
    ["WallJump_200"]=true, ["WallJump_200_PVP"]=true, ["WallJump_250"]=true, ["WallJump_250_PVP"]=true, ["WallJump_50"]=true, ["WallJump_50_PVP"]=true,
    ["WallRunUp"]=true,
}
local native_voiced_moves = {
    ["AbilityBuffPotionPlayer"]=true, ["AbilityRootPotionPlayer"]=true, ["AirPunch"]=true, ["AssistantBigMagariYariPlayer"]=true, ["AssistantBigMagariYariStart"]=true, ["AssistantBigNaginataStart"]=true,
    ["AssistantLeave"]=true, ["AssistantLongKatanaEnd"]=true, ["AssistantLongKatanaStart"]=true, ["AssistantUniqGlaiveEnd"]=true, ["AssistantUniqGlaivePlayer"]=true, ["AssistantUniqGlaiveStart"]=true,
    ["AxeKick"]=true, ["AxeKickOld"]=true, ["AxesDoubleSlash"]=true, ["AxesHeavySlash"]=true, ["AxesLowSlash"]=true, ["AxesSlash"]=true,
    ["AxesSpinningSlash"]=true, ["AxesSuperSlash"]=true, ["AxesUpperSlash"]=true, ["BackFlip"]=true, ["BackFlipKick"]=true, ["BackKick"]=true,
    ["BackRoll"]=true, ["BatonsDoubleSlash"]=true, ["BatonsHeavySlash"]=true, ["BatonsLowSlash"]=true, ["BatonsSlash"]=true, ["BatonsSpinningSlash"]=true,
    ["BatonsSuperSlash"]=true, ["BatonsUpperSlash"]=true, ["BattleHammersSuperSlash"]=true, ["BigSwordsSuperSlash"]=true, ["ButcherKnivesSuperSlash"]=true, ["ClawsDoubleSlash"]=true,
    ["ClawsHeavySlash"]=true, ["ClawsLowSlash"]=true, ["ClawsSlash"]=true, ["ClawsSpinningSlash"]=true, ["ClawsSuperSlash"]=true, ["ClawsUpperSlash"]=true,
    ["CompositeScytheDoubleSlash"]=true, ["CompositeScytheHeavySlash"]=true, ["CompositeScytheLowSlash"]=true, ["CompositeScytheSlash"]=true, ["CompositeScytheSpinningSlash"]=true, ["CompositeScytheSuperSlash"]=true,
    ["CompositeScytheUpperSlash"]=true, ["CompositeSpearDoubleSlash"]=true, ["CompositeSpearHeavySlash"]=true, ["CompositeSpearLowSlash"]=true, ["CompositeSpearSlash"]=true, ["CompositeSpearSpinningSlash"]=true,
    ["CompositeSpearStartStance-Right"]=true, ["CompositeSpearSuperSlash"]=true, ["CompositeSpearUpperSlash"]=true, ["CompositeStaffStartStance-Right"]=true, ["CompositeStaffSuperSlash"]=true, ["CompositeSwordDoubleSlash"]=true,
    ["CompositeSwordHeavySlash"]=true, ["CompositeSwordLowSlash"]=true, ["CompositeSwordSlash"]=true, ["CompositeSwordSpinningSlash"]=true, ["CompositeSwordSuperSlash"]=true, ["CompositeSwordUpperSlash"]=true,
    ["CrescentKnivesSuperSlash"]=true, ["CudgelSuperSlash"]=true, ["DaggersDoubleSlash"]=true, ["DaggersHeavySlash"]=true, ["DaggersSlash"]=true, ["DaggersSpinningSlash"]=true,
    ["DaggersSuperSlash"]=true, ["DaggersUpperSlash"]=true, ["DodgeKick"]=true, ["DodgeReverseKick"]=true, ["DoubleJumpKick"]=true, ["DoublePunch"]=true,
    ["DoubleScytheDoubleSlash"]=true, ["DoubleScytheHeavySlash"]=true, ["DoubleScytheLowSlash"]=true, ["DoubleScytheSlash"]=true, ["DoubleScytheSpinningSlash"]=true, ["DoubleScytheSuperSlash"]=true,
    ["DoubleScytheUpperSlash"]=true, ["DoubleSweep"]=true, ["EarthStrikePlayer"]=true, ["ElbowStrike"]=true, ["ElectroBatonsHeavySlash"]=true, ["ElectroBatonsSuperSlash"]=true,
    ["ElectroHammersSuperSlash"]=true, ["FansDoubleSlash"]=true, ["FansHeavySlash"]=true, ["FansLowSlash"]=true, ["FansSlash"]=true, ["FansSpinningSlash"]=true,
    ["FansSuperSlash"]=true, ["FansUpperSlash"]=true, ["FireBatonsHeavySlash"]=true, ["FireBatonsSpinningSlash"]=true, ["FireBatonsSuperSlash"]=true, ["FirePillarPlayer"]=true,
    ["FireSplashPlayer"]=true, ["FlowerRootStunPlayer"]=true, ["ForwardRoll"]=true, ["FrontFlip"]=true, ["FrontJumpKick"]=true, ["FrontKick"]=true,
    ["GiantSwordDoubleSlash"]=true, ["GiantSwordHeavySlash"]=true, ["GiantSwordLowSlash"]=true, ["GiantSwordSlash"]=true, ["GiantSwordSpinningSlash"]=true, ["GiantSwordSuperSlash"]=true,
    ["GiantSwordUpperSlash"]=true, ["GlaiveDoubleSlash"]=true, ["GlaiveHeavySlash"]=true, ["GlaiveLowSlash"]=true, ["GlaiveSlash"]=true, ["GlaiveSpinningSlash"]=true,
    ["GlaiveSuperSlash"]=true, ["GlaiveUpperSlash"]=true, ["HeavyPunch"]=true, ["HighKick"]=true, ["HighKneeUp"]=true, ["HighPunch"]=true,
    ["HunterClawsDoubleSlash"]=true, ["HunterClawsHeavySlash"]=true, ["HunterClawsLowSlash"]=true, ["HunterClawsSlash"]=true, ["HunterClawsSpinningSlash"]=true, ["HunterClawsSuperSlash"]=true,
    ["HunterClawsUpperSlash"]=true, ["HunterFly_150"]=true, ["HunterFly_200"]=true, ["HunterFly_300"]=true, ["HunterFly_370"]=true, ["InvisibilityCloakPlayer"]=true,
    ["JumpUp"]=true, ["KaliHitShroutStart"]=true, ["KatanaDoubleSlash"]=true, ["KatanaHeavySlash"]=true, ["KatanaLowSlash"]=true, ["KatanaSlash"]=true,
    ["KatanaSpinningSlash"]=true, ["KatanaSuperSlash"]=true, ["KatanaUpperSlash"]=true, ["KatarsHeavyPunch"]=true, ["KatarsHighPunch"]=true, ["KatarsLowPunch"]=true,
    ["KatarsSpinningPunch"]=true, ["KatarsSuperSlash"]=true, ["KatarsUpperCut"]=true, ["KerisSuperSlash"]=true, ["KnivesDoubleSlash"]=true, ["KnivesHeavySlash"]=true,
    ["KnivesLowSlash"]=true, ["KnivesSlash"]=true, ["KnivesSpinningSlash"]=true, ["KnivesSuperSlash"]=true, ["KnivesUpperSlash"]=true, ["KnobsticksSuperSlash"]=true,
    ["KnucklesHeavyPunch"]=true, ["KnucklesHighPunch"]=true, ["KnucklesLowPunch"]=true, ["KnucklesSpinningPunch"]=true, ["KnucklesSuperSlash"]=true, ["KnucklesUpperCut"]=true,
    ["KusarigamaDoubleSlash"]=true, ["KusarigamaHeavySlash"]=true, ["KusarigamaLowSlash"]=true, ["KusarigamaSlash"]=true, ["KusarigamaSpinningSlash"]=true, ["KusarigamaSuperSlash"]=true,
    ["KusarigamaUpperSlash"]=true, ["LowKick"]=true, ["LowPunch"]=true, ["MacheteSuperSlash"]=true, ["MagariYariSuperSlash"]=true, ["MagicCardsPlayer"]=true,
    ["MagicVolcanoPlayer"]=true, ["MassBombPlayer"]=true, ["MindThrowPlayerNormal"]=true, ["MonkKatarLowPunch"]=true, ["MonkKatarSuperSlash"]=true, ["MonkKatarsHighPunch"]=true,
    ["MushroomPlayer"]=true, ["NaginataSuperSlash"]=true, ["NinjaSwordSuperSlash"]=true, ["NunchakuDoubleSlash"]=true, ["NunchakuHeavySlash"]=true, ["NunchakuLowSlash"]=true,
    ["NunchakuSlash"]=true, ["NunchakuSpinningSlash"]=true, ["NunchakuStartStance-Right"]=true, ["NunchakuSuperSlash"]=true, ["NunchakuUpperSlash"]=true, ["OneHandedSwordDoubleSlash"]=true,
    ["OneHandedSwordHeavySlash"]=true, ["OneHandedSwordLowSlash"]=true, ["OneHandedSwordSlash"]=true, ["OneHandedSwordSpinningSlash"]=true, ["OneHandedSwordSuperSlash"]=true, ["OneHandedSwordUpperSlash"]=true,
    ["PowerFistsDoubleSlash"]=true, ["PowerFistsHeavyPunch"]=true, ["PowerFistsHighPunch"]=true, ["PowerFistsLowPunch"]=true, ["PowerFistsSpinningPunch"]=true, ["PowerFistsSuperSlash"]=true,
    ["PowerFistsUpperCut"]=true, ["RangedCircularSawPlayer"]=true, ["RangedHeavyPlayer"]=true, ["RangedHeavyWeapon"]=true, ["RangedKunaiPlayer"]=true, ["RangedNeedlesPlayer"]=true,
    ["RangedShurikenPlayer"]=true, ["ReverseJumpKick"]=true, ["RifleDoubleSlash"]=true, ["RifleHeavySlash"]=true, ["RifleLowSlash"]=true, ["RifleSlash"]=true,
    ["RifleSpinningSlash"]=true, ["RifleStartStance-Right"]=true, ["RifleUpperSlash"]=true, ["RootStunPlayer"]=true, ["SaiDoubleSpit"]=true, ["SaiDoubleSuperSpit"]=true,
    ["SaiHeavySpit"]=true, ["SaiLowSpit"]=true, ["SaiSpinningSpit"]=true, ["SaiSpit"]=true, ["SaiUpperSpit"]=true, ["ScytheStartStance-Right"]=true,
    ["ScytheSuperSlash"]=true, ["ShadowCloakPlayer"]=true, ["ShadowHelpStart"]=true, ["ShockerClawsSuperSlash"]=true, ["ShogunDoubleSlash"]=true, ["ShogunSuperSlash"]=true,
    ["ShortJumpKick"]=true, ["ShortUpwardElbowStrike"]=true, ["ShuanGouSuperSlash"]=true, ["SicklesDoubleSlash"]=true, ["SicklesHeavySlash"]=true, ["SicklesLowSlash"]=true,
    ["SicklesSlash"]=true, ["SicklesSpinningSlash"]=true, ["SicklesSuperSlash"]=true, ["SicklesUpperSlash"]=true, ["SilverGlaiveSuperSlash"]=true, ["SpearDoubleSlash"]=true,
    ["SpearHeavySlash"]=true, ["SpearLowSlash"]=true, ["SpearSlash"]=true, ["SpearSpinningSlash"]=true, ["SpearStartStance-Right"]=true, ["SpearSuperSlash"]=true,
    ["SpearUpperSlash"]=true, ["SpinningPunch"]=true, ["StaffDoubleSlash"]=true, ["StaffHeavySlash"]=true, ["StaffLowSlash"]=true, ["StaffSlash"]=true,
    ["StaffSpinningSlash"]=true, ["StaffStartStance-Right"]=true, ["StaffSuperSlash"]=true, ["StaffUpperSlash"]=true, ["SteelClawsSuperSlash"]=true, ["SuckerKick"]=true,
    ["Sweep"]=true, ["SwordsDoubleSlash"]=true, ["SwordsHeavySlash"]=true, ["SwordsLowSlash"]=true, ["SwordsSlash"]=true, ["SwordsSpinningSlash"]=true,
    ["SwordsSuperSlash"]=true, ["SwordsUpperSlash"]=true, ["ThrowForward"]=true, ["ThrowForwardProfile"]=true, ["ThrowLegPush"]=true, ["ThrowLegPushProfile"]=true,
    ["ThrowSuplex"]=true, ["ThrowSuplexProfile"]=true, ["ThrowThroughTheBack"]=true, ["ThrowThroughTheBackProfile"]=true, ["TonfaDoubleSlash"]=true, ["TonfaHeavySlash"]=true,
    ["TonfaLowSlash"]=true, ["TonfaSlash"]=true, ["TonfaSpinningSlash"]=true, ["TonfaSuperSlash"]=true, ["TonfaUpperSlash"]=true, ["TridentStartStance-Right"]=true,
    ["TridentSuperSpit"]=true, ["TwoFootJumpKick"]=true, ["TwoHandedBluntSuperSlash"]=true, ["TwoHandedBluntUpperSlash"]=true, ["TwoHandedDoubleSlash"]=true, ["TwoHandedHeavySlash"]=true,
    ["TwoHandedLowSlash"]=true, ["TwoHandedSlash"]=true, ["TwoHandedSpinningSlash"]=true, ["TwoHandedSuperSlash"]=true, ["TwoHandedUpperSlash"]=true, ["UpperCut"]=true,
    ["WallJump_100"]=true, ["WallJump_100_PVP"]=true, ["WallJump_200"]=true, ["WallJump_200_PVP"]=true, ["WallJump_250"]=true, ["WallJump_250_PVP"]=true,
    ["WallJump_50"]=true, ["WallJump_50_PVP"]=true, ["WallRunUp"]=true, ["WandererStaffSuperSlash"]=true, ["WaspFly_150"]=true, ["WaspFly_150_PVP"]=true,
    ["WaspFly_200"]=true, ["WaspFly_200_PVP"]=true, ["WaspFly_300"]=true, ["WaspFly_300_PVP"]=true, ["WaspFly_370"]=true, ["WaspFly_370_PVP"]=true,
}

-- The behavior rule below is registered with every_fight = true, so the engine
-- runs it in every offline fight it allows: campaign, bosses, duels, Underworld,
-- ascension, periodic events, and other mods' fights such as the Training Room.
-- The prepare gate below only skips the story tutorial. The engine itself never
-- runs behavior rules in Versus, the dojo, or title-screen sparring; grunts in
-- those places come from the "Replace all male grunts" mode instead.

local PRIO_GRUNT = 1
local PRIO_CRIT = 2
local PRIO_COMBO = 3
local PRIO_RESULT = 4

local CRIT_COOLDOWN_FRAMES = 66
local ATK_GRUNT_COOLDOWN_FRAMES = 22
local JMP_GRUNT_COOLDOWN_FRAMES = 28
local HIT_GRUNT_COOLDOWN_FRAMES = 24

local next_fight, active_fight
local fight_counter, round_counter, roll_counter = 0, 0, 0
local round_active, round_result_spoken = false, false
local last_seen_combo, spoken_combo_tier = 0, 0
local last_crit_frame = -1000
local last_atk_grunt_frame = -1000
local last_jmp_grunt_frame = -1000
local last_hit_grunt_frame = -1000
local current_sounds = {}
local current_prio = 0
local last_picked = {}

local function is_voice_playing()
    for i = 1, #current_sounds do
        if sf2.audio.is_playing(current_sounds[i]) then
            return true
        end
    end
    return false
end

local function stop_active_sound()
    for i = 1, #current_sounds do
        if sf2.audio.is_playing(current_sounds[i]) then
            sf2.audio.stop(current_sounds[i])
        end
    end
    current_sounds = {}
    current_prio = 0
end

local function next_rng(frame)
    roll_counter = roll_counter + 1
    local fight_id = active_fight and active_fight.id or "fight"
    return sf2.random.stream("vergil_voice", fight_id, fight_counter, round_counter, frame or 0, roll_counter)
end

local function pick_clip(pool, pool_key, frame)
    local count = #pool
    if count <= 1 then return pool[1] end
    local rng = next_rng(frame)
    local idx = rng:integer(1, count)
    if idx == last_picked[pool_key] then
        idx = (idx % count) + 1
    end
    last_picked[pool_key] = idx
    return pool[idx]
end

local function emit_clip(pool, pool_key, priority, frame, use_real_clock)
    if not active_fight or not pool or #pool == 0 then
        return false
    end

    local playing = is_voice_playing()
    if not playing then
        current_sounds = {}
        current_prio = 0
    end

    if playing then
        if priority < current_prio then
            return false
        end
        if priority == PRIO_GRUNT and current_prio >= PRIO_GRUNT then
            return false
        end
        if priority == PRIO_CRIT and current_prio == PRIO_CRIT then
            if frame and (frame - last_crit_frame) < CRIT_COOLDOWN_FRAMES then
                return false
            end
        end
        stop_active_sound()
    end

    local scale = volume_scales[sf2.settings.get(voice_volume)] or 1.00
    local clock_kind = use_real_clock and "real" or "game"
    local clip = pick_clip(pool, pool_key, frame)

    local primary_vol = math.min(1.0, scale)
    local inst1 = sf2.audio.try_play(clip, { volume = primary_vol, clock = clock_kind })
    if not inst1 then
        return false
    end

    current_sounds = { inst1 }
    if scale > 1.001 then
        local boost_vol = math.min(1.0, scale - 1.0)
        local inst2 = sf2.audio.try_play(clip, { volume = boost_vol, clock = clock_kind })
        if inst2 then
            current_sounds[2] = inst2
        end
    end

    current_prio = priority
    if priority == PRIO_CRIT and frame then
        last_crit_frame = frame
    end
    subtitles.show(pool_key, last_picked[pool_key], frame)
    return true
end

local function play_voice(pool, pool_key, priority, frame, use_real_clock)
    if not sf2.settings.get(voice_enabled) then
        return false
    end
    return emit_clip(pool, pool_key, priority, frame, use_real_clock)
end

local function classify_custom_move(anim)
    if type(anim) ~= "string" or not anim:find(":moves/", 1, true) then
        return nil
    end
    local lower = anim:lower()
    if lower:find("idle", 1, true) or lower:find("stance", 1, true) or lower:find("walk", 1, true) or lower:find("block", 1, true) then
        return nil
    end
    if lower:find("jump", 1, true) or lower:find("flip", 1, true) or lower:find("roll", 1, true) or lower:find("step", 1, true) then
        return "jump"
    end
    if lower:find("heavy", 1, true) or lower:find("super", 1, true) or lower:find("special", 1, true) or lower:find("strong", 1, true) then
        return "heavy"
    end
    return "light"
end

sf2.battles.on_prepare(function(fight)
    if fight.preview then return end
    next_fight = nil
    if not fight.tutorial then
        next_fight = { id = fight.id }
    end
end)

sf2.battles.register {
    id = "vergil_voice_rules",
    page = sf2.map.get("core:zones/zone_1"),
    type = "hidden",
    title = "Vergil Combat Voice",
    fights = {{
        opponents = {{ fighter = "core:warrior-templates/default", level = 1 }},
        rules = {{
            kind = "behavior",
            every_fight = true,
            target = "player",
            behavior = {
                on_fight_begin = function()
                    stop_active_sound()
                    active_fight, next_fight = next_fight, nil
                    fight_counter = fight_counter + 1
                    round_counter = 0
                    round_active = false
                    round_result_spoken = false
                    subtitles.close()
                    if active_fight then
                        sf2.log.info("Vergil combat voice active for fight " .. active_fight.id)
                    end
                end,

                on_round_begin = function()
                    stop_active_sound()
                    subtitles.close()
                    round_counter = round_counter + 1
                    round_active = active_fight ~= nil
                    round_result_spoken = false
                    last_seen_combo = 0
                    spoken_combo_tier = 0
                    last_crit_frame = -1000
                    last_atk_grunt_frame = -1000
                    last_jmp_grunt_frame = -1000
                    last_hit_grunt_frame = -1000
                end,

                on_tick = function(_, _, event)
                    if event and event.frame then
                        subtitles.on_tick(event.frame)
                    end
                end,

                on_animation_start = function(_, _, event)
                    if not round_active or round_result_spoken or not event or event.target ~= "self" then
                        return
                    end
                    local mode = sf2.settings.get(grunts_mode)
                    if mode == "off" then
                        return
                    end
                    local anim = event.animation_name
                    if not anim then return end
                    if mode == "replace" and native_voiced_moves[anim] then
                        return
                    end

                    local frame = event.frame or 0
                    if heavy_attack_moves[anim] then
                        if (frame - last_atk_grunt_frame) >= ATK_GRUNT_COOLDOWN_FRAMES then
                            if emit_clip(heavy_atk_clips, "grunt_heavy", PRIO_GRUNT, frame, false) then
                                last_atk_grunt_frame = frame
                            end
                        end
                        return
                    end

                    if light_attack_moves[anim] then
                        if (frame - last_atk_grunt_frame) >= ATK_GRUNT_COOLDOWN_FRAMES then
                            local rng = next_rng(frame)
                            if rng:integer(1, 100) <= 78 then
                                if emit_clip(light_atk_clips, "grunt_light", PRIO_GRUNT, frame, false) then
                                    last_atk_grunt_frame = frame
                                end
                            end
                        end
                        return
                    end

                    if jump_moves[anim] then
                        if (frame - last_jmp_grunt_frame) >= JMP_GRUNT_COOLDOWN_FRAMES then
                            local rng = next_rng(frame)
                            if rng:integer(1, 100) <= 70 then
                                if emit_clip(jump_clips, "grunt_jump", PRIO_GRUNT, frame, false) then
                                    last_jmp_grunt_frame = frame
                                end
                            end
                        end
                        return
                    end

                    local custom_kind = classify_custom_move(anim)
                    if custom_kind == "heavy" and (frame - last_atk_grunt_frame) >= ATK_GRUNT_COOLDOWN_FRAMES then
                        if emit_clip(heavy_atk_clips, "grunt_heavy", PRIO_GRUNT, frame, false) then
                            last_atk_grunt_frame = frame
                        end
                    elseif custom_kind == "light" and (frame - last_atk_grunt_frame) >= ATK_GRUNT_COOLDOWN_FRAMES then
                        if emit_clip(light_atk_clips, "grunt_light", PRIO_GRUNT, frame, false) then
                            last_atk_grunt_frame = frame
                        end
                    elseif custom_kind == "jump" and (frame - last_jmp_grunt_frame) >= JMP_GRUNT_COOLDOWN_FRAMES then
                        if emit_clip(jump_clips, "grunt_jump", PRIO_GRUNT, frame, false) then
                            last_jmp_grunt_frame = frame
                        end
                    end
                end,

                on_combo_changed = function(_, fighter, event)
                    if not round_active or round_result_spoken then return end
                    local combo = event and event.combo or 0
                    if combo < last_seen_combo or combo < 5 then
                        spoken_combo_tier = 0
                    end
                    last_seen_combo = combo

                    if combo >= 5 and combo <= 10 and combo > spoken_combo_tier then
                        local tier_pool = combo_clips[combo]
                        if tier_pool then
                            local view = fighter:snapshot()
                            spoken_combo_tier = combo
                            play_voice(tier_pool, "combo_" .. tostring(combo), PRIO_COMBO, view and view.frame or 0, false)
                        end
                    end
                end,

                on_critical = function(_, fighter, event)
                    if not round_active or round_result_spoken then return end
                    if event and type(event.health_after) == "number" and event.health_after <= 0 then
                        return
                    end
                    local view = fighter:snapshot()
                    local frame = view and view.frame or 0
                    if (frame - last_crit_frame) < CRIT_COOLDOWN_FRAMES and current_prio == PRIO_CRIT then
                        return
                    end
                    play_voice(crit_clips, "crit", PRIO_CRIT, frame, false)
                end,

                on_damage_dealt = function(_, fighter, event)
                    if not round_active or round_result_spoken then return end
                    if event and type(event.health_before) == "number" and event.health_before > 0
                        and type(event.health_after) == "number" and event.health_after <= 0 then
                        local view = fighter:snapshot()
                        if view and view.opponent and view.opponent.actor then
                            return
                        end
                        round_result_spoken = true
                        play_voice(win_clips, "win", PRIO_RESULT, view and view.frame or 0, true)
                    end
                end,

                on_damage_received = function(_, fighter, event)
                    if not round_active or round_result_spoken then return end
                    if event and type(event.health_before) == "number" and event.health_before > 0
                        and type(event.health_after) == "number" and event.health_after <= 0 then
                        local view = fighter:snapshot()
                        round_result_spoken = true
                        play_voice(lose_clips, "lose", PRIO_RESULT, view and view.frame or 0, true)
                        return
                    end

                    local mode = sf2.settings.get(grunts_mode)
                    if mode ~= "off" and event and type(event.damage) == "number" and event.damage > 0 then
                        local view = fighter:snapshot()
                        local frame = view and view.frame or 0
                        if (frame - last_hit_grunt_frame) >= HIT_GRUNT_COOLDOWN_FRAMES then
                            if emit_clip(hit_clips, "grunt_hit", PRIO_GRUNT, frame, false) then
                                last_hit_grunt_frame = frame
                            end
                        end
                    end
                end,

                on_round_end = function()
                    -- Result phrases keep playing into the outro on the real
                    -- clock, so their subtitles are left to fade out on their
                    -- own instead of being cut at the round boundary.
                    round_active = false
                end,

                on_fight_end = function(_, _, event)
                    subtitles.close()
                    if active_fight and not round_result_spoken and event then
                        round_result_spoken = true
                        if event.won then
                            play_voice(win_clips, "win", PRIO_RESULT, 9999, true)
                        else
                            play_voice(lose_clips, "lose", PRIO_RESULT, 9999, true)
                        end
                    end
                    round_active = false
                    active_fight = nil
                end,
            },
        }},
    }},
}

return {}
