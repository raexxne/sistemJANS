DELETE FROM system_settings
WHERE category = 'status' AND setting_key = 'SEMAKAN_STAFF';

UPDATE system_settings
SET setting_value = JSON_SET(
    setting_value,
    '$.reviewedColor',
    COALESCE(JSON_UNQUOTE(JSON_EXTRACT(setting_value, '$.reviewedColor')), 'primary')
)
WHERE category = 'status' AND setting_key = 'DIHANTAR';
