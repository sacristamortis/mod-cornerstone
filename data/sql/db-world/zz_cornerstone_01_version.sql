-- Cornerstone (mod-cornerstone) 1.1.0 - version, read by the mods when the server starts
-- Applied by the AzerothCore database updater. Safe to run again: the core empties its own numbers and writes them anew.

CREATE TABLE IF NOT EXISTS `campaign_core` (`version` VARCHAR(20) NOT NULL, `number` INT UNSIGNED NOT NULL PRIMARY KEY) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Cornerstone: the version of the shared core. 1.0.0 = 10000';
CREATE TABLE IF NOT EXISTS `campaign_core_option` (`name` VARCHAR(60) NOT NULL, `value` VARCHAR(60) NOT NULL, `owner` VARCHAR(60) NOT NULL, PRIMARY KEY (`name`,`value`,`owner`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Cornerstone: what a mod asks of the core. Every mod writes and removes only its own rows';
DELETE FROM `campaign_core`;
INSERT INTO `campaign_core` (`version`,`number`) VALUES ('1.1.0',10100);
