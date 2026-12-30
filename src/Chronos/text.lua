--inserting Keywords
local newKeywords = {
    "TitanTime"
}
game.ConcatTableValuesIPairs(game.KeywordList, newKeywords)
--Inserts text
local TextOrder = {
"Id",
"InheritFrom",
"DisplayName",
"Description",
"OverwriteLocalization",
}

local function insertChronosTraits(data, entries)
    for _, entry in ipairs(entries) do
        table.insert(data.Texts, sjson.to_object(entry, TextOrder))
    end
    return data
end

local chronosTraitEntries_en = {
    -- Chronos Aspect
    {
        Id = "ChronosAspect",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Chronos",
        Description = "The {$Keywords.TitanTime}.",
    },
    {
        Id = "TitanTime",
        InheritFrom = "BaseTooltip",
        DisplayName = "Titan of Time",
        Description = "Your {$Keywords.Cast} freezes enemies in stasis and your {$Keywords.Dash} is a long range teleport with no {$Keywords.Sprint}.",
    },
    {
        Id = "ChronosAspect_Shop",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Chronos, The Titan of Time:",
    },
    {
        Id = "ChronosAspect_Upgrade",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Chronos {$TooltipData.AspectRarityText}",
    },
    {
        Id = "ChronosAspect_FlavorText",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Grandfather Time, Father of gods who once ruled a Golden Age.",
    },
    {
        Id = "ChronosAspectStatDisplay",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "",
        Description = "",
    },
    -- Chronos Dresses
    {
        Id = "ChronosVitalityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Emerald Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you restore {#UpgradeFormat}{$TooltipData.ExtractData.TooltipHeal}{#Prev}{!Icons.Health} whenever you exit a {$Keywords.RoomAlt}.",
    },
    {
        Id = "ChronosManaCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Azure Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you restore {#ManaFormat}{$TooltipData.ExtractData.TooltipManaRecovery}{#Prev}{!Icons.Mana} every {#BoldFormat}1 Sec.",
    },
    {
        Id = "ChronosAgilityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Lavender Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you {$Keywords.HoldAlt} {#UpgradeFormat}{$TooltipData.ExtractData.TooltipSpeed}% {#Prev}faster.",
    },
    {
        Id = "ChronosCastDamageCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Fuchsia Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes your {$Keywords.CastSet} deal {#UpgradeFormat}{$TooltipData.ExtractData.TooltipDamage:P} {#Prev} damage.",
    },
    {
        Id = "ChronosIncomeCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Gilded Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that grants {#MoneyFormatBold}+{$TooltipData.ExtractData.TooltipCash}{!Icons.Currency} {#Prev}whenever you exit a {$Keywords.RoomAlt}.",
    },
    {
        Id = "ChronosHighArmorCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Onyx Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that creates {#BoldFormatGraft}+{$TooltipData.ExtractData.ResourceCount}{#Prev}{!Icons.MetaFabricIcon} now.",
    },
    {
        Id = "ChronosEscalatingCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Crimson Doublet",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you deal more damage and {#UpgradeFormat}{$TooltipData.ExtractData.IncreasePerRoom:P} {#Prev}after each {$Keywords.EncounterAlt}.",
    },
    -- Chronos Hammers
    {
        Id = "ChronosTelescopicSwing",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Rip in Time",
        Description = "Your {$Keywords.Attack} tears the fabric of reality leaving ripples in its wake.",
    },
    {
        Id = "ChronosRadialCast",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Time's Orbit",
        Description = "Your {$Keywords.Cast} fires {#UpgradeFormat}6 {#Prev} orbiting projectiles.",
    },
    {
        Id = "ChronosTeleportRift",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Frozen Pocket",
        Description = "Your {$Keywords.Dash} leaves a time bubble behind.",
    },
    {
        Id = "ChronosDualGrind",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Looped Arc",
        Description = "Your {$Keywords.SpecialEX} fires an additional Arc behind you.",
    },
    {
        Id = "ChronosSpecialDamage",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Wind Cuts",
        Description = "Your {$Keywords.Special} deals low damage at a rapid interval.",
    },
    {
        Id = "ChronosTriplePurge",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Golden Sale",
        Description = "Your Boons purge for triple the gold.",
    },
    -- Dash Boons
    {
        Id = "ChronosZeusSprintBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "Thunder Dash",
        Description = "{$Keywords.Dash} causes surrounding foes to be struck by two lightning bolts.",
    },
    {
        Id = "ChronosHeraSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Nexus Dash",
        Description = "Your {$Keywords.Dash} create a fissure that deals damage in a long line.",
    },
    {
        Id = "ChronosPoseidonSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Breaker Dash",
        Description = "After {$Keywords.Dash}, create a wave blast that knocks foes away.",
    },
    {
        Id = "ChronosDemeterSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Frigid Dash",
        Description = "Your {$Keywords.Dash} create a gust of wind that that slows enemies.",
    },
    {
        Id = "ChronosApolloSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Blinding Dash",
        Description = "Before and after {$Keywords.Dash}, Create a blinding blast.",
    },
    {
        Id = "ChronosHestiaSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Heat Dash",
        Description = "Your {$Keywords.Dash} leaves a cinder trail, and any damage you take from burning is reduced to {$TraitData.ChronosHestiaSprintBoon.DamageClamps.Value}.",
    },
    -- Hexes
    {
        Id = "SpellChronosCircleTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Wheel of Time",
        Description = "Your {$Keywords.Spell} fires an expanding ring that deals {#BoldFormatGraft}200 {#Prev}Damage.",
    },
    {
        Id = "ChronosCircleInTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Closing In",
        Description = "Your {$Keywords.Spell} fires an additional shrinking ring that deals {#BoldFormatGraft}200 {#Prev}Damage.",
    },
    {
        Id = "ChronosCircleBlindTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Blinding Halo",
        Description = "Your {$Keywords.Spell} inflicts {$Keywords.Blind} on affected enemies.",
    },
    {
        Id = "ChronosCircleGlowTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Shining Halo",
        Description = "Your {$Keywords.Spell} inflicts {$Keywords.DelayedKnockback} on affected enemies.",
    },
    {
        Id = "ChronosCircleWeakTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Bewildering Halo",
        Description = "Your {$Keywords.Spell} inflicts {$Keywords.Weak} on affected enemies.",
    },
    {
        Id = "ChronosCircleDamageTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Old Scars",
        Description = "Your {$Keywords.Spell} deals increased damage.",
    },
    {
        Id = "ChronosCircleArtemisTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Aim of Artemis",
        Description = "Your {$Keywords.Spell} can be {$Keywords.FirstTimeSpell}: Your {$Keywords.Spell} may deal {$Keywords.Crit}  and {$TraitData.AresStatusDoubleDamageBoon.DamagePercent:F} damage.",
    },
    {
        Id = "DoubleDamageChanceStatDisplay2",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}Double Damage Chance:",
        Description = "{$TooltipData.StatDisplay2}",
    },
    {
        Id = "SpellChronosSummonTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Summon Tempus",
        Description = "Your {$Keywords.Spell} Summons a Healing Tempus for 12 seconds.",
    },
    {
        Id = "ChronosSummonHealthTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Tempus Vigor",
        Description = "Your Summoned Tempus has {$TooltipData.ExtractData.MaxHealth} increased Max Health.",
    },
    {
        Id = "ChronosSummonDurationTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "More Sand",
        Description = "Your {$Keywords.Spell} Summon remains for +{$TooltipData.ExtractData.DurationAmount} seconds.",
    },
    {
        Id = "ChronosSummonUsesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Abundant Tempus",
        Description = "You can use your {$Keywords.Spell} {#UpgradeFormat}+{$TooltipData.ExtractData.BonusUses} {#Prev}time before using a {$Keywords.Fountain}.",
    },
    {
        Id = "ChronosDoubleHealTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Rejuvenation",
        Description = "Your {$Keywords.Spell} Summon Healing twice as quickly.",
    },
    {
        Id = "ChronosRolloverUsesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Conservation",
        Description = "Using {$Keywords.FountainPlural} grants {#UpgradeFormat}+{$TraitData.SpellChronosSummonTrait.MaxUses} {#Prev}uses of your {$Keywords.Spell}, even if you still have uses left.",
    },
    {
        Id = "ChronosSummonChaosTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Curiosity of Chaos",
        Description = "Your {$Keywords.Spell} can be {$Keywords.FirstTimeSpell}: Your {$Keywords.Spell} Summons a random {$Keywords.MiniBoss}.",
    },
    {
        Id = "SpellChronosClockTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Broken Clock",
        Description = "Your {$Keywords.Spell} fires two linear explosions, one vertical, one horizontal.",
    },
    {
        Id = "ChronosClockSize",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "New Casing",
        Description = "Your {$Keywords.Spell} is larger.",
    },
    {
        Id = "ChronosClockDiagonalOneTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Noon to Night",
        Description = "Your {$Keywords.Spell} fires at 1 and 2 O'clock.",
    },
    {
        Id = "ChronosClockDiagonalTwoTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "AfterNoon to Dawn",
        Description = "Your {$Keywords.Spell} fires at 4 and 5 O'clock.",
    },
    {
        Id = "ChronosClockHermesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Urgency of Hermes",
        Description = "Your {$Keywords.Spell} can be {$Keywords.FirstTimeSpell}: Your {$Keywords.Spell} fires consecutively with the rotation of the clock.",
    },
}

local chronosTraitEntries_ko = {
    -- Chronos Aspect
    {
        Id = "ChronosAspect",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "크로노스",
        Description = "{$Keywords.TitanTime}.",
    },
    {
        Id = "TitanTime",
        InheritFrom = "BaseTooltip",
        DisplayName = "시간의 티탄",
        Description = "{$Keywords.Cast}으로 적을 시간 정지 상태에 가두고, {$Keywords.Dash}가 {$Keywords.Sprint} 없는 장거리 순간이동으로 바뀝니다.",
    },
    {
        Id = "ChronosAspect_Shop",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "시간의 티탄, 크로노스:",
    },
    {
        Id = "ChronosAspect_Upgrade",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "크로노스 {$TooltipData.AspectRarityText}",
    },
    {
        Id = "ChronosAspect_FlavorText",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "시간의 할아버지이자, 한때 황금기를 다스렸던 신들의 아버지.",
    },
    {
        Id = "ChronosAspectStatDisplay",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "",
        Description = "",
    },
    -- Chronos Dresses
    {
        Id = "ChronosVitalityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "에메랄드 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.RoomAlt}을 떠날 때마다 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipHeal}{#Prev}{!Icons.Health}을 회복합니다.",
    },
    {
        Id = "ChronosManaCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "하늘빛 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {#BoldFormat}1초마다 {#ManaFormat}{$TooltipData.ExtractData.TooltipManaRecovery}{#Prev}{!Icons.Mana}을 회복합니다.",
    },
    {
        Id = "ChronosAgilityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "라벤더 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.HoldAlt} 속도가 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipSpeed}%{#Prev} 빨라집니다.",
    },
    {
        Id = "ChronosCastDamageCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "자홍빛 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.CastSet}의 피해가 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipDamage:P}{#Prev} 증가합니다.",
    },
    {
        Id = "ChronosIncomeCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "황금빛 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.RoomAlt}을 떠날 때마다 {#MoneyFormatBold}+{$TooltipData.ExtractData.TooltipCash}{!Icons.Currency}{#Prev}을 얻습니다.",
    },
    {
        Id = "ChronosHighArmorCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "흑요석 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용하고 즉시 {#BoldFormatGraft}+{$TooltipData.ExtractData.ResourceCount}{#Prev}{!Icons.MetaFabricIcon}을 생성합니다.",
    },
    {
        Id = "ChronosEscalatingCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "진홍빛 예복",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 더 큰 피해를 주며, {$Keywords.EncounterAlt}을 마칠 때마다 {#UpgradeFormat}{$TooltipData.ExtractData.IncreasePerRoom:P}{#Prev}씩 추가 증가합니다.",
    },
    -- Chronos Hammers
    {
        Id = "ChronosTelescopicSwing",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "시간의 균열",
        Description = "{$Keywords.Attack}이 현실의 결을 찢어 지나간 자리에 파문을 남깁니다.",
    },
    {
        Id = "ChronosRadialCast",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "시간의 궤도",
        Description = "{$Keywords.Cast}이 공전하는 투사체 {#UpgradeFormat}6개{#Prev}를 발사합니다.",
    },
    {
        Id = "ChronosTeleportRift",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "얼어붙은 틈새",
        Description = "{$Keywords.Dash}가 지나간 자리에 시간 방울을 남깁니다.",
    },
    {
        Id = "ChronosDualGrind",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "순환하는 호",
        Description = "{$Keywords.SpecialEX}이 등 뒤로도 호를 하나 더 발사합니다.",
    },
    {
        Id = "ChronosSpecialDamage",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "바람 가르기",
        Description = "{$Keywords.Special}이 빠른 간격으로 약한 피해를 연타합니다.",
    },
    {
        Id = "ChronosTriplePurge",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "황금 매각",
        Description = "은혜 정화 시 받는 황금이 세 배가 됩니다.",
    },
    -- Dash Boons
    {
        Id = "ChronosZeusSprintBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "천둥 질주",
        Description = "{$Keywords.Dash} 시 주변 적에게 번개 두 줄기가 내리칩니다.",
    },
    {
        Id = "ChronosHeraSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "결속 질주",
        Description = "{$Keywords.Dash} 시 긴 직선상으로 피해를 주는 균열을 생성합니다.",
    },
    {
        Id = "ChronosPoseidonSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "쇄도 질주",
        Description = "{$Keywords.Dash} 후 적을 밀어내는 파도 폭발을 일으킵니다.",
    },
    {
        Id = "ChronosDemeterSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "혹한 질주",
        Description = "{$Keywords.Dash} 시 적을 둔화시키는 돌풍을 일으킵니다.",
    },
    {
        Id = "ChronosApolloSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "눈부신 질주",
        Description = "{$Keywords.Dash} 전후로 눈을 멀게 하는 폭발을 일으킵니다.",
    },
    {
        Id = "ChronosHestiaSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "열기 질주",
        Description = "{$Keywords.Dash}가 불씨 흔적을 남기며, 화상으로 받는 모든 피해가 {$TraitData.ChronosHestiaSprintBoon.DamageClamps.Value}로 감소합니다.",
    },
    -- Hexes
    {
        Id = "SpellChronosCircleTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "시간의 수레바퀴",
        Description = "{$Keywords.Spell}이 {#BoldFormatGraft}200{#Prev} 피해를 주는 확장 고리를 발사합니다.",
    },
    {
        Id = "ChronosCircleInTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "조여오는 고리",
        Description = "{$Keywords.Spell}이 {#BoldFormatGraft}200{#Prev} 피해를 주는 수축 고리를 추가로 발사합니다.",
    },
    {
        Id = "ChronosCircleBlindTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "눈부신 후광",
        Description = "{$Keywords.Spell}에 적중한 적에게 {$Keywords.Blind}를 부여합니다.",
    },
    {
        Id = "ChronosCircleGlowTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "찬란한 후광",
        Description = "{$Keywords.Spell}에 적중한 적에게 {$Keywords.DelayedKnockback}을 부여합니다.",
    },
    {
        Id = "ChronosCircleWeakTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "현혹의 후광",
        Description = "{$Keywords.Spell}에 적중한 적에게 {$Keywords.Weak}를 부여합니다.",
    },
    {
        Id = "ChronosCircleDamageTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "오래된 흉터",
        Description = "{$Keywords.Spell}의 피해가 증가합니다.",
    },
    {
        Id = "ChronosCircleArtemisTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "아르테미스의 조준",
        Description = "{$Keywords.Spell}이 {$Keywords.FirstTimeSpell}이 될 수 있습니다: {$Keywords.Spell}이 {$Keywords.Crit} 및 {$TraitData.AresStatusDoubleDamageBoon.DamagePercent:F} 피해를 가할 수 있습니다.",
    },
    {
        Id = "DoubleDamageChanceStatDisplay2",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}2배 피해 확률:",
        Description = "{$TooltipData.StatDisplay2}",
    },
    {
        Id = "SpellChronosSummonTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "템푸스 소환",
        Description = "{$Keywords.Spell}이 12초 동안 치유하는 템푸스를 소환합니다.",
    },
    {
        Id = "ChronosSummonHealthTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "템푸스의 활력",
        Description = "소환된 템푸스의 최대 생명력이 {$TooltipData.ExtractData.MaxHealth} 증가합니다.",
    },
    {
        Id = "ChronosSummonDurationTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "더 많은 모래",
        Description = "{$Keywords.Spell} 소환수의 지속 시간이 +{$TooltipData.ExtractData.DurationAmount}초 증가합니다.",
    },
    {
        Id = "ChronosSummonUsesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "풍부한 템푸스",
        Description = "{$Keywords.Fountain}을 사용하기 전까지 {$Keywords.Spell}을 {#UpgradeFormat}+{$TooltipData.ExtractData.BonusUses}회{#Prev} 더 사용할 수 있습니다.",
    },
    {
        Id = "ChronosDoubleHealTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "회춘",
        Description = "{$Keywords.Spell} 소환수의 치유 속도가 두 배로 빨라집니다.",
    },
    {
        Id = "ChronosRolloverUsesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "보존",
        Description = "사용 횟수가 남아 있더라도 {$Keywords.FountainPlural}을 사용하면 {$Keywords.Spell} 사용 횟수가 {#UpgradeFormat}+{$TraitData.SpellChronosSummonTrait.MaxUses}회{#Prev} 추가됩니다.",
    },
    {
        Id = "ChronosSummonChaosTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "카오스의 호기심",
        Description = "{$Keywords.Spell}이 {$Keywords.FirstTimeSpell}이 될 수 있습니다: {$Keywords.Spell}이 무작위 {$Keywords.MiniBoss}를 소환합니다.",
    },
    {
        Id = "SpellChronosClockTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "부서진 시계",
        Description = "{$Keywords.Spell}이 수직과 수평으로 두 줄기의 직선 폭발을 발사합니다.",
    },
    {
        Id = "ChronosClockSize",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "새 외장",
        Description = "{$Keywords.Spell}의 범위가 커집니다.",
    },
    {
        Id = "ChronosClockDiagonalOneTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "정오에서 밤으로",
        Description = "{$Keywords.Spell}이 1시와 2시 방향으로 발사됩니다.",
    },
    {
        Id = "ChronosClockDiagonalTwoTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "오후에서 새벽으로",
        Description = "{$Keywords.Spell}이 4시와 5시 방향으로 발사됩니다.",
    },
    {
        Id = "ChronosClockHermesTalent",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "헤르메스의 다급함",
        Description = "{$Keywords.Spell}이 {$Keywords.FirstTimeSpell}이 될 수 있습니다: {$Keywords.Spell}이 시계 회전에 맞춰 연속 발사됩니다.",
    },
}

local chronosHelpEntries_en = {
    {
        Id = "Objective_ChronosPlayerKills",
        DisplayName = "{#TeamFormat}Foes Slain by {#Prev}{#TeamMelFormat}Chronos{#Prev}: {$PlayerKills}",
    },
    {
        Id = "Objective_ChronosPlayerMoney",
        DisplayName = "{#TeamFormat}Chronos's Share{#Prev}: {#UseMoneyFormat}{$PlayerMoney}{!Icons.Currency}",
    },
    {
        Id = "Quest_Chronos_HammerUpgrades",
        DisplayName = "Hammer Time",
        Description = "The father of the god of the dead shall apply various {#Emph}Daedalus {#Prev}enchantments in his journey.",
    },
    {
        Id = "Quest_Chronos_SeleneDuos",
        DisplayName = "Godsent Forgiveness",
        Description = "The father of the god of the dead shall earn a variety of {#Emph}Godsent {#Prev}powers from Olympus and beyond within the {#Emph}Path of Stars{#Prev}.",
    },
    {
        Id = "Quest_Chronos_ArachneCostume",
        DisplayName = "Weaver of Fashion",
        Description = "The father of the god of the dead shall don a variety of outfits created by the spider-maiden {#Emph}Arachne{#Prev}.",
    },
}

local chronosHelpEntries_ko = {
    {
        Id = "Objective_ChronosPlayerKills",
        DisplayName = "{#TeamFormat}처치한 적 ({#Prev}{#TeamMelFormat}크로노스{#Prev}): {$PlayerKills}",
    },
    {
        Id = "Objective_ChronosPlayerMoney",
        DisplayName = "{#TeamFormat}크로노스의 몫{#Prev}: {#UseMoneyFormat}{$PlayerMoney}{!Icons.Currency}",
    },
    {
        Id = "Quest_Chronos_HammerUpgrades",
        DisplayName = "망치의 시간",
        Description = "죽음의 신의 아버지는 여정에서 다양한 {#Emph}다이달로스{#Prev} 강화를 적용하리라.",
    },
    {
        Id = "Quest_Chronos_SeleneDuos",
        DisplayName = "신의 용서",
        Description = "죽음의 신의 아버지는 {#Emph}별의 길{#Prev} 안에서 올림포스와 그 너머의 다양한 {#Emph}신의 은총{#Prev} 권능을 얻으리라.",
    },
    {
        Id = "Quest_Chronos_ArachneCostume",
        DisplayName = "유행의 직조공",
        Description = "죽음의 신의 아버지는 거미 처녀 {#Emph}아라크네{#Prev}가 지은 다양한 의상을 걸치리라.",
    },
}

local file = rom.path.combine(rom.paths.Content, 'Game/Text/en/TraitText.en.sjson')
sjson.hook(file, function(data) return insertChronosTraits(data, chronosTraitEntries_en) end)

local file_ko = rom.path.combine(rom.paths.Content, 'Game/Text/ko/TraitText.ko.sjson')
sjson.hook(file_ko, function(data) return insertChronosTraits(data, chronosTraitEntries_ko) end)

local helpFile = rom.path.combine(rom.paths.Content, 'Game/Text/en/HelpText.en.sjson')
sjson.hook(helpFile, function(data) return insertChronosTraits(data, chronosHelpEntries_en) end)

local helpFile_ko = rom.path.combine(rom.paths.Content, 'Game/Text/ko/HelpText.ko.sjson')
sjson.hook(helpFile_ko, function(data) return insertChronosTraits(data, chronosHelpEntries_ko) end)
