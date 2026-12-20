-- French
UPDATE ModifierArguments
SET Value='25'
WHERE Name='PercentCost' AND ModifierId='STYLE_EMPIRE_I_MOD_CULTURE_ON_BUILDING_CREATED' AND Type='ScaleByGameSpeed';

UPDATE ModifierArguments
SET Value='50'
WHERE Name='PercentCost' AND ModifierId='STYLE_EMPIRE_MOD_CULTURE_ON_BUILDING_CREATED';

UPDATE ModifierArguments
SET Value='25'
WHERE Name='PercentDefeatedStrength' AND ModifierId='COCORICO_MOD_I_CULTURE_ON_UNIT_DEFEAT';

UPDATE ModifierArguments
SET Value='50'
WHERE Name='PercentDefeatedStrength' AND ModifierId='COCORICO_MOD_CULTURE_ON_UNIT_DEFEAT';

-- Joseon
-- Munchi: initial City Limit of 2 in Antiquity (base 1) and 3 in Exploration and Modern (base 2).
UPDATE ModifierArguments
SET Value='2'
WHERE Name='Amount' AND ModifierId='MOD_JOSEON_CITY_LIMIT_INCREASE';

UPDATE ModifierArguments
SET Value='3'
WHERE Name='Amount' AND ModifierId='MOD_JOSEON_CITY_LIMIT_LARGE_INCREASE';

-- Seowon: Culture equal to 15% of Production (base 10%); BBM adds the same Science.
UPDATE ModifierArguments
SET Value='15'
WHERE Name='Percent' AND ModifierId='MOD_SEOWON_YIELD_CONVERSION';

-- Gwageo I and II, Silhak: +3 per Specialist (base +1); Gwageo I costs -1 Happiness per Specialist (base -0.5).
UPDATE ModifierArguments
SET Value='3'
WHERE Name='Amount' AND ModifierId IN ('GWAGEO_I_MOD_CULTURE_SPECIALISTS', 'GWAGEO_MOD_CULTURE_SPECIALISTS', 'SILHAK_MOD_SCIENCE_SPECIALISTS');

DELETE FROM ModifierArguments
WHERE Name='Divisor' AND ModifierId='GWAGEO_I_MOD_HAPPINESS_SPECIALISTS';

-- Yangbeobmiui II: +1 Culture per Population (base +0.5); -5% Culture in other Cities (base -10%).
DELETE FROM ModifierArguments
WHERE Name='Divisor' AND ModifierId IN ('YANGBEOBMIUI_MOD_CAPITAL_CULTURE_POP', 'YANGBEOBMIUI_MOD_SEOWON_CITIES_CULTURE_POP');

UPDATE ModifierArguments
SET Value='-5'
WHERE Name='Percent' AND ModifierId='YANGBEOBMIUI_MOD_NO_SEOWON_CITIES_CULTURE_POP';

-- policy cards
UPDATE ModifierArguments
SET Value='10'
WHERE Name='Amount' AND ModifierId='AVANT_GARDE_MOD_CULTURE_PER_GREAT_WORK';

UPDATE ModifierArguments
SET Value='15'
WHERE Name='Amount' AND ModifierId='MOD_AMBASSADORS_DIPLOMACY';

UPDATE ModifierArguments
SET Value='10'
WHERE Name='Amount' AND ModifierId='PRESERVATION_SOCIETIES_MOD_SCIENCE_PER_EPIC_GREAT_WORK';

UPDATE ModifierArguments
SET Value='15'
WHERE Name='Amount' AND ModifierId='CULTURAL_IMPERIALISM_MOD_SUZERAINS_CULTURE';
UPDATE ModifierArguments
SET Value='15'
WHERE Name='Amount' AND ModifierId='CULTURAL_IMPERIALISM_MOD_SUZERAINS_GOLD';
