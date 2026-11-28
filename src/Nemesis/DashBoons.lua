------ Adding GameStateRequirements for all
-- Zeus
-- Hera
-- Poseidon
-- Demeter
-- Apollo
TraitData.ApolloSprintBoon.GameStateRequirements = TraitData.ApolloSprintBoon.GameStateRequirements or {}
-- Aphrodite
-- Hephaestus
-- Hestia
-- Ares
--Artemis
--Hermes
TraitData.SprintShieldBoon.GameStateRequirements = TraitData.SprintShieldBoon.GameStateRequirements or {}
--Hades

--Dionysus

------ Removing old Cast from pool
-- Zeus
-- Hera
-- Poseidon
-- Demeter
-- Apollo
table.insert(TraitData.ApolloSprintBoon.GameStateRequirements, {
  Path = {"CurrentRun", "Hero", "TraitDictionary"},
  HasNone = {"NemesisAspect"}
})
-- Aphrodite
-- Hephaestus
-- Hestia
-- Ares
-- Artemis
-- Dionysus
--Hermes
table.insert(TraitData.SprintShieldBoon.GameStateRequirements, {
  Path = {"CurrentRun", "Hero", "TraitDictionary"},
  HasNone = {"NemesisAspect"}
})
-- Hades


--Adding new Cast Boons

OverwriteTableKeys(TraitData, {

	--Zeus
	--Hera
	--Poseidon
  --Demeter
  --Apollo
  NemesisApolloSprintBoon =
	{
		Icon = "Boon_Apollo_28",
		InheritFrom = { "BaseTrait", "FireBoon"},
		Slot = "Rush",
		WeaponDataOverride =
		{
			WeaponSprint =
			{
				Sounds =
				{
					ChargeSounds =
					{
						{
							Name = "/SFX/Player Sounds/ApolloSprintLoop" ,
							StoppedBy = { "ChargeCancel" }
						},
					},
				},
			}
		},
		RarityLevels =
		{
			Common =
			{
				Multiplier = 1.0,
			},
			Rare =
			{
				Multiplier = 4/3,
			},
			Epic =
			{
				Multiplier = 5/3,
			},
			Heroic =
			{
				Multiplier = 2,
			},
		},
		OnSprintAction = 
		{
			EffectName = "BlindEffect",
		},
		PropertyChanges = 
		{
			{
				WeaponNames = { "WeaponSprint" },
				WeaponProperty = "SelfVelocity",
				BaseValue = 297,
				ChangeType = "Add",
				ExcludeLinked = true,
				MinMultiplier = 0.25,
				IdenticalMultiplier =
				{
					Value = -0.75,
				},
			},
			{
				WeaponNames = { "WeaponSprint"},
				WeaponProperty = "SelfVelocityCap",
				BaseValue = 133.5,
				ChangeType = "Add",
				ExcludeLinked = true,
				MinMultiplier = 0.25,
				IdenticalMultiplier =
				{
					Value = -0.75,
				},
				ReportValues = { ReportedBaseSpeed = "ChangeValue" },
			},
			{
				WeaponName = "WeaponSprint",
				EffectName = "ApolloControl",
				EffectProperty = "Active",
				ChangeValue = false,
				ExcludeLinked = true,
			},
			{
				WeaponName = "WeaponSprint",
				EffectName = "SprintFx",
				EffectProperty = "BackFx",
				ChangeValue = "MelSprintFxSpawner_Apollo"
			},
		},
		
		StatLines =
		{
			"SprintSpeedStatDisplay1",
		},
		ExtractValues =
		{
			{
				Key = "ReportedBaseSpeed",
				ExtractAs = "TooltipSpeed",
				Format = "PercentOfBase",
				BaseType = "Weapon",
				BaseName = "WeaponSprint",
				BaseProperty = "SelfVelocityCap",
			},
			{
				ExtractAs = "BlindChance",
				SkipAutoExtract = true,
				External = true,
				BaseType = "EffectData",
				BaseName = "BlindEffect",
				BaseProperty = "MissChance",
				Format = "Percent"
			},
			{
				ExtractAs = "BlindDuration",
				SkipAutoExtract = true,
				External = true,
				BaseType = "EffectData",
				BaseName = "BlindEffect",
				BaseProperty = "Duration",
			},
		},
		GameStateRequirements = {
			{
				Path = {"CurrentRun", "Hero", "TraitDictionary"},
				HasAll = {"NemesisAspect"}
			}
		},
  	},
  --Aphrodite
  --Hephaestus
  --Hestia
  --Ares
  --Artemis
  --Hermes
  NemesisSprintShieldBoon =
	{
		Icon = "Boon_Hermes_42",
		InheritFrom = { "BaseTrait", "FireBoon"},
		RarityLevels =
		{
			Common =
			{
				Multiplier = 1.0,
			},
			Rare =
			{
				Multiplier = 2,
			},
			Epic =
			{
				Multiplier = 3,
			},
			Heroic =
			{
				Multiplier = 4,
			},
		},
		SetupFunction =
		{
			Name = "SprintShieldSetup",
			Args =
			{
				SprintShields = { BaseValue = 1 },
				ActiveVfx = "HermesSprintShieldFx",
				TraitName = "SprintShieldBoon",
				ReportValues = { ReportedShields = "SprintShields" ,}
			},
			RunOnce = true
		},
		OnSprintStartAction = 
		{
			FunctionName = "SprintShieldPresentation",
		},
		
		OnSprintEndAction = 
		{
			FunctionName = "SprintShieldEndPresentation",
		},
		PropertyChanges = 
		{
			{
				WeaponNames = { "WeaponSprint", },
				WeaponProperty = "SelfVelocity",
				ChangeValue = 297,
				ChangeType = "Add",
				ExcludeLinked = true,
				ReportValues = {ReportedBaseSpeed = "ChangeValue"},
			},
			{
				WeaponNames = { "WeaponSprint",},
				WeaponProperty = "SelfVelocityCap",
				ChangeValue = 133.5,
				ChangeType = "Add",
				ExcludeLinked = true,
			},
			{
				WeaponName = "WeaponSprint",
				EffectName = "ApolloControl",
				EffectProperty = "Active",
				ChangeValue = true,
				ExcludeLinked = true,
			},
		},
		
		StatLines =
		{
			"SprintShieldStatDisplay1",
		},
		ExtractValues =
		{
			{
				Key = "ReportedShields",
				ExtractAs = "TooltipShields",
			},
			{
				Key = "ReportedBaseSpeed",
				ExtractAs = "TooltipSpeed",
				Format = "PercentOfBase",
				BaseType = "Weapon",
				BaseName = "WeaponSprint",
				BaseProperty = "SelfVelocity",
			},
		},
		GameStateRequirements = {
			{
				Path = {"CurrentRun", "Hero", "TraitDictionary"},
				HasAll = {"NemesisAspect"}
			}
		},
  	},
	--Hades
})

------ Inserting new traits to Loot Tables
--Zeus
--Hera
--Poseidon
--Demeter
--Apollo
table.insert( LootData.ApolloUpgrade.WeaponUpgrades, "NemesisApolloSprintBoon" )
table.insert( LootData.ApolloUpgrade.PriorityUpgrades, 4, "NemesisApolloSprintBoon" )
--Aphrodite
--Hephaestus
--Hestia
--Ares
--Artemis
--Hermes
table.insert( LootData.HermesUpgrade.Traits, "NemesisSprintShieldBoon" )
--Hades


--Adding Nemesis Codex Requierments
OverwriteTableKeys(TraitRequirements, {
	NemesisApolloSprintBoon = { OneOf = { "NemesisAspect" }, },
	NemesisSprintShieldBoon = { OneOf = { "NemesisAspect" }, },
})

--Adding for Duo Requierement
table.insert(LinkedTraitData.ApolloCoreTraits, "NemesisApolloSprintBoon")
table.insert(LinkedTraitData.ApolloBlindTraits, "NemesisApolloSprintBoon")
table.insert(TraitRequirements.DoubleExManaBoon.OneFromEachSet[2], "NemesisApolloSprintBoon")
table.insert(TraitRequirements.RaiseDeadBoon.OneFromEachSet[2], "NemesisApolloSprintBoon")
table.insert(TraitRequirements.PoseidonSplashSprintBoon.OneFromEachSet[3], "NemesisApolloSprintBoon")

table.insert(TraitRequirements.TimeStopLastStandBoon.OneOf, "NemesisSprintShieldBoon")