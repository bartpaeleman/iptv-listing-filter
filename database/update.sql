ALTER TABLE `m3u_groups`
    MODIFY COLUMN `sync_mode` ENUM('update','replace') NOT NULL DEFAULT 'replace';
