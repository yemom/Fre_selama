-- Seed core roles, permissions, and supported languages

INSERT INTO roles (id, name, description) VALUES
    ('11111111-1111-1111-1111-111111111101', 'SUPER_ADMIN', 'Full system administration and publishing authority'),
    ('11111111-1111-1111-1111-111111111102', 'REVIEWER', 'Can review and approve submitted Mezmur content'),
    ('11111111-1111-1111-1111-111111111103', 'EDITOR', 'Can draft and edit Mezmur lyrics and metadata'),
    ('11111111-1111-1111-1111-111111111104', 'USER', 'Mobile user who can read and submit contributions');

INSERT INTO permissions (id, code, description) VALUES
    ('22222222-2222-2222-2222-222222222201', 'MEZMUR_CREATE', 'Create Mezmur drafts'),
    ('22222222-2222-2222-2222-222222222202', 'MEZMUR_EDIT', 'Edit Mezmur drafts and renditions'),
    ('22222222-2222-2222-2222-222222222203', 'MEZMUR_REVIEW', 'Review and approve or reject Mezmur'),
    ('22222222-2222-2222-2222-222222222204', 'MEZMUR_PUBLISH', 'Publish approved Mezmur and create revisions'),
    ('22222222-2222-2222-2222-222222222205', 'TAXONOMY_MANAGE', 'Manage languages, categories, and artists'),
    ('22222222-2222-2222-2222-222222222206', 'USER_MANAGE', 'Manage users, roles, and permissions'),
    ('22222222-2222-2222-2222-222222222207', 'AUDIT_READ', 'View system audit logs');

-- SUPER_ADMIN gets all permissions
INSERT INTO role_permissions (role_id, permission_id)
SELECT '11111111-1111-1111-1111-111111111101', id FROM permissions;

-- REVIEWER gets review + edit
INSERT INTO role_permissions (role_id, permission_id) VALUES
    ('11111111-1111-1111-1111-111111111102', '22222222-2222-2222-2222-222222222202'),
    ('11111111-1111-1111-1111-111111111102', '22222222-2222-2222-2222-222222222203');

-- EDITOR gets create + edit
INSERT INTO role_permissions (role_id, permission_id) VALUES
    ('11111111-1111-1111-1111-111111111103', '22222222-2222-2222-2222-222222222201'),
    ('11111111-1111-1111-1111-111111111103', '22222222-2222-2222-2222-222222222202');

-- Supported Orthodox Mezmur Languages
INSERT INTO languages (id, code, name, native_name, script_type, is_rtl, is_active, display_order) VALUES
    ('33333333-3333-3333-3333-333333333301', 'gez', 'Ge''ez', 'ግዕዝ', 'ETHIOPIC', FALSE, TRUE, 1),
    ('33333333-3333-3333-3333-333333333302', 'am', 'Amharic', 'አማርኛ', 'ETHIOPIC', FALSE, TRUE, 2),
    ('33333333-3333-3333-3333-333333333303', 'ti', 'Tigrinya', 'ትግርኛ', 'ETHIOPIC', FALSE, TRUE, 3),
    ('33333333-3333-3333-3333-333333333304', 'om', 'Afaan Oromo', 'Afaan Oromoo', 'LATIN', FALSE, TRUE, 4),
    ('33333333-3333-3333-3333-333333333305', 'en', 'English', 'English', 'LATIN', FALSE, TRUE, 5);

-- Initial Orthodox Mezmur Categories (manageable by Super Admin)
INSERT INTO categories (id, slug, name, native_name, description, display_order, is_active) VALUES
    ('44444444-4444-4444-4444-444444444401', 'praise-thanksgiving', 'Praise & Thanksgiving', 'ምስጋና', 'Mezmurs of praise and thanksgiving to God', 1, TRUE),
    ('44444444-4444-4444-4444-444444444402', 'repentance', 'Repentance', 'ንስሐ', 'Mezmurs of repentance and spiritual renewal', 2, TRUE),
    ('44444444-4444-4444-4444-444444444403', 'our-lord', 'Of Our Lord', 'የጌታ', 'Mezmurs dedicated to Our Lord Jesus Christ', 3, TRUE),
    ('44444444-4444-4444-4444-444444444404', 'st-mary', 'Of St. Mary', 'የእመቤታችን', 'Mezmurs honoring St. Mary, Mother of God', 4, TRUE),
    ('44444444-4444-4444-4444-444444444405', 'saints-angels', 'Saints & Angels', 'የቅዱሳንና የመላእክት', 'Mezmurs commemorating Angels and Saints', 5, TRUE),
    ('44444444-4444-4444-4444-444444444406', 'feasts-seasons', 'Feasts & Seasons', 'የበዓላት', 'Liturgical feasts and seasonal Mezmurs', 6, TRUE);
