-- Database SQL baraye system battle pass OnyxPass
-- In file ra dar phpMyAdmin ya har abzar modiriat database MySQL ejra konid

-- Jadval pishraft battle pass
CREATE TABLE IF NOT EXISTS `battlepass_progress` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `citizenid` varchar(50) NOT NULL,
    `points` int(11) DEFAULT 0,
    `completed` tinyint(1) DEFAULT 0,
    `reward_received` tinyint(1) DEFAULT 0,
    `last_activity` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `citizenid` (`citizenid`),
    KEY `points` (`points`),
    KEY `completed` (`completed`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Jadval jaeize haye daryaft shode
CREATE TABLE IF NOT EXISTS `battlepass_rewards` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `citizenid` varchar(50) NOT NULL,
    `vehicle_model` varchar(50) NOT NULL,
    `received_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `citizenid` (`citizenid`),
    KEY `received_at` (`received_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Index haye ezafi baraye behine sazi
CREATE INDEX IF NOT EXISTS `idx_battlepass_progress_points` ON `battlepass_progress` (`points`);
CREATE INDEX IF NOT EXISTS `idx_battlepass_progress_completed` ON `battlepass_progress` (`completed`);
CREATE INDEX IF NOT EXISTS `idx_battlepass_rewards_citizenid` ON `battlepass_rewards` (`citizenid`);

-- Namayesh ettelaat
SELECT 'Database battle pass ba movafaghiat ejad shod!' AS message;

