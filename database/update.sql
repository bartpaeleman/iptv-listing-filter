ALTER TABLE `m3u_groups`
    ADD COLUMN IF NOT EXISTS `tags` VARCHAR(255) NOT NULL DEFAULT '' AFTER `category`;

UPDATE `m3u_groups`
    SET `tags` = TRIM(BOTH ',' FROM CONCAT_WS(',', NULLIF(`tags`, ''), `category`)),
        `category` = CASE `content_type`
            WHEN 'movie' THEN 'Film'
            WHEN 'series' THEN 'TV Series'
            ELSE 'Live TV'
        END
    WHERE `category` IN ('Sport', 'Animatie', 'Muziek', 'Adult');
