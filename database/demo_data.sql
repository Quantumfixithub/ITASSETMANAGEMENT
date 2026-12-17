-- ITOMS SAMPLE DATA — LOCAL DEVELOPMENT / DEMOS ONLY. NEVER import into production.
-- Import AFTER database/schema.sql and the base seed (installer, or: php tools/seed_demo.php does all of it).
-- All users share the password Demo-Password-2026. Everything here is fictional.
SET NAMES utf8mb4; SET FOREIGN_KEY_CHECKS=0;
/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 ALTER TABLE `asset_assignments` DISABLE KEYS */;
INSERT INTO `asset_assignments` (`id`, `asset_id`, `user_id`, `event`, `detail`, `actor_id`, `created_at`) VALUES (1,1,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(2,2,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(3,3,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(4,4,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(5,5,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(6,6,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(7,7,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(8,8,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(9,9,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(10,10,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(11,11,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(12,12,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(13,13,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(14,14,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(15,15,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(16,16,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(17,17,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(18,18,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(19,19,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16'),
(20,20,NULL,'created','Registered (sample data)',1,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `asset_assignments` ENABLE KEYS */;

/*!40000 ALTER TABLE `asset_disposals` DISABLE KEYS */;
/*!40000 ALTER TABLE `asset_disposals` ENABLE KEYS */;

/*!40000 ALTER TABLE `asset_locations` DISABLE KEYS */;
INSERT INTO `asset_locations` (`id`, `name`) VALUES (5,'Abuja Branch'),
(1,'Head Office, Floor 1'),
(2,'Head Office, Floor 2'),
(3,'Server Room'),
(4,'Storage Cage');
/*!40000 ALTER TABLE `asset_locations` ENABLE KEYS */;

/*!40000 ALTER TABLE `asset_maintenance` DISABLE KEYS */;
INSERT INTO `asset_maintenance` (`id`, `asset_id`, `kind`, `description`, `cost`, `performed_on`, `performed_by`, `recorded_by`, `created_at`) VALUES (1,13,'repair','Battery swollen; replacement ordered',85.00,'2026-12-14','Tunde Bello',3,'2026-12-17 03:56:16'),
(2,9,'maintenance','Replaced fuser unit and cleaned rollers',60.00,'2026-11-07','Ngozi Eze',4,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `asset_maintenance` ENABLE KEYS */;

/*!40000 ALTER TABLE `asset_transfers` DISABLE KEYS */;
/*!40000 ALTER TABLE `asset_transfers` ENABLE KEYS */;

/*!40000 ALTER TABLE `asset_vendors` DISABLE KEYS */;
INSERT INTO `asset_vendors` (`id`, `name`, `contact`) VALUES (1,'Dell Technologies',NULL),
(2,'HP Inc.',NULL),
(3,'Cisco Partner Ltd',NULL),
(4,'Computer Warehouse',NULL),
(5,'Epson Nigeria',NULL);
/*!40000 ALTER TABLE `asset_vendors` ENABLE KEYS */;

/*!40000 ALTER TABLE `assets` DISABLE KEYS */;
INSERT INTO `assets` (`id`, `asset_tag`, `name`, `category_id`, `serial_number`, `manufacturer`, `model`, `purchase_date`, `purchase_cost`, `warranty_expiry`, `vendor_id`, `location_id`, `department_id`, `assigned_user_id`, `asset_condition`, `status`, `notes`, `version`, `created_by`, `created_at`, `updated_at`) VALUES (1,'ITOMS-AST-000001','Dell Latitude 5440',2,'5EA2E2403D','Dell','Latitude 5440','2025-10-17',1450.00,'2027-10-17',1,4,1,NULL,'good','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(2,'ITOMS-AST-000002','Dell Latitude 5440 #2',2,'EE613647FB','Dell','Latitude 5440','2025-10-17',1450.00,'2027-10-17',1,4,1,NULL,'good','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(3,'ITOMS-AST-000003','HP EliteBook 840',2,'289DEFE1C1','HP','EliteBook 840 G9','2025-04-17',1620.00,'2027-01-11',2,1,1,5,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(4,'ITOMS-AST-000004','HP EliteBook 840 #2',2,'C6ED9402C8','HP','EliteBook 840 G9','2026-04-17',1620.00,'2028-04-17',2,2,1,6,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(5,'ITOMS-AST-000005','Epson EB-X49 Projector',13,'28B7F75B5A','Epson','EB-X49','2024-10-17',620.00,'2026-10-17',5,4,1,NULL,'fair','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(6,'ITOMS-AST-000006','Epson EB-982W Projector',13,'894ACC3D0E','Epson','EB-982W','2026-06-17',1150.00,'2028-06-17',5,4,1,NULL,'good','on_loan',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(7,'ITOMS-AST-000007','Dell UltraSharp 27\"',3,'F45F33300F','Dell','U2723QE','2026-02-17',560.00,'2028-02-17',1,1,1,7,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(8,'ITOMS-AST-000008','Dell UltraSharp 24\"',3,'DE52BB2114','Dell','U2422H','2024-06-17',340.00,'2027-01-26',1,4,1,NULL,'good','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(9,'ITOMS-AST-000009','HP LaserJet Pro M404',4,'8E9AB2B0FD','HP','M404dn','2025-02-17',410.00,'2027-02-17',2,2,1,NULL,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(10,'ITOMS-AST-000010','Cisco Catalyst 2960',7,'B847E14D3E','Cisco','WS-C2960X-48','2023-08-17',2100.00,'2026-08-17',3,3,1,NULL,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(11,'ITOMS-AST-000011','Cisco ISR 1100 Router',6,'0E1F2C2049','Cisco','ISR1100','2025-06-17',1800.00,'2027-06-17',3,3,1,NULL,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(12,'ITOMS-AST-000012','Dell PowerEdge R450',8,'CF4BFBBEBC','Dell','R450','2025-08-17',5200.00,'2028-08-17',1,3,1,NULL,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(13,'ITOMS-AST-000013','APC Smart-UPS 1500',9,'FE5FA86129','APC','SMT1500I','2024-02-17',780.00,'2027-03-17',4,3,1,NULL,'poor','under_maintenance',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(14,'ITOMS-AST-000014','WD 2TB External Drive',10,'38A4F4DF1A','Western Digital','My Passport','2025-12-17',90.00,'2027-12-17',4,4,1,NULL,'good','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(15,'ITOMS-AST-000015','WD 2TB External Drive #2',10,'7D00F3E284','Western Digital','My Passport','2025-12-17',90.00,'2027-12-17',4,4,1,NULL,'broken','damaged',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(16,'ITOMS-AST-000016','Samsung Galaxy Tab A9',14,'8E3AE361DA','Samsung','SM-X110','2026-07-17',230.00,'2027-07-17',4,4,1,NULL,'new','on_loan',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(17,'ITOMS-AST-000017','Logitech MX Keys',11,'CFF54F3785','Logitech','MX Keys','2026-03-17',110.00,'2028-03-17',4,4,1,NULL,'good','available',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(18,'ITOMS-AST-000018','Lenovo ThinkCentre M70',1,'487674F7D6','Lenovo','M70q','2024-08-17',780.00,'2026-11-17',4,5,1,NULL,'fair','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(19,'ITOMS-AST-000019','Fujitsu fi-7160 Scanner',5,'1E6754698F','Fujitsu','fi-7160','2024-12-17',960.00,'2027-01-16',4,1,1,NULL,'good','assigned',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(20,'ITOMS-AST-000020','Dell Latitude 3420 (retired)',2,'375896AB1F','Dell','Latitude 3420','2021-12-17',900.00,'2024-06-17',1,4,1,NULL,'poor','retired',NULL,1,1,'2026-12-17 03:56:16','2026-12-17 03:56:16');
/*!40000 ALTER TABLE `assets` ENABLE KEYS */;

/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` (`id`, `name`, `code`, `created_at`) VALUES (1,'IT',NULL,'2026-12-17 03:56:16'),
(2,'Finance',NULL,'2026-12-17 03:56:16'),
(3,'Human Resources',NULL,'2026-12-17 03:56:16'),
(4,'Operations',NULL,'2026-12-17 03:56:16'),
(5,'Marketing',NULL,'2026-12-17 03:56:16'),
(6,'Sales',NULL,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;

/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;

/*!40000 ALTER TABLE `incident_updates` DISABLE KEYS */;
INSERT INTO `incident_updates` (`id`, `incident_id`, `status`, `message`, `user_id`, `created_at`) VALUES (1,1,'investigating','Automatically opened from a failed check.',NULL,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `incident_updates` ENABLE KEYS */;

/*!40000 ALTER TABLE `incidents` DISABLE KEYS */;
INSERT INTO `incidents` (`id`, `service_id`, `title`, `severity`, `status`, `auto_opened`, `started_at`, `resolved_at`, `created_by`) VALUES (1,2,'Customer portal API is unreachable','major','investigating',1,'2026-12-17 03:56:16',NULL,NULL);
/*!40000 ALTER TABLE `incidents` ENABLE KEYS */;

/*!40000 ALTER TABLE `kb_article_tags` DISABLE KEYS */;
INSERT INTO `kb_article_tags` (`article_id`, `tag_id`) VALUES (1,1),
(1,2),
(1,3),
(2,4),
(2,5),
(3,6),
(4,7),
(4,8),
(5,9),
(5,10),
(6,8),
(6,11);
/*!40000 ALTER TABLE `kb_article_tags` ENABLE KEYS */;

/*!40000 ALTER TABLE `kb_articles` DISABLE KEYS */;
INSERT INTO `kb_articles` (`id`, `slug`, `title`, `category_id`, `problem`, `symptoms`, `causes`, `requirements`, `troubleshooting`, `solution`, `verification`, `resources`, `status`, `visibility`, `version`, `author_id`, `approved_by`, `helpful_count`, `unhelpful_count`, `published_at`, `created_at`, `updated_at`) VALUES (1,'fix-laptop-connected-to-wi-fi-but-has-no-internet','Fix: laptop connected to Wi-Fi but has no internet',3,'Connected to the staff Wi-Fi but websites will not load.','- Wi-Fi icon shows *No internet*\n- Other devices work','- Stale DHCP lease\n- Corrupt DNS cache','A Windows 10/11 laptop','1. Toggle Wi-Fi off and on.\n2. Forget the network and reconnect.','1. Open **Command Prompt** as administrator.\n2. Run `ipconfig /release` then `ipconfig /renew`.\n3. Run `ipconfig /flushdns`.\n4. Reconnect to the staff network.','Open any website. If it loads, you are done.','- [Microsoft: network troubleshooter](https://support.microsoft.com)','published','everyone',1,8,2,18,0,'2026-12-14 03:56:16','2026-12-17 03:56:16','2026-12-17 03:56:16'),
(2,'reset-a-forgotten-windows-password-self-service','Reset a forgotten Windows password (self-service)',4,'You are locked out after several wrong attempts.','Sign-in says the account is locked.','Five incorrect attempts in 15 minutes.','Access to your phone for verification.','Wait 15 minutes, then try again.','1. On the sign-in screen choose **Reset password**.\n2. Verify with the code sent to your phone.\n3. Choose a password of 10+ characters with letters and numbers.','Sign in with the new password.','','published','everyone',1,8,2,15,0,'2026-12-13 03:56:16','2026-12-17 03:56:16','2026-12-17 03:56:16'),
(3,'add-a-network-printer-on-windows','Add a network printer on Windows',2,'You need to print to a shared office printer.','Printer missing from the list.','Printer not added to your profile.','Be on the office network.','Confirm you are on staff Wi-Fi or LAN.','1. Settings → Bluetooth & devices → Printers & scanners.\n2. **Add device**, pick the printer, wait for the driver.\n3. Print a test page.','Test page prints.','','published','everyone',1,8,2,12,0,'2026-12-12 03:56:16','2026-12-17 03:56:16','2026-12-17 03:56:16'),
(4,'spotting-phishing-emails','Spotting phishing emails',5,'Emails asking for passwords or urgent payments.','Unexpected links, urgent tone, mismatched sender address.','Attackers impersonating colleagues or vendors.','None.','Hover over links; check the sender domain.','1. Do not click links.\n2. Forward the email to IT as an attachment.\n3. Delete it.','IT confirms receipt.','','published','everyone',1,8,2,9,0,'2026-12-11 03:56:16','2026-12-17 03:56:16','2026-12-17 03:56:16'),
(5,'server-room-cooling-alarm-first-response-it-only','Server room cooling alarm: first response (IT only)',1,'Temperature alarm in the server room.','Audible alarm, dashboard shows > 28°C.','AC fault, blocked airflow, door left open.','Access to the server room.','Check door, thermostat and AC display.','1. Confirm the door is closed.\n2. Power down non-critical servers if above 32°C.\n3. Call the facilities contact.\n4. Log an incident.','Temperature falls below 26°C.','','published','it_staff',1,8,2,6,0,'2026-12-10 03:56:16','2026-12-17 03:56:16','2026-12-17 03:56:16'),
(6,'draft-setting-up-mfa-on-your-phone','Draft: Setting up MFA on your phone',2,'Protect your account with a second factor.','','','Smartphone','','1. Install an authenticator app.\n2. Scan the QR code.','Code accepted at sign-in.','','draft','everyone',1,8,NULL,3,0,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16');
/*!40000 ALTER TABLE `kb_articles` ENABLE KEYS */;

/*!40000 ALTER TABLE `kb_feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `kb_feedback` ENABLE KEYS */;

/*!40000 ALTER TABLE `kb_tags` DISABLE KEYS */;
INSERT INTO `kb_tags` (`id`, `name`) VALUES (5,'account'),
(10,'cooling'),
(2,'dns'),
(11,'mfa'),
(4,'password'),
(7,'phishing'),
(6,'printer'),
(8,'security'),
(9,'server'),
(1,'wifi'),
(3,'windows');
/*!40000 ALTER TABLE `kb_tags` ENABLE KEYS */;

/*!40000 ALTER TABLE `kb_versions` DISABLE KEYS */;
INSERT INTO `kb_versions` (`id`, `article_id`, `version`, `snapshot`, `edited_by`, `created_at`) VALUES (1,1,1,'{\"title\":\"Fix: laptop connected to Wi-Fi but has no internet\"}',8,'2026-12-17 03:56:16'),
(2,2,1,'{\"title\":\"Reset a forgotten Windows password (self-service)\"}',8,'2026-12-17 03:56:16'),
(3,3,1,'{\"title\":\"Add a network printer on Windows\"}',8,'2026-12-17 03:56:16'),
(4,4,1,'{\"title\":\"Spotting phishing emails\"}',8,'2026-12-17 03:56:16'),
(5,5,1,'{\"title\":\"Server room cooling alarm: first response (IT only)\"}',8,'2026-12-17 03:56:16'),
(6,6,1,'{\"title\":\"Draft: Setting up MFA on your phone\"}',8,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `kb_versions` ENABLE KEYS */;

/*!40000 ALTER TABLE `loan_approvals` DISABLE KEYS */;
INSERT INTO `loan_approvals` (`id`, `loan_id`, `approver_id`, `decision`, `note`, `created_at`) VALUES (1,1,2,'approved',NULL,'2026-12-17 03:56:16'),
(2,2,2,'approved',NULL,'2026-12-17 03:56:16'),
(3,4,2,'approved',NULL,'2026-12-17 03:56:16'),
(4,5,2,'approved',NULL,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `loan_approvals` ENABLE KEYS */;

/*!40000 ALTER TABLE `loan_history` DISABLE KEYS */;
INSERT INTO `loan_history` (`id`, `loan_id`, `user_id`, `action`, `detail`, `created_at`) VALUES (1,1,6,'requested','Client presentation off-site','2026-12-17 03:56:16'),
(2,2,7,'requested','Remote training session','2026-12-17 03:56:16'),
(3,3,5,'requested','Quarter-end work from branch','2026-12-17 03:56:16'),
(4,4,6,'requested','Photo shoot','2026-12-17 03:56:16'),
(5,5,7,'requested','Conference','2026-12-17 03:56:16');
/*!40000 ALTER TABLE `loan_history` ENABLE KEYS */;

/*!40000 ALTER TABLE `loan_items` DISABLE KEYS */;
INSERT INTO `loan_items` (`id`, `loan_id`, `asset_id`, `condition_out`, `condition_in`, `report`, `report_note`) VALUES (1,1,6,'good',NULL,'none',NULL),
(2,2,16,'good',NULL,'none',NULL),
(3,3,1,NULL,NULL,'none',NULL),
(4,4,5,NULL,NULL,'none',NULL),
(5,5,2,'good','good','none',NULL);
/*!40000 ALTER TABLE `loan_items` ENABLE KEYS */;

/*!40000 ALTER TABLE `loan_requests` DISABLE KEYS */;
INSERT INTO `loan_requests` (`id`, `reference`, `client_uuid`, `requester_id`, `reason`, `needed_from`, `expected_return`, `status`, `decision_note`, `checked_out_at`, `returned_at`, `created_at`) VALUES (1,'LN-2026-000001',NULL,6,'Client presentation off-site','2026-12-14','2026-12-19','checked_out',NULL,'2026-12-14 03:56:16',NULL,'2026-12-12 03:56:16'),
(2,'LN-2026-000002',NULL,7,'Remote training session','2026-12-07','2026-12-13','overdue',NULL,'2026-12-07 03:56:16',NULL,'2026-12-05 03:56:16'),
(3,'LN-2026-000003',NULL,5,'Quarter-end work from branch','2026-12-20','2026-12-26','pending',NULL,NULL,NULL,'2026-12-18 03:56:16'),
(4,'LN-2026-000004',NULL,6,'Photo shoot','2026-12-18','2026-12-20','approved',NULL,NULL,NULL,'2026-12-16 03:56:16'),
(5,'LN-2026-000005',NULL,7,'Conference','2026-11-17','2026-11-22','returned',NULL,'2026-11-17 03:56:16','2026-11-22 03:56:16','2026-11-15 03:56:16');
/*!40000 ALTER TABLE `loan_requests` ENABLE KEYS */;

/*!40000 ALTER TABLE `monitored_services` DISABLE KEYS */;
INSERT INTO `monitored_services` (`id`, `name`, `kind`, `url`, `expected_status`, `timeout_seconds`, `degraded_ms`, `enabled`, `current_state`, `last_checked_at`, `last_check_source`, `ssl_expires_at`, `ingest_token_hash`, `created_by`, `created_at`) VALUES (1,'Company website','website','https://example.com',200,8,2000,1,'degraded','2026-12-17 03:56:16','external',NULL,NULL,2,'2026-12-17 03:56:16'),
(2,'Customer portal API','api','https://example.org/health',200,8,2000,1,'down','2026-12-17 03:56:16','external',NULL,NULL,2,'2026-12-17 03:56:16'),
(3,'Email gateway','cloud','https://example.net',200,8,2000,1,'operational','2026-12-17 03:56:16','external',NULL,NULL,2,'2026-12-17 03:56:16'),
(4,'Payments sandbox','api','https://example.com/status',200,8,2000,1,'operational','2026-12-17 03:56:16','external',NULL,NULL,2,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `monitored_services` ENABLE KEYS */;

/*!40000 ALTER TABLE `monitoring_alerts` DISABLE KEYS */;
/*!40000 ALTER TABLE `monitoring_alerts` ENABLE KEYS */;

/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;

/*!40000 ALTER TABLE `sync_devices` DISABLE KEYS */;
/*!40000 ALTER TABLE `sync_devices` ENABLE KEYS */;

/*!40000 ALTER TABLE `sync_operations` DISABLE KEYS */;
/*!40000 ALTER TABLE `sync_operations` ENABLE KEYS */;

/*!40000 ALTER TABLE `system_backups` DISABLE KEYS */;
/*!40000 ALTER TABLE `system_backups` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket_attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `ticket_attachments` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket_comments` DISABLE KEYS */;
INSERT INTO `ticket_comments` (`id`, `ticket_id`, `user_id`, `body`, `is_internal`, `created_at`) VALUES (1,1,3,'Looking into this now.',0,'2026-12-16 03:26:16'),
(2,2,4,'Looking into this now.',0,'2026-12-15 02:26:16'),
(3,4,3,'Looking into this now.',0,'2026-12-17 00:26:16'),
(4,5,4,'Looking into this now.',0,'2026-12-10 23:26:16'),
(5,6,3,'Looking into this now.',0,'2026-12-04 22:26:16'),
(6,7,3,'Looking into this now.',0,'2026-12-11 21:26:16'),
(7,8,4,'Looking into this now.',0,'2026-12-12 20:26:16'),
(8,10,3,'Looking into this now.',0,'2026-12-15 18:26:16'),
(9,11,3,'Looking into this now.',0,'2026-11-26 17:26:16'),
(10,12,4,'Looking into this now.',0,'2026-12-01 16:26:16'),
(11,13,3,'Looking into this now.',0,'2026-12-07 15:26:16'),
(12,14,4,'Looking into this now.',0,'2026-11-18 14:26:16');
/*!40000 ALTER TABLE `ticket_comments` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket_feedback` DISABLE KEYS */;
INSERT INTO `ticket_feedback` (`ticket_id`, `user_id`, `rating`, `comment`, `created_at`) VALUES (11,5,5,NULL,'2026-12-17 03:56:16');
/*!40000 ALTER TABLE `ticket_feedback` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket_history` DISABLE KEYS */;
INSERT INTO `ticket_history` (`id`, `ticket_id`, `user_id`, `action`, `old_value`, `new_value`, `created_at`) VALUES (1,1,5,'created',NULL,'TKT-2026-000001','2026-12-16 02:56:16'),
(2,2,6,'created',NULL,'TKT-2026-000002','2026-12-15 01:56:16'),
(3,3,5,'created',NULL,'TKT-2026-000003','2026-12-17 00:56:16'),
(4,4,2,'created',NULL,'TKT-2026-000004','2026-12-16 23:56:16'),
(5,5,7,'created',NULL,'TKT-2026-000005','2026-12-10 22:56:16'),
(6,6,6,'created',NULL,'TKT-2026-000006','2026-12-04 21:56:16'),
(7,7,5,'created',NULL,'TKT-2026-000007','2026-12-11 20:56:16'),
(8,8,6,'created',NULL,'TKT-2026-000008','2026-12-12 19:56:16'),
(9,9,7,'created',NULL,'TKT-2026-000009','2026-12-15 18:56:16'),
(10,10,2,'created',NULL,'TKT-2026-000010','2026-12-15 17:56:16'),
(11,11,5,'created',NULL,'TKT-2026-000011','2026-11-26 16:56:16'),
(12,12,7,'created',NULL,'TKT-2026-000012','2026-12-01 15:56:16'),
(13,13,6,'created',NULL,'TKT-2026-000013','2026-12-07 14:56:16'),
(14,14,5,'created',NULL,'TKT-2026-000014','2026-11-18 13:56:16');
/*!40000 ALTER TABLE `ticket_history` ENABLE KEYS */;

/*!40000 ALTER TABLE `ticket_sla` DISABLE KEYS */;
INSERT INTO `ticket_sla` (`ticket_id`, `response_due_at`, `resolution_due_at`, `response_breached`, `resolution_breached`) VALUES (1,'2026-12-16 03:56:16','2026-12-17 02:56:16',0,0),
(2,'2026-12-15 05:56:16','2026-12-17 01:56:16',0,0),
(3,'2026-12-17 01:56:16','2026-12-18 00:56:16',0,0),
(4,'2026-12-17 00:11:16','2026-12-17 03:56:16',0,0),
(5,'2026-12-11 06:56:16','2026-12-13 22:56:16',0,0),
(6,'2026-12-04 22:56:16','2026-12-05 21:56:16',0,0),
(7,'2026-12-12 00:56:16','2026-12-13 20:56:16',0,0),
(8,'2026-12-12 23:56:16','2026-12-14 19:56:16',0,0),
(9,'2026-12-15 22:56:16','2026-12-17 18:56:16',0,0),
(10,'2026-12-15 18:11:16','2026-12-15 21:56:16',0,0),
(11,'2026-11-27 00:56:16','2026-11-29 16:56:16',0,0),
(12,'2026-12-01 23:56:16','2026-12-04 15:56:16',0,0),
(13,'2026-12-07 15:56:16','2026-12-08 14:56:16',0,0),
(14,'2026-11-18 17:56:16','2026-11-20 13:56:16',0,0);
/*!40000 ALTER TABLE `ticket_sla` ENABLE KEYS */;

/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` (`id`, `reference`, `client_uuid`, `subject`, `description`, `category_id`, `priority`, `status`, `requester_id`, `assignee_id`, `asset_id`, `service_id`, `kb_article_id`, `resolution_notes`, `escalated`, `version`, `first_response_at`, `resolved_at`, `closed_at`, `created_at`, `updated_at`) VALUES (1,'TKT-2026-000001',NULL,'Laptop will not connect to office Wi-Fi','Since this morning my laptop shows \"No internet\" on the staff network, hotspot works.',3,'high','in_progress',5,3,NULL,NULL,1,NULL,0,1,'2026-12-16 02:56:16',NULL,NULL,'2026-12-16 02:56:16','2026-12-17 03:56:16'),
(2,'TKT-2026-000002',NULL,'Printer on floor 2 jams every page','Paper jams on tray 2, error 13.20.',8,'medium','assigned',6,4,NULL,NULL,NULL,NULL,0,1,'2026-12-15 01:56:16',NULL,NULL,'2026-12-15 01:56:16','2026-12-17 03:56:16'),
(3,'TKT-2026-000003',NULL,'Cannot access shared Finance drive','Access denied after password change.',6,'high','open',5,NULL,NULL,NULL,NULL,NULL,0,1,NULL,NULL,NULL,'2026-12-17 00:56:16','2026-12-17 03:56:16'),
(4,'TKT-2026-000004',NULL,'Website contact form returns 500','Customers report errors on the contact page.',10,'critical','in_progress',2,3,NULL,NULL,NULL,NULL,0,1,'2026-12-16 23:56:16',NULL,NULL,'2026-12-16 23:56:16','2026-12-17 03:56:16'),
(5,'TKT-2026-000005',NULL,'Install Adobe Acrobat Pro','Need to edit contracts.',2,'low','resolved',7,4,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-12-10 22:56:16','2026-12-11 05:56:16',NULL,'2026-12-10 22:56:16','2026-12-17 03:56:16'),
(6,'TKT-2026-000006',NULL,'Suspicious phishing email received','Forwarded the email to IT. Link asks for Office 365 login.',7,'high','closed',6,3,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-12-04 21:56:16','2026-12-05 05:56:16','2026-12-05 05:56:16','2026-12-04 21:56:16','2026-12-17 03:56:16'),
(7,'TKT-2026-000007',NULL,'Monitor flickers on HP EliteBook dock','Flickers when docked.',1,'medium','pending',5,3,3,NULL,NULL,NULL,0,1,'2026-12-11 20:56:16',NULL,NULL,'2026-12-11 20:56:16','2026-12-17 03:56:16'),
(8,'TKT-2026-000008',NULL,'Outlook keeps asking for password','Prompt every few minutes.',5,'medium','resolved',6,4,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-12-12 19:56:16','2026-12-13 05:56:16',NULL,'2026-12-12 19:56:16','2026-12-17 03:56:16'),
(9,'TKT-2026-000009',NULL,'VPN disconnects every 10 minutes','Working remotely from Abuja.',3,'medium','open',7,NULL,NULL,NULL,NULL,NULL,0,1,NULL,NULL,NULL,'2026-12-15 18:56:16','2026-12-17 03:56:16'),
(10,'TKT-2026-000010',NULL,'Server room temperature alarm','Alarm sounded twice overnight.',9,'critical','assigned',2,3,NULL,NULL,NULL,NULL,0,1,'2026-12-15 17:56:16',NULL,NULL,'2026-12-15 17:56:16','2026-12-17 03:56:16'),
(11,'TKT-2026-000011',NULL,'Request new mouse','Left button sticks.',1,'low','closed',5,3,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-11-26 16:56:16','2026-11-27 05:56:16','2026-11-27 05:56:16','2026-11-26 16:56:16','2026-12-17 03:56:16'),
(12,'TKT-2026-000012',NULL,'Zoom camera not detected','Camera not found in Teams.',2,'low','closed',7,4,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-12-01 15:56:16','2026-12-02 05:56:16','2026-12-02 05:56:16','2026-12-01 15:56:16','2026-12-17 03:56:16'),
(13,'TKT-2026-000013',NULL,'Internet very slow after 2pm','Downloads crawl in the afternoon.',4,'high','resolved',6,3,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-12-07 14:56:16','2026-12-08 05:56:16',NULL,'2026-12-07 14:56:16','2026-12-17 03:56:16'),
(14,'TKT-2026-000014',NULL,'Reset my password','Locked out after holiday.',6,'medium','closed',5,4,NULL,NULL,NULL,'Resolved by IT; confirmed working.',0,1,'2026-11-18 13:56:16','2026-11-19 05:56:16','2026-11-19 05:56:16','2026-11-18 13:56:16','2026-12-17 03:56:16');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;

/*!40000 ALTER TABLE `uptime_checks` DISABLE KEYS */;
INSERT INTO `uptime_checks` (`id`, `service_id`, `checked_at`, `state`, `http_status`, `response_ms`, `error`, `source`) VALUES (1,1,'2026-12-03 03:56:16','operational',200,287,NULL,'external'),
(2,1,'2026-12-03 07:56:16','operational',200,397,NULL,'external'),
(3,1,'2026-12-03 11:56:16','operational',200,588,NULL,'external'),
(4,1,'2026-12-03 15:56:16','operational',200,192,NULL,'external'),
(5,1,'2026-12-03 19:56:16','operational',200,319,NULL,'external'),
(6,1,'2026-12-03 23:56:16','operational',200,582,NULL,'external'),
(7,1,'2026-12-04 03:56:16','operational',200,160,NULL,'external'),
(8,1,'2026-12-04 07:56:16','operational',200,672,NULL,'external'),
(9,1,'2026-12-04 11:56:16','operational',200,691,NULL,'external'),
(10,1,'2026-12-04 15:56:16','operational',200,503,NULL,'external'),
(11,1,'2026-12-04 19:56:16','operational',200,654,NULL,'external'),
(12,1,'2026-12-04 23:56:16','degraded',200,1264,NULL,'external'),
(13,1,'2026-12-05 03:56:16','operational',200,608,NULL,'external'),
(14,1,'2026-12-05 07:56:16','operational',200,435,NULL,'external'),
(15,1,'2026-12-05 11:56:16','operational',200,426,NULL,'external'),
(16,1,'2026-12-05 15:56:16','operational',200,172,NULL,'external'),
(17,1,'2026-12-05 19:56:16','operational',200,329,NULL,'external'),
(18,1,'2026-12-05 23:56:16','operational',200,577,NULL,'external'),
(19,1,'2026-12-06 03:56:16','operational',200,139,NULL,'external'),
(20,1,'2026-12-06 07:56:16','operational',200,675,NULL,'external'),
(21,1,'2026-12-06 11:56:16','operational',200,164,NULL,'external'),
(22,1,'2026-12-06 15:56:16','operational',200,197,NULL,'external'),
(23,1,'2026-12-06 19:56:16','operational',200,372,NULL,'external'),
(24,1,'2026-12-06 23:56:16','operational',200,512,NULL,'external'),
(25,1,'2026-12-07 03:56:16','operational',200,461,NULL,'external'),
(26,1,'2026-12-07 07:56:16','operational',200,308,NULL,'external'),
(27,1,'2026-12-07 11:56:16','operational',200,218,NULL,'external'),
(28,1,'2026-12-07 15:56:16','operational',200,549,NULL,'external'),
(29,1,'2026-12-07 19:56:16','operational',200,390,NULL,'external'),
(30,1,'2026-12-07 23:56:16','operational',200,682,NULL,'external'),
(31,1,'2026-12-08 03:56:16','operational',200,682,NULL,'external'),
(32,1,'2026-12-08 07:56:16','operational',200,580,NULL,'external'),
(33,1,'2026-12-08 11:56:16','operational',200,351,NULL,'external'),
(34,1,'2026-12-08 15:56:16','operational',200,194,NULL,'external'),
(35,1,'2026-12-08 19:56:16','operational',200,436,NULL,'external'),
(36,1,'2026-12-08 23:56:16','operational',200,492,NULL,'external'),
(37,1,'2026-12-09 03:56:16','operational',200,416,NULL,'external'),
(38,1,'2026-12-09 07:56:16','operational',200,287,NULL,'external'),
(39,1,'2026-12-09 11:56:16','operational',200,357,NULL,'external'),
(40,1,'2026-12-09 15:56:16','operational',200,154,NULL,'external'),
(41,1,'2026-12-09 19:56:16','operational',200,258,NULL,'external'),
(42,1,'2026-12-09 23:56:16','operational',200,525,NULL,'external'),
(43,1,'2026-12-10 03:56:16','operational',200,344,NULL,'external'),
(44,1,'2026-12-10 07:56:16','operational',200,594,NULL,'external'),
(45,1,'2026-12-10 11:56:16','operational',200,695,NULL,'external'),
(46,1,'2026-12-10 15:56:16','operational',200,602,NULL,'external'),
(47,1,'2026-12-10 19:56:16','degraded',200,1783,NULL,'external'),
(48,1,'2026-12-10 23:56:16','operational',200,453,NULL,'external'),
(49,1,'2026-12-11 03:56:16','operational',200,176,NULL,'external'),
(50,1,'2026-12-11 07:56:16','operational',200,681,NULL,'external'),
(51,1,'2026-12-11 11:56:16','operational',200,661,NULL,'external'),
(52,1,'2026-12-11 15:56:16','operational',200,438,NULL,'external'),
(53,1,'2026-12-11 19:56:16','operational',200,457,NULL,'external'),
(54,1,'2026-12-11 23:56:16','operational',200,331,NULL,'external'),
(55,1,'2026-12-12 03:56:16','operational',200,309,NULL,'external'),
(56,1,'2026-12-12 07:56:16','operational',200,457,NULL,'external'),
(57,1,'2026-12-12 11:56:16','operational',200,306,NULL,'external'),
(58,1,'2026-12-12 15:56:16','operational',200,181,NULL,'external'),
(59,1,'2026-12-12 19:56:16','operational',200,268,NULL,'external'),
(60,1,'2026-12-12 23:56:16','operational',200,357,NULL,'external'),
(61,1,'2026-12-13 03:56:16','operational',200,600,NULL,'external'),
(62,1,'2026-12-13 07:56:16','operational',200,463,NULL,'external'),
(63,1,'2026-12-13 11:56:16','operational',200,209,NULL,'external'),
(64,1,'2026-12-13 15:56:16','operational',200,260,NULL,'external'),
(65,1,'2026-12-13 19:56:16','operational',200,563,NULL,'external'),
(66,1,'2026-12-13 23:56:16','operational',200,593,NULL,'external'),
(67,1,'2026-12-14 03:56:16','operational',200,533,NULL,'external'),
(68,1,'2026-12-14 07:56:16','operational',200,319,NULL,'external'),
(69,1,'2026-12-14 11:56:16','operational',200,584,NULL,'external'),
(70,1,'2026-12-14 15:56:16','operational',200,433,NULL,'external'),
(71,1,'2026-12-14 19:56:16','operational',200,534,NULL,'external'),
(72,1,'2026-12-14 23:56:16','operational',200,534,NULL,'external'),
(73,1,'2026-12-15 03:56:16','operational',200,560,NULL,'external'),
(74,1,'2026-12-15 07:56:16','operational',200,500,NULL,'external'),
(75,1,'2026-12-15 11:56:16','operational',200,507,NULL,'external'),
(76,1,'2026-12-15 15:56:16','operational',200,670,NULL,'external'),
(77,1,'2026-12-15 19:56:16','operational',200,372,NULL,'external'),
(78,1,'2026-12-15 23:56:16','operational',200,402,NULL,'external'),
(79,1,'2026-12-16 03:56:16','operational',200,166,NULL,'external'),
(80,1,'2026-12-16 07:56:16','operational',200,620,NULL,'external'),
(81,1,'2026-12-16 11:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(82,1,'2026-12-16 15:56:16','operational',200,642,NULL,'external'),
(83,1,'2026-12-16 19:56:16','operational',200,305,NULL,'external'),
(84,1,'2026-12-16 23:56:16','operational',200,344,NULL,'external'),
(85,1,'2026-12-17 03:56:16','degraded',200,1031,NULL,'external'),
(86,2,'2026-12-03 03:56:16','operational',200,264,NULL,'external'),
(87,2,'2026-12-03 07:56:16','operational',200,258,NULL,'external'),
(88,2,'2026-12-03 11:56:16','operational',200,267,NULL,'external'),
(89,2,'2026-12-03 15:56:16','operational',200,451,NULL,'external'),
(90,2,'2026-12-03 19:56:16','operational',200,623,NULL,'external'),
(91,2,'2026-12-03 23:56:16','operational',200,254,NULL,'external'),
(92,2,'2026-12-04 03:56:16','operational',200,489,NULL,'external'),
(93,2,'2026-12-04 07:56:16','operational',200,493,NULL,'external'),
(94,2,'2026-12-04 11:56:16','operational',200,565,NULL,'external'),
(95,2,'2026-12-04 15:56:16','operational',200,290,NULL,'external'),
(96,2,'2026-12-04 19:56:16','operational',200,207,NULL,'external'),
(97,2,'2026-12-04 23:56:16','operational',200,596,NULL,'external'),
(98,2,'2026-12-05 03:56:16','operational',200,495,NULL,'external'),
(99,2,'2026-12-05 07:56:16','operational',200,403,NULL,'external'),
(100,2,'2026-12-05 11:56:16','operational',200,359,NULL,'external'),
(101,2,'2026-12-05 15:56:16','operational',200,317,NULL,'external'),
(102,2,'2026-12-05 19:56:16','operational',200,655,NULL,'external'),
(103,2,'2026-12-05 23:56:16','operational',200,495,NULL,'external'),
(104,2,'2026-12-06 03:56:16','operational',200,260,NULL,'external'),
(105,2,'2026-12-06 07:56:16','operational',200,579,NULL,'external'),
(106,2,'2026-12-06 11:56:16','operational',200,560,NULL,'external'),
(107,2,'2026-12-06 15:56:16','operational',200,594,NULL,'external'),
(108,2,'2026-12-06 19:56:16','operational',200,452,NULL,'external'),
(109,2,'2026-12-06 23:56:16','operational',200,435,NULL,'external'),
(110,2,'2026-12-07 03:56:16','operational',200,469,NULL,'external'),
(111,2,'2026-12-07 07:56:16','operational',200,187,NULL,'external'),
(112,2,'2026-12-07 11:56:16','operational',200,700,NULL,'external'),
(113,2,'2026-12-07 15:56:16','operational',200,648,NULL,'external'),
(114,2,'2026-12-07 19:56:16','operational',200,376,NULL,'external'),
(115,2,'2026-12-07 23:56:16','operational',200,299,NULL,'external'),
(116,2,'2026-12-08 03:56:16','operational',200,545,NULL,'external'),
(117,2,'2026-12-08 07:56:16','operational',200,394,NULL,'external'),
(118,2,'2026-12-08 11:56:16','operational',200,589,NULL,'external'),
(119,2,'2026-12-08 15:56:16','operational',200,340,NULL,'external'),
(120,2,'2026-12-08 19:56:16','operational',200,409,NULL,'external'),
(121,2,'2026-12-08 23:56:16','operational',200,257,NULL,'external'),
(122,2,'2026-12-09 03:56:16','degraded',200,2221,NULL,'external'),
(123,2,'2026-12-09 07:56:16','operational',200,391,NULL,'external'),
(124,2,'2026-12-09 11:56:16','operational',200,227,NULL,'external'),
(125,2,'2026-12-09 15:56:16','operational',200,262,NULL,'external'),
(126,2,'2026-12-09 19:56:16','operational',200,187,NULL,'external'),
(127,2,'2026-12-09 23:56:16','operational',200,425,NULL,'external'),
(128,2,'2026-12-10 03:56:16','operational',200,687,NULL,'external'),
(129,2,'2026-12-10 07:56:16','operational',200,150,NULL,'external'),
(130,2,'2026-12-10 11:56:16','operational',200,287,NULL,'external'),
(131,2,'2026-12-10 15:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(132,2,'2026-12-10 19:56:16','operational',200,291,NULL,'external'),
(133,2,'2026-12-10 23:56:16','operational',200,407,NULL,'external'),
(134,2,'2026-12-11 03:56:16','operational',200,646,NULL,'external'),
(135,2,'2026-12-11 07:56:16','operational',200,337,NULL,'external'),
(136,2,'2026-12-11 11:56:16','operational',200,181,NULL,'external'),
(137,2,'2026-12-11 15:56:16','operational',200,375,NULL,'external'),
(138,2,'2026-12-11 19:56:16','operational',200,348,NULL,'external'),
(139,2,'2026-12-11 23:56:16','operational',200,409,NULL,'external'),
(140,2,'2026-12-12 03:56:16','operational',200,326,NULL,'external'),
(141,2,'2026-12-12 07:56:16','operational',200,528,NULL,'external'),
(142,2,'2026-12-12 11:56:16','operational',200,438,NULL,'external'),
(143,2,'2026-12-12 15:56:16','operational',200,466,NULL,'external'),
(144,2,'2026-12-12 19:56:16','operational',200,642,NULL,'external'),
(145,2,'2026-12-12 23:56:16','operational',200,530,NULL,'external'),
(146,2,'2026-12-13 03:56:16','operational',200,137,NULL,'external'),
(147,2,'2026-12-13 07:56:16','operational',200,162,NULL,'external'),
(148,2,'2026-12-13 11:56:16','operational',200,420,NULL,'external'),
(149,2,'2026-12-13 15:56:16','operational',200,162,NULL,'external'),
(150,2,'2026-12-13 19:56:16','operational',200,139,NULL,'external'),
(151,2,'2026-12-13 23:56:16','operational',200,503,NULL,'external'),
(152,2,'2026-12-14 03:56:16','operational',200,213,NULL,'external'),
(153,2,'2026-12-14 07:56:16','operational',200,391,NULL,'external'),
(154,2,'2026-12-14 11:56:16','operational',200,641,NULL,'external'),
(155,2,'2026-12-14 15:56:16','operational',200,592,NULL,'external'),
(156,2,'2026-12-14 19:56:16','operational',200,422,NULL,'external'),
(157,2,'2026-12-14 23:56:16','operational',200,209,NULL,'external'),
(158,2,'2026-12-15 03:56:16','operational',200,268,NULL,'external'),
(159,2,'2026-12-15 07:56:16','operational',200,121,NULL,'external'),
(160,2,'2026-12-15 11:56:16','operational',200,261,NULL,'external'),
(161,2,'2026-12-15 15:56:16','operational',200,452,NULL,'external'),
(162,2,'2026-12-15 19:56:16','operational',200,322,NULL,'external'),
(163,2,'2026-12-15 23:56:16','operational',200,558,NULL,'external'),
(164,2,'2026-12-16 03:56:16','operational',200,472,NULL,'external'),
(165,2,'2026-12-16 07:56:16','operational',200,305,NULL,'external'),
(166,2,'2026-12-16 11:56:16','operational',200,156,NULL,'external'),
(167,2,'2026-12-16 15:56:16','operational',200,681,NULL,'external'),
(168,2,'2026-12-16 19:56:16','operational',200,164,NULL,'external'),
(169,2,'2026-12-16 23:56:16','operational',200,126,NULL,'external'),
(170,2,'2026-12-17 03:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(171,3,'2026-12-03 03:56:16','operational',200,390,NULL,'external'),
(172,3,'2026-12-03 07:56:16','operational',200,300,NULL,'external'),
(173,3,'2026-12-03 11:56:16','operational',200,647,NULL,'external'),
(174,3,'2026-12-03 15:56:16','operational',200,177,NULL,'external'),
(175,3,'2026-12-03 19:56:16','operational',200,326,NULL,'external'),
(176,3,'2026-12-03 23:56:16','operational',200,297,NULL,'external'),
(177,3,'2026-12-04 03:56:16','operational',200,244,NULL,'external'),
(178,3,'2026-12-04 07:56:16','operational',200,465,NULL,'external'),
(179,3,'2026-12-04 11:56:16','operational',200,484,NULL,'external'),
(180,3,'2026-12-04 15:56:16','operational',200,295,NULL,'external'),
(181,3,'2026-12-04 19:56:16','operational',200,562,NULL,'external'),
(182,3,'2026-12-04 23:56:16','operational',200,630,NULL,'external'),
(183,3,'2026-12-05 03:56:16','operational',200,594,NULL,'external'),
(184,3,'2026-12-05 07:56:16','operational',200,224,NULL,'external'),
(185,3,'2026-12-05 11:56:16','operational',200,428,NULL,'external'),
(186,3,'2026-12-05 15:56:16','operational',200,520,NULL,'external'),
(187,3,'2026-12-05 19:56:16','operational',200,633,NULL,'external'),
(188,3,'2026-12-05 23:56:16','operational',200,385,NULL,'external'),
(189,3,'2026-12-06 03:56:16','operational',200,289,NULL,'external'),
(190,3,'2026-12-06 07:56:16','operational',200,567,NULL,'external'),
(191,3,'2026-12-06 11:56:16','operational',200,613,NULL,'external'),
(192,3,'2026-12-06 15:56:16','operational',200,509,NULL,'external'),
(193,3,'2026-12-06 19:56:16','operational',200,601,NULL,'external'),
(194,3,'2026-12-06 23:56:16','operational',200,493,NULL,'external'),
(195,3,'2026-12-07 03:56:16','operational',200,521,NULL,'external'),
(196,3,'2026-12-07 07:56:16','operational',200,484,NULL,'external'),
(197,3,'2026-12-07 11:56:16','operational',200,391,NULL,'external'),
(198,3,'2026-12-07 15:56:16','operational',200,659,NULL,'external'),
(199,3,'2026-12-07 19:56:16','operational',200,647,NULL,'external'),
(200,3,'2026-12-07 23:56:16','operational',200,555,NULL,'external'),
(201,3,'2026-12-08 03:56:16','operational',200,350,NULL,'external'),
(202,3,'2026-12-08 07:56:16','operational',200,286,NULL,'external'),
(203,3,'2026-12-08 11:56:16','operational',200,674,NULL,'external'),
(204,3,'2026-12-08 15:56:16','operational',200,331,NULL,'external'),
(205,3,'2026-12-08 19:56:16','operational',200,444,NULL,'external'),
(206,3,'2026-12-08 23:56:16','operational',200,506,NULL,'external'),
(207,3,'2026-12-09 03:56:16','operational',200,594,NULL,'external'),
(208,3,'2026-12-09 07:56:16','operational',200,413,NULL,'external'),
(209,3,'2026-12-09 11:56:16','operational',200,296,NULL,'external'),
(210,3,'2026-12-09 15:56:16','operational',200,582,NULL,'external'),
(211,3,'2026-12-09 19:56:16','operational',200,389,NULL,'external'),
(212,3,'2026-12-09 23:56:16','operational',200,282,NULL,'external'),
(213,3,'2026-12-10 03:56:16','operational',200,226,NULL,'external'),
(214,3,'2026-12-10 07:56:16','operational',200,210,NULL,'external'),
(215,3,'2026-12-10 11:56:16','operational',200,612,NULL,'external'),
(216,3,'2026-12-10 15:56:16','operational',200,328,NULL,'external'),
(217,3,'2026-12-10 19:56:16','operational',200,537,NULL,'external'),
(218,3,'2026-12-10 23:56:16','operational',200,375,NULL,'external'),
(219,3,'2026-12-11 03:56:16','operational',200,582,NULL,'external'),
(220,3,'2026-12-11 07:56:16','operational',200,419,NULL,'external'),
(221,3,'2026-12-11 11:56:16','operational',200,233,NULL,'external'),
(222,3,'2026-12-11 15:56:16','operational',200,158,NULL,'external'),
(223,3,'2026-12-11 19:56:16','operational',200,134,NULL,'external'),
(224,3,'2026-12-11 23:56:16','operational',200,217,NULL,'external'),
(225,3,'2026-12-12 03:56:16','operational',200,288,NULL,'external'),
(226,3,'2026-12-12 07:56:16','operational',200,186,NULL,'external'),
(227,3,'2026-12-12 11:56:16','operational',200,525,NULL,'external'),
(228,3,'2026-12-12 15:56:16','operational',200,401,NULL,'external'),
(229,3,'2026-12-12 19:56:16','operational',200,678,NULL,'external'),
(230,3,'2026-12-12 23:56:16','operational',200,140,NULL,'external'),
(231,3,'2026-12-13 03:56:16','operational',200,518,NULL,'external'),
(232,3,'2026-12-13 07:56:16','operational',200,149,NULL,'external'),
(233,3,'2026-12-13 11:56:16','operational',200,575,NULL,'external'),
(234,3,'2026-12-13 15:56:16','operational',200,197,NULL,'external'),
(235,3,'2026-12-13 19:56:16','operational',200,681,NULL,'external'),
(236,3,'2026-12-13 23:56:16','operational',200,436,NULL,'external'),
(237,3,'2026-12-14 03:56:16','operational',200,477,NULL,'external'),
(238,3,'2026-12-14 07:56:16','operational',200,676,NULL,'external'),
(239,3,'2026-12-14 11:56:16','operational',200,564,NULL,'external'),
(240,3,'2026-12-14 15:56:16','operational',200,170,NULL,'external'),
(241,3,'2026-12-14 19:56:16','operational',200,292,NULL,'external'),
(242,3,'2026-12-14 23:56:16','operational',200,449,NULL,'external'),
(243,3,'2026-12-15 03:56:16','operational',200,450,NULL,'external'),
(244,3,'2026-12-15 07:56:16','operational',200,479,NULL,'external'),
(245,3,'2026-12-15 11:56:16','operational',200,463,NULL,'external'),
(246,3,'2026-12-15 15:56:16','operational',200,517,NULL,'external'),
(247,3,'2026-12-15 19:56:16','operational',200,240,NULL,'external'),
(248,3,'2026-12-15 23:56:16','operational',200,526,NULL,'external'),
(249,3,'2026-12-16 03:56:16','operational',200,192,NULL,'external'),
(250,3,'2026-12-16 07:56:16','operational',200,335,NULL,'external'),
(251,3,'2026-12-16 11:56:16','operational',200,605,NULL,'external'),
(252,3,'2026-12-16 15:56:16','operational',200,549,NULL,'external'),
(253,3,'2026-12-16 19:56:16','operational',200,374,NULL,'external'),
(254,3,'2026-12-16 23:56:16','operational',200,389,NULL,'external'),
(255,3,'2026-12-17 03:56:16','operational',200,344,NULL,'external'),
(256,4,'2026-12-03 03:56:16','operational',200,457,NULL,'external'),
(257,4,'2026-12-03 07:56:16','operational',200,681,NULL,'external'),
(258,4,'2026-12-03 11:56:16','operational',200,609,NULL,'external'),
(259,4,'2026-12-03 15:56:16','operational',200,494,NULL,'external'),
(260,4,'2026-12-03 19:56:16','operational',200,482,NULL,'external'),
(261,4,'2026-12-03 23:56:16','operational',200,479,NULL,'external'),
(262,4,'2026-12-04 03:56:16','operational',200,540,NULL,'external'),
(263,4,'2026-12-04 07:56:16','operational',200,408,NULL,'external'),
(264,4,'2026-12-04 11:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(265,4,'2026-12-04 15:56:16','operational',200,547,NULL,'external'),
(266,4,'2026-12-04 19:56:16','operational',200,293,NULL,'external'),
(267,4,'2026-12-04 23:56:16','operational',200,472,NULL,'external'),
(268,4,'2026-12-05 03:56:16','operational',200,686,NULL,'external'),
(269,4,'2026-12-05 07:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(270,4,'2026-12-05 11:56:16','operational',200,197,NULL,'external'),
(271,4,'2026-12-05 15:56:16','operational',200,377,NULL,'external'),
(272,4,'2026-12-05 19:56:16','operational',200,387,NULL,'external'),
(273,4,'2026-12-05 23:56:16','operational',200,182,NULL,'external'),
(274,4,'2026-12-06 03:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(275,4,'2026-12-06 07:56:16','operational',200,698,NULL,'external'),
(276,4,'2026-12-06 11:56:16','operational',200,241,NULL,'external'),
(277,4,'2026-12-06 15:56:16','operational',200,488,NULL,'external'),
(278,4,'2026-12-06 19:56:16','operational',200,240,NULL,'external'),
(279,4,'2026-12-06 23:56:16','operational',200,349,NULL,'external'),
(280,4,'2026-12-07 03:56:16','operational',200,561,NULL,'external'),
(281,4,'2026-12-07 07:56:16','operational',200,179,NULL,'external'),
(282,4,'2026-12-07 11:56:16','operational',200,271,NULL,'external'),
(283,4,'2026-12-07 15:56:16','operational',200,424,NULL,'external'),
(284,4,'2026-12-07 19:56:16','operational',200,256,NULL,'external'),
(285,4,'2026-12-07 23:56:16','operational',200,399,NULL,'external'),
(286,4,'2026-12-08 03:56:16','operational',200,415,NULL,'external'),
(287,4,'2026-12-08 07:56:16','operational',200,308,NULL,'external'),
(288,4,'2026-12-08 11:56:16','operational',200,178,NULL,'external'),
(289,4,'2026-12-08 15:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(290,4,'2026-12-08 19:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(291,4,'2026-12-08 23:56:16','operational',200,562,NULL,'external'),
(292,4,'2026-12-09 03:56:16','operational',200,555,NULL,'external'),
(293,4,'2026-12-09 07:56:16','operational',200,121,NULL,'external'),
(294,4,'2026-12-09 11:56:16','operational',200,132,NULL,'external'),
(295,4,'2026-12-09 15:56:16','operational',200,642,NULL,'external'),
(296,4,'2026-12-09 19:56:16','operational',200,480,NULL,'external'),
(297,4,'2026-12-09 23:56:16','operational',200,365,NULL,'external'),
(298,4,'2026-12-10 03:56:16','operational',200,525,NULL,'external'),
(299,4,'2026-12-10 07:56:16','operational',200,169,NULL,'external'),
(300,4,'2026-12-10 11:56:16','operational',200,125,NULL,'external'),
(301,4,'2026-12-10 15:56:16','operational',200,471,NULL,'external'),
(302,4,'2026-12-10 19:56:16','operational',200,407,NULL,'external'),
(303,4,'2026-12-10 23:56:16','operational',200,516,NULL,'external'),
(304,4,'2026-12-11 03:56:16','operational',200,160,NULL,'external'),
(305,4,'2026-12-11 07:56:16','operational',200,509,NULL,'external'),
(306,4,'2026-12-11 11:56:16','operational',200,417,NULL,'external'),
(307,4,'2026-12-11 15:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(308,4,'2026-12-11 19:56:16','operational',200,411,NULL,'external'),
(309,4,'2026-12-11 23:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(310,4,'2026-12-12 03:56:16','operational',200,315,NULL,'external'),
(311,4,'2026-12-12 07:56:16','operational',200,486,NULL,'external'),
(312,4,'2026-12-12 11:56:16','operational',200,165,NULL,'external'),
(313,4,'2026-12-12 15:56:16','operational',200,168,NULL,'external'),
(314,4,'2026-12-12 19:56:16','operational',200,624,NULL,'external'),
(315,4,'2026-12-12 23:56:16','operational',200,330,NULL,'external'),
(316,4,'2026-12-13 03:56:16','operational',200,383,NULL,'external'),
(317,4,'2026-12-13 07:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(318,4,'2026-12-13 11:56:16','operational',200,494,NULL,'external'),
(319,4,'2026-12-13 15:56:16','operational',200,172,NULL,'external'),
(320,4,'2026-12-13 19:56:16','operational',200,307,NULL,'external'),
(321,4,'2026-12-13 23:56:16','operational',200,441,NULL,'external'),
(322,4,'2026-12-14 03:56:16','operational',200,411,NULL,'external'),
(323,4,'2026-12-14 07:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(324,4,'2026-12-14 11:56:16','operational',200,405,NULL,'external'),
(325,4,'2026-12-14 15:56:16','operational',200,372,NULL,'external'),
(326,4,'2026-12-14 19:56:16','operational',200,658,NULL,'external'),
(327,4,'2026-12-14 23:56:16','operational',200,229,NULL,'external'),
(328,4,'2026-12-15 03:56:16','operational',200,533,NULL,'external'),
(329,4,'2026-12-15 07:56:16','operational',200,138,NULL,'external'),
(330,4,'2026-12-15 11:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(331,4,'2026-12-15 15:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(332,4,'2026-12-15 19:56:16','operational',200,263,NULL,'external'),
(333,4,'2026-12-15 23:56:16','operational',200,504,NULL,'external'),
(334,4,'2026-12-16 03:56:16','operational',200,391,NULL,'external'),
(335,4,'2026-12-16 07:56:16','operational',200,293,NULL,'external'),
(336,4,'2026-12-16 11:56:16','down',503,NULL,'Expected HTTP 200 but received 503','external'),
(337,4,'2026-12-16 15:56:16','operational',200,535,NULL,'external'),
(338,4,'2026-12-16 19:56:16','operational',200,326,NULL,'external'),
(339,4,'2026-12-16 23:56:16','operational',200,421,NULL,'external'),
(340,4,'2026-12-17 03:56:16','operational',200,648,NULL,'external');
/*!40000 ALTER TABLE `uptime_checks` ENABLE KEYS */;

/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES (1,1),
(2,2),
(3,3),
(4,3),
(5,4),
(6,4),
(7,4),
(8,5),
(9,6);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `uuid`, `full_name`, `email`, `password_hash`, `department_id`, `phone`, `job_title`, `status`, `theme`, `notify_email`, `notify_inapp`, `failed_logins`, `reset_token_hash`, `reset_expires_at`, `last_login_at`, `last_login_ip`, `created_at`, `updated_at`) VALUES (1,'9322cd0e-c894-4d8a-919d-70b4a7ced641','Adaeze Okafor','demo-admin@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',1,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(2,'93d40fa6-725b-4524-be19-8fb1ca65a23c','Emeka Nwosu','demo-manager@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',1,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(3,'15b63488-42f7-4969-bdb4-9626d3b3f95d','Tunde Bello','demo-technician@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',1,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(4,'2b5c3c14-23b0-4391-91d4-7def817659d9','Ngozi Eze','demo-technician2@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',1,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(5,'bae4c873-077f-499c-9c2a-3554181a7195','Fatima Sani','demo-employee@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',2,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(6,'500b4055-086b-4ae2-8e66-0dfd473c5ac1','Chinedu Obi','demo-employee2@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',5,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(7,'ad7089e7-dec8-4a53-a912-d7d3490c6002','Amina Yusuf','demo-employee3@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',3,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(8,'afff3254-a46f-487c-8475-2328d62d78b2','Ifeoma Daniel','demo-editor@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',1,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16'),
(9,'e6411cdb-cee9-4421-b3be-9c46a1da8e89','Samuel Adeyemi','demo-auditor@itoms.local','$argon2id$v=19$m=65536,t=4,p=1$d000cmp4aVE4VGthY1BFUg$pj5zSL7JvZPT2P0BHQEh+cnvL78Ne3uHCC43sZa8zMI',4,NULL,NULL,'active','light',1,1,0,NULL,NULL,NULL,NULL,'2026-12-17 03:56:16','2026-12-17 03:56:16');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

UPDATE settings SET `value`='Demo Organisation' WHERE `key`='org_name';
SET FOREIGN_KEY_CHECKS=1;
