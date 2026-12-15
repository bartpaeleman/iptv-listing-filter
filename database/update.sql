ALTER TABLE `m3u_groups`
    ADD COLUMN IF NOT EXISTS `sync_mode` ENUM('update','replace') NOT NULL DEFAULT 'update' AFTER `sync_diff_json`;
