--inserting Keywords
local newKeywords = {
	"NemBleedDamageOverTime",
    "RetributionIncarnate"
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

local function insertNemesisTexts(data, entries)
    for _, entry in ipairs(entries) do
        table.insert(data.Texts, sjson.to_object(entry, TextOrder))
    end
    return data
end

local nemesisTraitEntries_en = {
    -- Nemesis Aspect
    {
        Id = "NemesisAspect",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Nemesis",
        Description = "{$Keywords.RetributionIncarnate}.",
    },
    {
        Id = "RetributionIncarnate",
        InheritFrom = "BaseTooltip",
        DisplayName = "Retribution Incarnate",
        Description = "Your {$Keywords.Cast} is a brief parry and your {$Keywords.Dash} is shorter yet has knockback.",
    },
    {
        Id = "NemesisAspect_Shop",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Nemesis, Retribution Incarnate:",
    },
    {
        Id = "NemesisAspect_Upgrade",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Nemesis {$TooltipData.AspectRarityText}",
    },
    {
        Id = "NemesisAspect_FlavorText",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Proud Daughter of Night and the final act of numerous Greek Tragedies.",
    },
    -- Cast Boons
    {
        Id = "NemesisZeusCastBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "Storm Parry",
        Description = "Your {$Keywords.CastSet} cause lightning bolts to strike the attacker and inflict {$Keywords.Echo}.",
    },
    {
        Id = "NemesisHeraCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Engagement Parry",
        Description = "Your {$Keywords.CastSet} immediately deal damage to the attacker and inflict {$Keywords.Link}.",
    },
    {
        Id = "NemesisPoseidonCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Tidal Parry",
        Description = "Your {$Keywords.CastSet} fires a splash that knocks foes away.",
    },
    {
        Id = "NemesisDemeterCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Arctic Parry",
        Description = "Your {$Keywords.CastSet} drops an icy shard on the attacker and inflict {$Keywords.Root}.",
    },
    {
        Id = "NemesisShardDamageHitDisplay1",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}Shard Damage:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1}",
    },
    {
        Id = "NemesisApolloCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Solar Parry",
        Description = "Your {$Keywords.CastSet} automatically deal damage to the attacker and inflicts {$Keywords.Blind}.",
    },
    {
        Id = "NemesisBlindChanceStatDisplay2",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}{$Keywords.Blind} Chance:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay2}",
    },
    {
        Id = "NemesisAphroditeCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Rapture Parry",
        Description = "Your {$Keywords.CastSet} deals repeated damage to the attacker and inflicts {$Keywords.Weak} and pull.",
    },
    {
        Id = "NemesisPullDamageStatDisplay1",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}Pull Damage:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1}",
    },
    {
        Id = "NemesisHephaestusCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Anvil Parry",
        Description = "Your {$Keywords.CastSet} deals damage to the attacker.",
    },
    {
        Id = "NemesisHestiaCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Smolder Parry",
        Description = "Your {$Keywords.CastSet} inflicts {$Keywords.Burn} to the attacker.",
    },
    {
        Id = "NemesisAresCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Sword Parry",
        Description = "Your {$Keywords.CastSet} create a falling blade over the attacker.",
    },
    {
        Id = "NemesisSpawnCastDamageBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Hearty Reception",
        Description = "Damage any foes as they join the {$Keywords.EncounterAlt}, wherever they appear.",
    },
    {
        Id = "NemesisOmegaCastVolleyBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Effortless Shot",
        Description = "A piercing arrow fires toward any foe damaged by your {$Keywords.Cast}.",
    },
    {
        Id = "NemesisHadesCastProjectileBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "Bellowing Soul",
        Description = "Your {$Keywords.CastSet} launches a projectile that seeks foes at the attacker.",
    },
    {
        Id = "NemesisCastProjectileBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Simmering Coal",
        Description = "Your {$Keywords.CastSet} fires a fireball that explodes on impact at the attacker.",
    },
    {
        Id = "NemesisCastAttachBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Proximate Climate",
        Description = "Your {$Keywords.CastSet} deal more damage to nearby foes.",
    },
    {
        Id = "NemesisApolloExCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Eminence Flare",
        Description = "Your {$Keywords.CastSet} fires a flare around you.",
    },
    -- Nemesis Dash boons
    {
        Id = "NemesisApolloSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Blinding Sprint",
        Description = "Your {$Keywords.Sprint} is faster and inflicts {$Keywords.Blind} on surrounding foes.",
    },
    {
        Id = "NemesisSprintShieldBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Turbo Boost",
        Description = "Your {$Keywords.Sprint} is {#BoldFormatGraft}{$TooltipData.ExtractData.TooltipSpeed}% {#Prev}faster and gives you a barrier that ignores instances of damage.",
    },
    -- Nemesis Dresses
    {
        Id = "NemesisVitalityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Emerald Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you restore {#UpgradeFormat}{$TooltipData.ExtractData.TooltipHeal}{#Prev}{!Icons.Health} whenever you exit a {$Keywords.RoomAlt}.",
    },
    {
        Id = "NemesisManaCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Azure Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you restore {#ManaFormat}{$TooltipData.ExtractData.TooltipManaRecovery}{#Prev}{!Icons.Mana} every {#BoldFormat}1 Sec.",
    },
    {
        Id = "NemesisAgilityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Lavender Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you {$Keywords.HoldAlt} {#UpgradeFormat}{$TooltipData.ExtractData.TooltipSpeed}% {#Prev}faster.",
    },
    {
        Id = "NemesisCastDamageCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Fuchsia Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes your {$Keywords.CastSet} deal {#UpgradeFormat}{$TooltipData.ExtractData.TooltipDamage:P} {#Prev} damage.",
    },
    {
        Id = "NemesisIncomeCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Gilded Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that grants {#MoneyFormatBold}+{$TooltipData.ExtractData.TooltipCash}{!Icons.Currency} {#Prev}whenever you exit a {$Keywords.RoomAlt}.",
    },
    {
        Id = "NemesisHighArmorCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Onyx Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that creates {#BoldFormatGraft}+{$TooltipData.ExtractData.ResourceCount}{#Prev}{!Icons.MetaFabricIcon} now.",
    },
    {
        Id = "NemesisSpellCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Moonlight Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you use {#ManaFormat}{$TooltipData.ExtractData.Multiplier:F}{#Prev}{!Icons.Mana} less than before to recharge your {$Keywords.Spell}.",
    },
    {
        Id = "NemesisEscalatingCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Crimson Ornaments",
        Description = "Don a {#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume} that makes you deal more damage and {#UpgradeFormat}{$TooltipData.ExtractData.IncreasePerRoom:P} {#Prev}after each {$Keywords.EncounterAlt}.",
    },
    -- Nemesis Hammers
    {
        Id = "NemesisLongerCastTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Heightened Reflexes",
        Description = "Your {$Keywords.Cast} Parry has double duration.",
    },
    {
        Id = "NemesisCritAfterSpecialTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Sharp Pursuit",
        Description = "Your {$Keywords.SpecialSet} grant your {$Keywords.AttackSet} {$Keywords.Crit} for 3 seconds.",
    },
    {
        Id = "NemesisDashPushTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Shoulder Charge",
        Description = "Your {$Keywords.Dash} deals damage and has increased knockback.",
    },
    {
        Id = "NemesisBlockRevengeTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Retribution Block",
        Description = "Blocking with your {$Keywords.Cast} can also can inflict all your {#ItalicLightFormat}'after you take damage' {#Prev}effects.",
    },
    {
        Id = "NemesisAttackBleedTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Serrated Blade",
        Description = "Your {$Keywords.AttackSet} inflicts {$Keywords.NemBleedDamageOverTime}.",
    },
    {
        Id = "NemBleedDamageOverTime",
        InheritFrom = "BaseTooltip",
        DisplayName = "Bleed",
        Description = "{#ItalicBoldFormat}{$Keywords.Status}: {#Prev}Afflicted foes take damage continuously. Lasts for {#BoldFormatGraft}{$TooltipData.ExtractData.NemBleedDamageOverTimeDuration} Sec.",
    },
    {
        Id = "NemBleedDamageOverTimeStatDisplay",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}{$Keywords.NemBleedDamageOverTime} Damage:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1} {#Prev}{#ItalicFormat}(every {$TooltipData.ExtractData.NemBleedDamageOverTimeFuse} Sec.)",
    },
    {
        Id = "NemDashAttackProjectileTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "Air Pressure",
        Description = "Your {$Keywords.DashStrike} becomes a flying projectile.",
    },
}

local nemesisTraitEntries_ko = {
    -- Nemesis Aspect
    {
        Id = "NemesisAspect",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "네메시스",
        Description = "{$Keywords.RetributionIncarnate}.",
    },
    {
        Id = "RetributionIncarnate",
        InheritFrom = "BaseTooltip",
        DisplayName = "응보의 화신",
        Description = "{$Keywords.Cast}이 짧은 쳐내기로 바뀌며, {$Keywords.Dash} 거리가 짧아지는 대신 적을 밀쳐냅니다.",
    },
    {
        Id = "NemesisAspect_Shop",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "응보의 화신, 네메시스:",
    },
    {
        Id = "NemesisAspect_Upgrade",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "네메시스 {$TooltipData.AspectRarityText}",
    },
    {
        Id = "NemesisAspect_FlavorText",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "오만한 밤의 딸이자 수많은 그리스 비극의 마지막 막.",
    },
    -- Cast Boons
    {
        Id = "NemesisZeusCastBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "폭풍 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 번개가 내리치고 {$Keywords.Echo}을 부여합니다.",
    },
    {
        Id = "NemesisHeraCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "약혼 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 즉시 피해를 주고 {$Keywords.Link}을 부여합니다.",
    },
    {
        Id = "NemesisPoseidonCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "파도 쳐내기",
        Description = "{$Keywords.CastSet} 시 적을 밀어내는 물보라를 발사합니다.",
    },
    {
        Id = "NemesisDemeterCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "극한 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자 위에 얼음 파편을 떨어뜨리고 {$Keywords.Root}을 부여합니다.",
    },
    {
        Id = "NemesisShardDamageHitDisplay1",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}파편 피해:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1}",
    },
    {
        Id = "NemesisApolloCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "태양 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 자동으로 피해를 주고 {$Keywords.Blind}를 부여합니다.",
    },
    {
        Id = "NemesisBlindChanceStatDisplay2",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}{$Keywords.Blind} 확률:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay2}",
    },
    {
        Id = "NemesisAphroditeCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "황홀 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 연속 피해를 주고 {$Keywords.Weak}를 부여하며 끌어당깁니다.",
    },
    {
        Id = "NemesisPullDamageStatDisplay1",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}끌어당기기 피해:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1}",
    },
    {
        Id = "NemesisHephaestusCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "모루 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 피해를 줍니다.",
    },
    {
        Id = "NemesisHestiaCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "그을음 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자에게 {$Keywords.Burn}을 부여합니다.",
    },
    {
        Id = "NemesisAresCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "칼날 쳐내기",
        Description = "{$Keywords.CastSet} 시 공격자 머리 위에 떨어지는 칼날을 생성합니다.",
    },
    {
        Id = "NemesisSpawnCastDamageBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "뜨거운 환영",
        Description = "어디서 나타나든 {$Keywords.EncounterAlt}에 합류하는 모든 적에게 피해를 줍니다.",
    },
    {
        Id = "NemesisOmegaCastVolleyBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "손쉬운 사격",
        Description = "{$Keywords.Cast}으로 피해를 입은 모든 적을 향해 관통 화살이 발사됩니다.",
    },
    {
        Id = "NemesisHadesCastProjectileBoon",
        InheritFrom = "BaseBoon",
        DisplayName = "포효하는 영혼",
        Description = "{$Keywords.CastSet} 시 공격자를 향해 적을 추적하는 투사체를 발사합니다.",
    },
    {
        Id = "NemesisCastProjectileBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "이글거리는 숯",
        Description = "{$Keywords.CastSet} 시 공격자에게 적중하면 폭발하는 화염구를 발사합니다.",
    },
    {
        Id = "NemesisCastAttachBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "근접 기후",
        Description = "{$Keywords.CastSet}이 가까운 적에게 더 큰 피해를 줍니다.",
    },
    {
        Id = "NemesisApolloExCastBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "찬란한 섬광",
        Description = "{$Keywords.CastSet} 시 주변에 섬광을 발사합니다.",
    },
    -- Nemesis Dash boons
    {
        Id = "NemesisApolloSprintBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "눈부신 질주",
        Description = "{$Keywords.Sprint}가 빨라지고 주변 적에게 {$Keywords.Blind}를 부여합니다.",
    },
    {
        Id = "NemesisSprintShieldBoon",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "초고속 가속",
        Description = "{$Keywords.Sprint}가 {#BoldFormatGraft}{$TooltipData.ExtractData.TooltipSpeed}%{#Prev} 빨라지며 피해를 무시하는 보호막을 얻습니다.",
    },
    -- Nemesis Dresses
    {
        Id = "NemesisVitalityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "에메랄드 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.RoomAlt}을 떠날 때마다 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipHeal}{#Prev}{!Icons.Health}을 회복합니다.",
    },
    {
        Id = "NemesisManaCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "하늘빛 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {#BoldFormat}1초마다 {#ManaFormat}{$TooltipData.ExtractData.TooltipManaRecovery}{#Prev}{!Icons.Mana}을 회복합니다.",
    },
    {
        Id = "NemesisAgilityCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "라벤더 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.HoldAlt} 속도가 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipSpeed}%{#Prev} 빨라집니다.",
    },
    {
        Id = "NemesisCastDamageCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "자홍빛 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.CastSet}의 피해가 {#UpgradeFormat}{$TooltipData.ExtractData.TooltipDamage:P}{#Prev} 증가합니다.",
    },
    {
        Id = "NemesisIncomeCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "황금빛 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.RoomAlt}을 떠날 때마다 {#MoneyFormatBold}+{$TooltipData.ExtractData.TooltipCash}{!Icons.Currency}{#Prev}을 얻습니다.",
    },
    {
        Id = "NemesisHighArmorCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "흑요석 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용하고 즉시 {#BoldFormatGraft}+{$TooltipData.ExtractData.ResourceCount}{#Prev}{!Icons.MetaFabricIcon}을 생성합니다.",
    },
    {
        Id = "NemesisSpellCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "달빛 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 {$Keywords.Spell} 충전에 필요한 마력이 이전보다 {#ManaFormat}{$TooltipData.ExtractData.Multiplier:F}{#Prev}{!Icons.Mana} 줄어듭니다.",
    },
    {
        Id = "NemesisEscalatingCostume",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "진홍빛 장식",
        Description = "{#UpgradeFormat}+{$TooltipData.ExtractData.TooltipAmount}{#Prev}{!Icons.ArmorTotal_NoTooltip} {$Keywords.Costume}을 착용해 더 큰 피해를 주며, {$Keywords.EncounterAlt}을 마칠 때마다 {#UpgradeFormat}{$TooltipData.ExtractData.IncreasePerRoom:P}{#Prev}씩 추가 증가합니다.",
    },
    -- Nemesis Hammers
    {
        Id = "NemesisLongerCastTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "예리한 반사신경",
        Description = "{$Keywords.Cast} 쳐내기의 지속 시간이 두 배가 됩니다.",
    },
    {
        Id = "NemesisCritAfterSpecialTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "날카로운 추격",
        Description = "{$Keywords.SpecialSet} 사용 시 3초 동안 {$Keywords.AttackSet}에 {$Keywords.Crit}을 부여합니다.",
    },
    {
        Id = "NemesisDashPushTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "어깨 돌진",
        Description = "{$Keywords.Dash}가 피해를 주고 밀쳐내기 거리가 증가합니다.",
    },
    {
        Id = "NemesisBlockRevengeTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "응보의 방어",
        Description = "{$Keywords.Cast}으로 막아낼 때 {#ItalicLightFormat}'피해를 입은 후'{#Prev} 발동하는 모든 효과도 함께 발동합니다.",
    },
    {
        Id = "NemesisAttackBleedTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "톱니 칼날",
        Description = "{$Keywords.AttackSet}이 {$Keywords.NemBleedDamageOverTime}을 부여합니다.",
    },
    {
        Id = "NemBleedDamageOverTime",
        InheritFrom = "BaseTooltip",
        DisplayName = "출혈",
        Description = "{#ItalicBoldFormat}{$Keywords.Status}: {#Prev}걸린 적이 지속 피해를 입습니다. {#BoldFormatGraft}{$TooltipData.ExtractData.NemBleedDamageOverTimeDuration}초 동안 지속됩니다.",
    },
    {
        Id = "NemBleedDamageOverTimeStatDisplay",
        InheritFrom = "BaseStatLine",
        DisplayName = "{!Icons.Bullet}{#PropertyFormat}{$Keywords.NemBleedDamageOverTime} 피해:",
        Description = "{#UpgradeFormat}{$TooltipData.StatDisplay1} {#Prev}{#ItalicFormat}({$TooltipData.ExtractData.NemBleedDamageOverTimeFuse}초마다)",
    },
    {
        Id = "NemDashAttackProjectileTrait",
        InheritFrom = "BaseBoonMultiline",
        DisplayName = "기압 베기",
        Description = "{$Keywords.DashStrike}이 날아가는 투사체로 바뀝니다.",
    },
}

local nemesisHelpEntries_en = {
    {
        Id = "Objective_NemesisPlayerKills",
        DisplayName = "{#TeamFormat}Foes Slain by {#Prev}{#TeamMelFormat}Nemesis{#Prev}: {$PlayerKills}",
    },
    {
        Id = "Objective_NemesisPlayerMoney",
        DisplayName = "{#TeamFormat}Nemesis's Share{#Prev}: {#UseMoneyFormat}{$PlayerMoney}{!Icons.Currency}",
    },
    {
        Id = "Objective_RivalMelinoeKills",
        DisplayName = "{#TeamFormat}Foes Slain by {#Prev}{#TeamNemFormat}Melinoë{#Prev}: {$NemesisKills}",
    },
    {
        Id = "Quest_Nemesis_HammerUpgrades",
        DisplayName = "Vengful Hammers",
        Description = "The prideful daughter of Night shall apply various {#Emph}Daedalus {#Prev}enchantments in her journey.",
    },
    {
        Id = "Quest_Nemesis_ArachneCostume",
        DisplayName = "Weaver of Armor",
        Description = "The prideful daughter of Night shall don a variety of outfits created by the spider-maiden {#Emph}Arachne{#Prev}.",
    },
    {
        Id = "Quest_Nemesis_RivalMelCompetition",
        DisplayName = "Champion Over Night",
        Description = "The prideful daughter of Night shall outcompete the daughter of the Lord of the Dead carrying each of the {#Emph}Nocturnal Arms {#Prev}.",
    },
    {
        Id = "RivalMelStaff",
        DisplayName = "Descura, the Witch's Staff",
    },
    {
        Id = "RivalMelDagger",
        DisplayName = "Lim and Oros, the Sister Blades",
    },
    {
        Id = "RivalMelTorch",
        DisplayName = "Ygnium, the Umbral Flames",
    },
    {
        Id = "RivalMelAxe",
        DisplayName = "Zorephet, the Moonstone Axe",
    },
    {
        Id = "RivalMelLob",
        DisplayName = "Revaal, the Argent Skull",
    },
    {
        Id = "RivalMelSuit",
        DisplayName = "Xinth, the Black Coat",
    },
}

local nemesisHelpEntries_ko = {
    {
        Id = "Objective_NemesisPlayerKills",
        DisplayName = "{#TeamFormat}처치한 적 ({#Prev}{#TeamMelFormat}네메시스{#Prev}): {$PlayerKills}",
    },
    {
        Id = "Objective_NemesisPlayerMoney",
        DisplayName = "{#TeamFormat}네메시스의 몫{#Prev}: {#UseMoneyFormat}{$PlayerMoney}{!Icons.Currency}",
    },
    {
        Id = "Objective_RivalMelinoeKills",
        DisplayName = "{#TeamFormat}처치한 적 ({#Prev}{#TeamNemFormat}멜리노에{#Prev}): {$NemesisKills}",
    },
    {
        Id = "Quest_Nemesis_HammerUpgrades",
        DisplayName = "복수의 망치",
        Description = "오만한 밤의 딸은 여정에서 다양한 {#Emph}다이달로스{#Prev} 강화를 적용하리라.",
    },
    {
        Id = "Quest_Nemesis_ArachneCostume",
        DisplayName = "갑옷의 직조공",
        Description = "오만한 밤의 딸은 거미 처녀 {#Emph}아라크네{#Prev}가 지은 다양한 의상을 걸치리라.",
    },
    {
        Id = "Quest_Nemesis_RivalMelCompetition",
        DisplayName = "밤 위의 승리자",
        Description = "오만한 밤의 딸은 각각의 {#Emph}밤의 무구{#Prev}를 든 죽음의 신의 딸을 경쟁에서 이겨내리라.",
    },
    {
        Id = "RivalMelStaff",
        DisplayName = "마녀의 지팡이, 데스쿠라",
    },
    {
        Id = "RivalMelDagger",
        DisplayName = "자매의 칼날, 림과 오로스",
    },
    {
        Id = "RivalMelTorch",
        DisplayName = "그림자 불꽃, 이그니움",
    },
    {
        Id = "RivalMelAxe",
        DisplayName = "월석 도끼, 조레페트",
    },
    {
        Id = "RivalMelLob",
        DisplayName = "아르젠트 해골, 레발",
    },
    {
        Id = "RivalMelSuit",
        DisplayName = "검은 외투, 신스",
    },
}

local file = rom.path.combine(rom.paths.Content, 'Game/Text/en/TraitText.en.sjson')
sjson.hook(file, function(data) return insertNemesisTexts(data, nemesisTraitEntries_en) end)

local file_ko = rom.path.combine(rom.paths.Content, 'Game/Text/ko/TraitText.ko.sjson')
sjson.hook(file_ko, function(data) return insertNemesisTexts(data, nemesisTraitEntries_ko) end)

local helpFile = rom.path.combine(rom.paths.Content, 'Game/Text/en/HelpText.en.sjson')
sjson.hook(helpFile, function(data) return insertNemesisTexts(data, nemesisHelpEntries_en) end)

local helpFile_ko = rom.path.combine(rom.paths.Content, 'Game/Text/ko/HelpText.ko.sjson')
sjson.hook(helpFile_ko, function(data) return insertNemesisTexts(data, nemesisHelpEntries_ko) end)
