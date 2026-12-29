-- Cornerstone 1.1.0: takes the core's rows out of the world database.
-- Only when no mod that needs the core is installed any more. Stop the server first, remove the module, build again, then run this.

START TRANSACTION;
DELETE FROM `spell_dbc` WHERE `ID` BETWEEN 110100 AND 110199;
DELETE FROM `item_dbc` WHERE `ID` BETWEEN 901000 AND 901999;
DELETE FROM `skilllineability_dbc` WHERE `ID` BETWEEN 21983 AND 21983 OR `ID` BETWEEN 22000 AND 22003;
DELETE FROM `skillraceclassinfo_dbc` WHERE `ID` BETWEEN 971 AND 1029;
DELETE FROM `charstartoutfit_dbc` WHERE `ID` BETWEEN 368 AND 375;
DELETE FROM `creaturemodeldata_dbc` WHERE `ID` BETWEEN 5000 AND 5099;
DELETE FROM `creaturedisplayinfo_dbc` WHERE `ID` BETWEEN 32755 AND 32756 OR `ID` BETWEEN 110200 AND 110399;
DELETE FROM `creaturedisplayinfoextra_dbc` WHERE `ID` BETWEEN 110200 AND 110399;
DELETE FROM `gameobjectdisplayinfo_dbc` WHERE `ID` BETWEEN 9660 AND 9799;
DELETE FROM `gameobject_template` WHERE `entry` BETWEEN 9690000 AND 9699999;
DELETE FROM `updates` WHERE `name` LIKE 'zz\_cornerstone\_%';
COMMIT;
DROP TABLE IF EXISTS `campaign_core`;
DROP TABLE IF EXISTS `campaign_core_option`;
