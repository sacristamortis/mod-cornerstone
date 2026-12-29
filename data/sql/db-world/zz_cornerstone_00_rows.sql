-- Cornerstone (mod-cornerstone) 1.1.0 - the server's half of the client patch
-- Applied by the AzerothCore database updater. Safe to run again: the core empties its own numbers and writes them anew.

DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 110100 AND 110199;
DELETE FROM `item_dbc` WHERE `ID` BETWEEN 901000 AND 901999;
DELETE FROM `skilllineability_dbc` WHERE `ID` BETWEEN 21983 AND 21983 OR `ID` BETWEEN 22000 AND 22003;
DELETE FROM `skillraceclassinfo_dbc` WHERE `ID` BETWEEN 971 AND 1029;
DELETE FROM `charstartoutfit_dbc` WHERE `ID` BETWEEN 368 AND 375;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 5000 AND 5099;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 32755 AND 32756 OR `ID` BETWEEN 110200 AND 110399;
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` BETWEEN 110200 AND 110399;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` BETWEEN 9660 AND 9799;

INSERT INTO `spell_dbc` (`ID`,`Category`,`DispelType`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`ShapeshiftMask`,`unk_320_2`,`ShapeshiftExclude`,`unk_320_3`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`ExcludeCasterAuraState`,`ExcludeTargetAuraState`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcTypeMask`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerLevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`CumulativeAura`,`Totem_1`,`Totem_2`,`Reagent_1`,`Reagent_2`,`Reagent_3`,`Reagent_4`,`Reagent_5`,`Reagent_6`,`Reagent_7`,`Reagent_8`,`ReagentCount_1`,`ReagentCount_2`,`ReagentCount_3`,`ReagentCount_4`,`ReagentCount_5`,`ReagentCount_6`,`ReagentCount_7`,`ReagentCount_8`,`EquippedItemClass`,`EquippedItemSubclass`,`EquippedItemInvTypes`,`Effect_1`,`Effect_2`,`Effect_3`,`EffectDieSides_1`,`EffectDieSides_2`,`EffectDieSides_3`,`EffectRealPointsPerLevel_1`,`EffectRealPointsPerLevel_2`,`EffectRealPointsPerLevel_3`,`EffectBasePoints_1`,`EffectBasePoints_2`,`EffectBasePoints_3`,`EffectMechanic_1`,`EffectMechanic_2`,`EffectMechanic_3`,`ImplicitTargetA_1`,`ImplicitTargetA_2`,`ImplicitTargetA_3`,`ImplicitTargetB_1`,`ImplicitTargetB_2`,`ImplicitTargetB_3`,`EffectRadiusIndex_1`,`EffectRadiusIndex_2`,`EffectRadiusIndex_3`,`EffectAura_1`,`EffectAura_2`,`EffectAura_3`,`EffectAuraPeriod_1`,`EffectAuraPeriod_2`,`EffectAuraPeriod_3`,`EffectMultipleValue_1`,`EffectMultipleValue_2`,`EffectMultipleValue_3`,`EffectChainTargets_1`,`EffectChainTargets_2`,`EffectChainTargets_3`,`EffectItemType_1`,`EffectItemType_2`,`EffectItemType_3`,`EffectMiscValue_1`,`EffectMiscValue_2`,`EffectMiscValue_3`,`EffectMiscValueB_1`,`EffectMiscValueB_2`,`EffectMiscValueB_3`,`EffectTriggerSpell_1`,`EffectTriggerSpell_2`,`EffectTriggerSpell_3`,`EffectPointsPerCombo_1`,`EffectPointsPerCombo_2`,`EffectPointsPerCombo_3`,`EffectSpellClassMaskA_1`,`EffectSpellClassMaskA_2`,`EffectSpellClassMaskA_3`,`EffectSpellClassMaskB_1`,`EffectSpellClassMaskB_2`,`EffectSpellClassMaskB_3`,`EffectSpellClassMaskC_1`,`EffectSpellClassMaskC_2`,`EffectSpellClassMaskC_3`,`SpellVisualID_1`,`SpellVisualID_2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`Name_Lang_enUS`,`Name_Lang_enGB`,`Name_Lang_koKR`,`Name_Lang_frFR`,`Name_Lang_deDE`,`Name_Lang_enCN`,`Name_Lang_zhCN`,`Name_Lang_enTW`,`Name_Lang_zhTW`,`Name_Lang_esES`,`Name_Lang_esMX`,`Name_Lang_ruRU`,`Name_Lang_ptPT`,`Name_Lang_ptBR`,`Name_Lang_itIT`,`Name_Lang_Unk`,`Name_Lang_Mask`,`NameSubtext_Lang_enUS`,`NameSubtext_Lang_enGB`,`NameSubtext_Lang_koKR`,`NameSubtext_Lang_frFR`,`NameSubtext_Lang_deDE`,`NameSubtext_Lang_enCN`,`NameSubtext_Lang_zhCN`,`NameSubtext_Lang_enTW`,`NameSubtext_Lang_zhTW`,`NameSubtext_Lang_esES`,`NameSubtext_Lang_esMX`,`NameSubtext_Lang_ruRU`,`NameSubtext_Lang_ptPT`,`NameSubtext_Lang_ptBR`,`NameSubtext_Lang_itIT`,`NameSubtext_Lang_Unk`,`NameSubtext_Lang_Mask`,`Description_Lang_enUS`,`Description_Lang_enGB`,`Description_Lang_koKR`,`Description_Lang_frFR`,`Description_Lang_deDE`,`Description_Lang_enCN`,`Description_Lang_zhCN`,`Description_Lang_enTW`,`Description_Lang_zhTW`,`Description_Lang_esES`,`Description_Lang_esMX`,`Description_Lang_ruRU`,`Description_Lang_ptPT`,`Description_Lang_ptBR`,`Description_Lang_itIT`,`Description_Lang_Unk`,`Description_Lang_Mask`,`AuraDescription_Lang_enUS`,`AuraDescription_Lang_enGB`,`AuraDescription_Lang_koKR`,`AuraDescription_Lang_frFR`,`AuraDescription_Lang_deDE`,`AuraDescription_Lang_enCN`,`AuraDescription_Lang_zhCN`,`AuraDescription_Lang_enTW`,`AuraDescription_Lang_zhTW`,`AuraDescription_Lang_esES`,`AuraDescription_Lang_esMX`,`AuraDescription_Lang_ruRU`,`AuraDescription_Lang_ptPT`,`AuraDescription_Lang_ptBR`,`AuraDescription_Lang_itIT`,`AuraDescription_Lang_Unk`,`AuraDescription_Lang_Mask`,`ManaCostPct`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellClassSet`,`SpellClassMask_1`,`SpellClassMask_2`,`SpellClassMask_3`,`MaxTargets`,`DefenseType`,`PreventionType`,`StanceBarOrder`,`EffectChainAmplitude_1`,`EffectChainAmplitude_2`,`EffectChainAmplitude_3`,`MinFactionID`,`MinReputation`,`RequiredAuraVision`,`RequiredTotemCategoryID_1`,`RequiredTotemCategoryID_2`,`RequiredAreasID`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayID`,`EffectBonusMultiplier_1`,`EffectBonusMultiplier_2`,`EffectBonusMultiplier_3`,`SpellDescriptionVariableID`,`SpellDifficultyID`) VALUES
('110100','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','7','0','0','15','0','0','0','101','0','0','12','12','0','0','0','0','0','0','5','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','3','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','38','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','41','0','121','0','50','Symbol of the Ashen Dawn','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712190','Focus the prayer upon the fallen watchman at the Sepulcher.','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712188','0','133','1500','0','0','0','0','0','0','1','1','0','1.0','1.0','1.0','0','0','0','0','0','0','2','0','0','0','0.0','0.0','0.0','0','0'),
('110101','0','0','21','269844752','0','0','536870912','0','0','131072','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','16','0','0','31','0','0','0','101','0','0','40','40','21','0','0','0','0','0','1','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','6','6','0','0','1','0','0.0','0.0','0.0','0','59','0','0','0','0','1','1','0','0','0','0','0','0','0','78','32','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','9600900','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','1706','0','1241','0','0','Warhorse of the Ashen Dawn','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712188','Summons and dismisses your mount.','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712190','0','330','0','0','0','0','0','0','0','0','0','0','1.0','1.0','1.0','0','0','0','0','0','0','1','0','0','0','0.0','0.0','0.0','0','0'),
('110102','0','0','0','262400','0','0','0','0','0','0','0','0','0','0','0','256','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','0','0','0','0','0','0','6','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','36','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','0','0','0','110101','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','107','0','121','0','0','Warhorse of the Ashen Dawn','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712190','Learn to summon this mount.','','','','','','','','','','','','','','','','16712188','','','','','','','','','','','','','','','','','16712188','0','0','0','0','0','0','0','0','0','0','0','0','1.0','1.0','1.0','0','0','0','0','0','0','1','0','0','0','0.0','0.0','0.0','0','0'),
('110103','0','0','21','269844752','0','0','536870912','0','0','131072','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','16','0','0','31','0','0','0','101','0','0','60','60','21','0','0','0','0','0','1','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','6','6','0','0','1','0','0.0','0.0','0.0','0','99','0','0','0','0','1','1','0','0','0','0','0','0','0','78','32','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','9600901','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','1706','0','1241','0','0','The Hallowed Deathcharger','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712188','Summons and dismisses your mount.','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712190','0','330','0','0','0','0','0','0','0','0','0','0','1.0','1.0','1.0','0','0','0','0','0','0','1','0','0','0','0.0','0.0','0.0','0','0'),
('110104','0','0','0','262400','0','0','0','0','0','0','0','0','0','0','0','256','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','0','0','0','0','0','0','6','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','36','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','0','0','0','110103','0','0','0.0','0.0','0.0','0','0','0','0','0','0','0','0','0','107','0','121','0','0','The Hallowed Deathcharger','','','','','','','','','','','','','','','','16712190','','','','','','','','','','','','','','','','','16712190','Learn to summon this mount.','','','','','','','','','','','','','','','','16712188','','','','','','','','','','','','','','','','','16712188','0','0','0','0','0','0','0','0','0','0','0','0','1.0','1.0','1.0','0','0','0','0','0','0','1','0','0','0','0.0','0.0','0.0','0','0');

INSERT INTO `item_dbc` (`ID`,`ClassID`,`SubclassID`,`Sound_Override_Subclassid`,`Material`,`DisplayInfoID`,`InventoryType`,`SheatheType`) VALUES
('901000','2','8','-1','1','28707','17','1'),
('901001','12','0','-1','-1','13144','0','0'),
('901002','12','0','-1','1','5165','0','0'),
('901003','2','8','-1','1','20179','17','1'),
('901004','2','7','-1','1','5165','13','3'),
('901005','2','4','-1','2','5198','13','3'),
('901006','12','0','-1','1','1134','0','0'),
('901007','12','0','-1','1','24011','0','0'),
('901008','4','0','-1','4','31253','19','0'),
('901009','12','0','-1','7','7798','0','0'),
('901010','12','0','-1','7','7798','0','0'),
('901011','12','0','-1','-1','8471','0','0'),
('901012','12','0','-1','-1','1134','0','0'),
('901013','12','0','-1','-1','7726','0','0'),
('901014','12','0','-1','-1','7289','0','0'),
('901015','12','0','-1','-1','6639','0','0'),
('901016','12','0','-1','-1','7629','0','0'),
('901017','12','0','-1','-1','7051','0','0'),
('901018','12','0','-1','-1','7030','0','0'),
('901019','12','0','-1','-1','7726','0','0'),
('901020','12','0','-1','-1','1134','0','0'),
('901021','12','0','-1','-1','18057','0','0'),
('901022','12','0','-1','-1','7233','0','0'),
('901023','12','0','-1','-1','7292','0','0'),
('901024','12','0','-1','-1','7289','0','0'),
('901025','12','0','-1','-1','7744','0','0'),
('901026','12','0','-1','-1','8928','0','0'),
('901027','12','0','-1','-1','1168','0','0'),
('901028','12','0','-1','-1','3788','0','0'),
('901029','12','0','-1','-1','16299','0','0'),
('901030','12','0','-1','-1','19225','0','0'),
('901031','12','0','-1','-1','7051','0','0'),
('901032','12','0','-1','-1','1134','0','0'),
('901033','12','0','-1','-1','2049','0','0'),
('901034','12','0','-1','-1','7086','0','0'),
('901035','12','0','-1','-1','7346','0','0'),
('901036','12','0','-1','-1','7084','0','0'),
('901037','12','0','-1','-1','22952','0','0'),
('901038','12','0','-1','-1','3429','0','0'),
('901039','12','0','-1','-1','7726','0','0'),
('901040','12','0','-1','-1','1134','0','0'),
('901041','12','0','-1','-1','7986','0','0'),
('901042','12','0','-1','-1','8471','0','0'),
('901043','12','0','-1','-1','7913','0','0'),
('901044','12','0','-1','-1','16487','0','0'),
('901045','12','0','-1','-1','5563','0','0'),
('901046','12','0','-1','-1','6448','0','0'),
('901047','12','0','-1','-1','9860','0','0'),
('901048','12','0','-1','-1','1134','0','0'),
('901049','12','0','-1','-1','7798','0','0'),
('901050','12','0','-1','-1','24166','0','0'),
('901051','12','0','-1','-1','3788','0','0'),
('901052','12','0','-1','-1','19498','0','0'),
('901053','12','0','-1','-1','16487','0','0'),
('901054','12','0','-1','-1','31350','0','0'),
('901055','12','0','-1','-1','6014','0','0'),
('901056','12','0','-1','-1','31208','0','0'),
('901057','2','8','-1','1','24166','17','1'),
('901058','2','4','-1','1','5198','21','3');

INSERT INTO `skilllineability_dbc` (`ID`,`SkillLine`,`Spell`,`RaceMask`,`ClassMask`,`ExcludeRace`,`ExcludeClass`,`MinSkillLineRank`,`SupercededBySpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`CharacterPoints_1`,`CharacterPoints_2`) VALUES
('22000','777','110101','16','2','0','0','1','0','0','0','0','0','0'),
('22001','594','110101','16','2','0','0','1','0','0','0','0','0','0'),
('22002','777','110103','16','2','0','0','1','0','0','0','0','0','0'),
('22003','594','110103','16','2','0','0','1','0','0','0','0','0','0');

INSERT INTO `skillraceclassinfo_dbc` (`ID`,`SkillID`,`RaceMask`,`ClassMask`,`Flags`,`MinLevel`,`SkillTierID`,`SkillCostIndex`) VALUES
('971','43','16','2','128','0','0','0');

INSERT INTO `charstartoutfit_dbc` (`ID`,`RaceID`,`ClassID`,`SexID`,`OutfitID`,`ItemID_1`,`ItemID_2`,`ItemID_3`,`ItemID_4`,`ItemID_5`,`ItemID_6`,`ItemID_7`,`ItemID_8`,`ItemID_9`,`ItemID_10`,`ItemID_11`,`ItemID_12`,`ItemID_13`,`ItemID_14`,`ItemID_15`,`ItemID_16`,`ItemID_17`,`ItemID_18`,`ItemID_19`,`ItemID_20`,`ItemID_21`,`ItemID_22`,`ItemID_23`,`ItemID_24`,`DisplayItemID_1`,`DisplayItemID_2`,`DisplayItemID_3`,`DisplayItemID_4`,`DisplayItemID_5`,`DisplayItemID_6`,`DisplayItemID_7`,`DisplayItemID_8`,`DisplayItemID_9`,`DisplayItemID_10`,`DisplayItemID_11`,`DisplayItemID_12`,`DisplayItemID_13`,`DisplayItemID_14`,`DisplayItemID_15`,`DisplayItemID_16`,`DisplayItemID_17`,`DisplayItemID_18`,`DisplayItemID_19`,`DisplayItemID_20`,`DisplayItemID_21`,`DisplayItemID_22`,`DisplayItemID_23`,`DisplayItemID_24`,`InventoryType_1`,`InventoryType_2`,`InventoryType_3`,`InventoryType_4`,`InventoryType_5`,`InventoryType_6`,`InventoryType_7`,`InventoryType_8`,`InventoryType_9`,`InventoryType_10`,`InventoryType_11`,`InventoryType_12`,`InventoryType_13`,`InventoryType_14`,`InventoryType_15`,`InventoryType_16`,`InventoryType_17`,`InventoryType_18`,`InventoryType_19`,`InventoryType_20`,`InventoryType_21`,`InventoryType_22`,`InventoryType_23`,`InventoryType_24`) VALUES
('372','5','2','0','0','45','43','44','6948','2361','159','2070','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','3265','10272','9937','6418','8690','18084','6353','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','4','8','7','0','17','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0'),
('373','5','2','1','0','45','43','44','6948','2361','159','2070','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','3265','10272','9937','6418','8690','18084','6353','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','4','8','7','0','17','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0');

INSERT INTO `creaturemodeldata_dbc` (`ID`,`Flags`,`ModelName`,`SizeClass`,`ModelScale`,`BloodID`,`FootprintTextureID`,`FootprintTextureLength`,`FootprintTextureWidth`,`FootprintParticleScale`,`FoleyMaterialID`,`FootstepShakeSize`,`DeathThudShakeSize`,`SoundID`,`CollisionWidth`,`CollisionHeight`,`MountHeight`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`WorldEffectScale`,`AttachedEffectScale`,`MissileCollisionRadius`,`MissileCollisionPush`,`MissileCollisionRaise`) VALUES
('5000','2','Creature\\UndeadHorse\\AshesRideA.mdx','1','1.0','3','6','18.0','12.0','1.0','0','0','10','428','0.6111','2.031','1.984926','-1.635544','-0.462955','-0.034097','1.856299','0.462889','2.579803','1.0','1.0','0.0','0.0','0.0'),
('5001','2','Creature\\MountedDeathKnight\\AshesRideB.mdx','2','1.0','3','6','18.0','12.0','1.0','0','0','10','1428','0.6111','2.031','1.86572','-1.437208','-0.936908','-0.01994','1.993951','0.909372','3.115737','1.0','1.0','0.0','0.0','0.0'),
('5002','0','World\\AZEROTH\\ELWYNN\\PASSIVEDOODADS\\Catapult\\Catapult.mdx','0','1.0','3','4','18.0','12.0','1.0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0.0','0.0','0.0','1.0','1.0','0.0','0.0','0.0');

INSERT INTO `creaturedisplayinfo_dbc` (`ID`,`ModelID`,`SoundID`,`ExtendedDisplayInfoID`,`CreatureModelScale`,`CreatureModelAlpha`,`TextureVariation_1`,`TextureVariation_2`,`TextureVariation_3`,`PortraitTextureName`,`BloodLevel`,`BloodID`,`NPCSoundID`,`ParticleColorID`,`CreatureGeosetData`,`ObjectEffectPackageID`) VALUES
('32755','5000','0','0','1.0','255','AshesSkinA','','','','1','0','0','0','0','0'),
('32756','5001','0','0','1.0','255','AshesSkinB','','','','-1','0','0','0','0','0'),
('110200','57','0','110200','1.0','255','','','','','1','0','82','0','0','0'),
('110201','57','0','110201','1.0','255','','','','','1','0','82','0','0','0'),
('110202','57','0','110202','1.0','255','','','','','0','0','82','0','0','0'),
('110203','58','0','110203','1.0','255','','','','','1','0','79','0','0','0'),
('110204','57','0','110204','1.0','255','','','','','0','0','82','0','0','0'),
('110300','5002','0','0','1.0','255','','','','','0','0','0','0','0','0'),
('110301','57','0','110301','1.0','255','','','','','1','0','82','0','0','0'),
('110302','57','0','110302','1.0','255','','','','','1','0','82','0','0','0'),
('110303','58','0','110303','1.0','255','','','','','1','0','79','0','0','0'),
('110304','57','0','110304','1.0','255','','','','','1','0','82','0','0','0'),
('110305','58','0','110305','1.0','255','','','','','1','0','79','0','0','0'),
('110306','57','0','110306','1.0','255','','','','','1','0','82','0','0','0'),
('110307','58','0','110307','1.0','255','','','','','1','0','79','0','0','0'),
('110308','58','0','110308','1.0','255','','','','','1','0','79','0','0','0'),
('110309','57','0','110309','1.0','255','','','','','1','0','82','0','0','0');

INSERT INTO `creaturedisplayinfoextra_dbc` (`ID`,`DisplayRaceID`,`DisplaySexID`,`SkinID`,`FaceID`,`HairStyleID`,`HairColorID`,`FacialHairID`,`NPCItemDisplay1`,`NPCItemDisplay2`,`NPCItemDisplay3`,`NPCItemDisplay4`,`NPCItemDisplay5`,`NPCItemDisplay6`,`NPCItemDisplay7`,`NPCItemDisplay8`,`NPCItemDisplay9`,`NPCItemDisplay10`,`NPCItemDisplay11`,`Flags`,`BakeName`) VALUES
('110200','5','0','0','3','0','9','9','28389','27361','0','28398','4500','28402','27357','0','27358','0','0','0','AshesPrincipal1.blp'),
('110201','5','0','0','6','9','4','1','0','25677','7016','40746','4500','24506','6820','0','6822','0','0','0','AshesPrincipal2.blp'),
('110202','5','0','3','5','8','7','5','0','0','9891','0','16704','16701','10711','12935','0','0','0','0','AshesPrincipal3.blp'),
('110203','5','1','1','4','4','5','1','43221','0','7843','12653','0','0','28010','0','0','0','0','0','AshesPrincipal4.blp'),
('110204','5','0','1','7','5','9','10','0','27336','53424','34799','16767','16701','25227','12935','25224','0','0','0','AshesPrincipal5.blp'),
('110301','5','0','5','8','7','6','4','0','30318','52960','27356','14174','25833','40765','0','40763','65733','13984','0','AshesLook110301.blp'),
('110302','5','0','0','8','0','6','5','33195','43968','52960','27356','14174','25833','41829','0','27341','65733','0','0','AshesLook110302.blp'),
('110303','5','1','2','3','4','5','6','33195','43968','52960','27356','14174','25833','41829','0','27341','65733','0','0','AshesLook110303.blp'),
('110304','5','0','0','3','0','9','9','16093','27361','0','28398','4500','28402','27357','0','27358','0','23091','0','AshesLook110304.blp'),
('110305','5','1','4','1','6','3','5','19728','31130','2163','27356','4500','24506','10711','0','27778','0','0','0','AshesLook110305.blp'),
('110306','5','0','2','3','0','9','14','19728','31130','2163','27356','4500','24506','10711','0','27778','0','0','0','AshesLook110306.blp'),
('110307','5','1','4','8','3','9','0','0','52161','0','26074','14515','12402','26077','0','26075','0','0','0','AshesLook110307.blp'),
('110308','5','1','3','6','1','8','0','0','0','36133','16871','14515','18478','15412','0','28680','35396','0','0','AshesLook110308.blp'),
('110309','5','0','2','11','7','6','11','0','27904','0','52450','14515','52997','39414','0','27901','54175','23747','0','AshesLook110309.blp');

INSERT INTO `gameobjectdisplayinfo_dbc` (`ID`,`ModelName`,`Sound_1`,`Sound_2`,`Sound_3`,`Sound_4`,`Sound_5`,`Sound_6`,`Sound_7`,`Sound_8`,`Sound_9`,`Sound_10`,`GeoBoxMinX`,`GeoBoxMinY`,`GeoBoxMinZ`,`GeoBoxMaxX`,`GeoBoxMaxY`,`GeoBoxMaxZ`,`ObjectEffectPackageID`) VALUES
('9700','World\\Lordaeron\\AlteracMountains\\PassiveDoodads\\Dalaran\\DalaranDome.mdx','0','0','0','0','0','0','0','0','0','0','-222.0','-222.0','-12.0','222.0','222.0','222.0','0'),
('9701','World\\wmo\\Northrend\\Dalaran\\ND_Dalaran.wmo','0','0','0','0','0','0','0','0','0','0','-336.419586','-379.132111','-325.458801','277.268585','323.174286','549.878723','0'),
('9703','World\\wmo\\Ashes\\AshesCityB.wmo','0','0','0','0','0','0','0','0','0','0','-112.139999','-126.379997','-108.489998','92.419998','107.720001','183.289993','0'),
('9705','World\\Lordaeron\\TirisfalGlade\\PassiveDoodads\\Outposts\\TirisfalOutpost04.mdx','0','0','0','0','0','0','0','0','0','0','-5.0','-2.5','0.0','5.0','2.5','4.0','0'),
('9706','World\\wmo\\Dungeon\\ND_Necropolis\\DeathKnightNecropolis.wmo','0','0','0','0','0','0','0','0','0','0','-238.0','-238.0','-65.0','238.0','238.0','242.0','0'),
('9707','World\\Azeroth\\BurningSteppes\\PassiveDoodads\\Trees\\AshTree02.mdx','0','0','0','0','0','0','0','0','0','0','-6.0','-6.0','0.0','6.0','6.0','18.0','0'),
('9708','World\\Lordaeron\\TirisfalGlade\\PassiveDoodads\\Trees\\TirisfallFallenTree03.mdx','0','0','0','0','0','0','0','0','0','0','-9.0','-9.0','-2.0','9.0','9.0','7.0','0'),
('9709','World\\Azeroth\\Duskwood\\Buildings\\GypsyWagon\\GypsyWagon.mdx','0','0','0','0','0','0','0','0','0','0','-6.0','-6.0','0.0','6.0','6.0','7.0','0'),
('9667','creature\\portal\\portalbluearcane.mdx','0','0','0','0','0','0','0','0','0','0','-3.0','-3.0','0.0','3.0','3.0','6.0','0'),
('9668','world\\generic\\nightelf\\passive doodads\\furniture\\elvenstonetable01.mdx','0','0','0','0','0','0','0','0','0','0','-0.93','-0.93','-0.01','0.92','0.92','1.84','0'),
('9669','world\\generic\\nightelf\\passive doodads\\gazibos\\kalidargazibo.mdx','0','0','0','0','0','0','0','0','0','0','-5.47','-5.46','-0.38','5.79','5.92','20.0','0'),
('9670','world\\generic\\nightelf\\passive doodads\\glaivethrower\\nightelfglaivethrower_doodad01.mdx','0','0','0','0','0','0','0','0','0','0','-5.73','-4.44','0.0','5.86','4.8','5.47','0'),
('9671','world\\generic\\nightelf\\passive doodads\\pottery\\elvenpottery03.mdx','0','0','0','0','0','0','0','0','0','0','-1.14','-1.16','-0.03','1.17','1.15','0.72','0'),
('9672','world\\generic\\nightelf\\passive doodads\\pottery\\elvenpottery04.mdx','0','0','0','0','0','0','0','0','0','0','-0.67','-0.71','0.0','0.74','0.69','2.36','0'),
('9673','world\\generic\\nightelf\\passive doodads\\ruins\\azrelfruin01.mdx','0','0','0','0','0','0','0','0','0','0','-12.14','-11.02','-0.26','8.81','12.67','29.94','0'),
('9674','world\\generic\\nightelf\\passive doodads\\ruins\\azrelfruin08.mdx','0','0','0','0','0','0','0','0','0','0','-9.45','-2.97','-0.43','8.91','3.46','21.32','0'),
('9675','world\\generic\\nightelf\\passive doodads\\ruins\\azrelfruin10.mdx','0','0','0','0','0','0','0','0','0','0','-9.22','-0.73','-0.21','8.67','1.7','8.46','0'),
('9676','world\\generic\\nightelf\\passive doodads\\statues\\statuenepriestess.mdx','0','0','0','0','0','0','0','0','0','0','-3.0','-3.0','0.0','3.0','3.0','6.0','0'),
('9677','world\\generic\\nightelf\\passive doodads\\wagons\\nightelfcart.mdx','0','0','0','0','0','0','0','0','0','0','-1.06','-2.44','-0.01','1.25','2.43','3.73','0'),
('9678','world\\generic\\nightelf\\passive doodads\\wagons\\nightelfwagon.mdx','0','0','0','0','0','0','0','0','0','0','-2.51','-4.64','-0.06','2.3','4.46','4.92','0'),
('9679','world\\wmo\\kalimdor\\buildings\\classicalelfruins\\azrclassicalelfruin01.wmo','0','0','0','0','0','0','0','0','0','0','-15.96','-16.68','-1.25','17.66','18.25','35.13','0'),
('9680','world\\wmo\\kalimdor\\buildings\\classicalelfruins\\azrclassicalelfruin05.wmo','0','0','0','0','0','0','0','0','0','0','-20.16','-16.06','-1.98','22.13','16.31','36.51','0'),
('9681','world\\wmo\\kalimdor\\buildings\\nightelfguardtower\\dsnightelfguardtower.wmo','0','0','0','0','0','0','0','0','0','0','-21.85','-17.51','-0.65','18.71','17.5','66.67','0'),
('9682','world\\wmo\\kalimdor\\buildings\\nightelfguardtower\\nightelfpvpguardtower.wmo','0','0','0','0','0','0','0','0','0','0','-34.21','-18.92','-1.42','19.39','18.64','72.58','0'),
('9683','world\\expansion01\\doodads\\generic\\bloodelf\\crate\\be_crate01.mdx','0','0','0','0','0','0','0','0','0','0','-0.67','-0.95','-0.01','0.67','0.95','0.38','0'),
('9660','WORLD\\EXPANSION01\\DOODADS\\GENERIC\\BLOODELF\\PILLOWS\\BE_PILLOW_01.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9661','WORLD\\EXPANSION01\\DOODADS\\GENERIC\\BLOODELF\\PLANTERS\\BE_PLANTER_SHORT_01.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9662','WORLD\\EXPANSION01\\DOODADS\\GENERIC\\BLOODELF\\TENTS\\BE_TENT01.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9663','WORLD\\EXPANSION01\\DOODADS\\GENERIC\\BLOODELF\\TREES\\SILVERMOONTREE09.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9664','WORLD\\EXPANSION01\\DOODADS\\GHOSTLANDS\\PLANTER\\GHOSTLAND_PLANTER_01.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9665','WORLD\\EXPANSION01\\DOODADS\\GHOSTLANDS\\PLANTER\\GHOSTLAND_PLANTER_02.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0'),
('9666','WORLD\\EXPANSION01\\DOODADS\\GHOSTLANDS\\PLANTER\\GHOSTLAND_PLANTER_03.mdx','0','0','0','0','0','0','0','0','0','0','0.0','0.0','0.0','0.0','0.0','0.0','0');

-- Acherus, which the core shows by itself (src/cornerstone.cpp)
DELETE FROM `gameobject_template` WHERE `entry` BETWEEN 9690000 AND 9699999;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`) VALUES (9690000,5,9706,'Acherus: The Ebon Hold',1);
