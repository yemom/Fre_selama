-- V3: Add Albums, hierarchical Categories, Artist metadata, Mezmur alternative_title/description, and extended permissions

CREATE TABLE albums (
    id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    cover_image_url VARCHAR(500),
    release_year INT,
    artist_id UUID REFERENCES artists(id) ON DELETE SET NULL,
    workflow_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_albums_artist_id ON albums(artist_id);

ALTER TABLE categories
    ADD COLUMN parent_id UUID REFERENCES categories(id) ON DELETE SET NULL;
CREATE INDEX idx_categories_parent_id ON categories(parent_id);

ALTER TABLE artists ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE artists ADD COLUMN primary_language VARCHAR(16);
ALTER TABLE artists ADD COLUMN attribution VARCHAR(255);

ALTER TABLE mezmurs ADD COLUMN alternative_title VARCHAR(255);
ALTER TABLE mezmurs ADD COLUMN description TEXT;
ALTER TABLE mezmurs ADD COLUMN album_id UUID REFERENCES albums(id) ON DELETE SET NULL;
CREATE INDEX idx_mezmurs_album_id ON mezmurs(album_id);

-- Additional granular permissions
INSERT INTO permissions (id, code, description) VALUES
    ('22222222-2222-2222-2222-222222222208', 'MEZMUR_WITHDRAW', 'Withdraw published or approved Mezmur'),
    ('22222222-2222-2222-2222-222222222209', 'SYNC_MANAGE', 'View and manage synchronization state');

INSERT INTO role_permissions (role_id, permission_id) VALUES
    ('11111111-1111-1111-1111-111111111101', '22222222-2222-2222-2222-222222222208'),
    ('11111111-1111-1111-1111-111111111101', '22222222-2222-2222-2222-222222222209');
