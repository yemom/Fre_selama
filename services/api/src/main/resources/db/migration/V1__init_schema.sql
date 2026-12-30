-- Fre Selama (ፍሬ ሰላማ) Initial Database Schema

CREATE TABLE roles (
    id UUID PRIMARY KEY,
    name VARCHAR(64) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    id UUID PRIMARY KEY,
    code VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

CREATE TABLE role_permissions (
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id UUID NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE users (
    id UUID PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    preferred_language VARCHAR(16) NOT NULL DEFAULT 'am',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE refresh_tokens (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    token_hash VARCHAR(128) NOT NULL UNIQUE,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    revoked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_refresh_tokens_user_id ON refresh_tokens(user_id);

CREATE TABLE languages (
    id UUID PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    native_name VARCHAR(100) NOT NULL,
    script_type VARCHAR(32) NOT NULL DEFAULT 'ETHIOPIC',
    is_rtl BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id UUID PRIMARY KEY,
    slug VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    native_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INT NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE artists (
    id UUID PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    native_name VARCHAR(150),
    biography TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE mezmurs (
    id UUID PRIMARY KEY,
    slug VARCHAR(160) NOT NULL UNIQUE,
    primary_title VARCHAR(255) NOT NULL,
    category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
    workflow_status VARCHAR(32) NOT NULL DEFAULT 'DRAFT',
    current_version INT NOT NULL DEFAULT 0,
    current_published_revision_id UUID,
    source_attribution VARCHAR(255),
    copyright_note VARCHAR(500),
    can_copy_share BOOLEAN NOT NULL DEFAULT TRUE,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,
    rejection_reason TEXT,
    created_by UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_mezmurs_workflow_status ON mezmurs(workflow_status);
CREATE INDEX idx_mezmurs_category_id ON mezmurs(category_id);

CREATE TABLE mezmur_artists (
    mezmur_id UUID NOT NULL REFERENCES mezmurs(id) ON DELETE CASCADE,
    artist_id UUID NOT NULL REFERENCES artists(id) ON DELETE CASCADE,
    role_label VARCHAR(64) NOT NULL DEFAULT 'ZEMARI',
    PRIMARY KEY (mezmur_id, artist_id)
);

CREATE TABLE mezmur_renditions (
    id UUID PRIMARY KEY,
    mezmur_id UUID NOT NULL REFERENCES mezmurs(id) ON DELETE CASCADE,
    language_id UUID NOT NULL REFERENCES languages(id) ON DELETE RESTRICT,
    rendition_type VARCHAR(32) NOT NULL DEFAULT 'ORIGINAL',
    title VARCHAR(255) NOT NULL,
    subtitle VARCHAR(255),
    publication_version INT NOT NULL DEFAULT 1,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_mezmur_language_type UNIQUE (mezmur_id, language_id, rendition_type)
);
CREATE INDEX idx_renditions_mezmur_id ON mezmur_renditions(mezmur_id);

CREATE TABLE lyric_sections (
    id UUID PRIMARY KEY,
    rendition_id UUID NOT NULL REFERENCES mezmur_renditions(id) ON DELETE CASCADE,
    section_number INT NOT NULL,
    section_type VARCHAR(32) NOT NULL DEFAULT 'VERSE',
    text_content TEXT NOT NULL,
    display_order INT NOT NULL
);
CREATE INDEX idx_lyric_sections_rendition_order ON lyric_sections(rendition_id, display_order);

CREATE TABLE revisions (
    id UUID PRIMARY KEY,
    mezmur_id UUID NOT NULL REFERENCES mezmurs(id) ON DELETE CASCADE,
    revision_number INT NOT NULL,
    author_id UUID REFERENCES users(id) ON DELETE SET NULL,
    reviewer_id UUID REFERENCES users(id) ON DELETE SET NULL,
    publisher_id UUID REFERENCES users(id) ON DELETE SET NULL,
    published_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    content_snapshot TEXT NOT NULL,
    checksum VARCHAR(64) NOT NULL,
    change_summary VARCHAR(500),
    CONSTRAINT uq_mezmur_revision_number UNIQUE (mezmur_id, revision_number)
);
CREATE INDEX idx_revisions_mezmur_id ON revisions(mezmur_id);

CREATE TABLE contributions (
    id UUID PRIMARY KEY,
    submitted_by UUID REFERENCES users(id) ON DELETE SET NULL,
    mezmur_id UUID REFERENCES mezmurs(id) ON DELETE SET NULL,
    title VARCHAR(255) NOT NULL,
    language_code VARCHAR(16) NOT NULL,
    lyric_text TEXT NOT NULL,
    source_info VARCHAR(500),
    status VARCHAR(32) NOT NULL DEFAULT 'PENDING',
    review_notes TEXT,
    reviewed_by UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_contributions_status ON contributions(status);
CREATE INDEX idx_contributions_submitted_by ON contributions(submitted_by);

CREATE TABLE content_change_events (
    cursor_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    mezmur_id UUID NOT NULL REFERENCES mezmurs(id) ON DELETE CASCADE,
    revision_id UUID REFERENCES revisions(id) ON DELETE SET NULL,
    event_type VARCHAR(32) NOT NULL,
    payload_snapshot TEXT NOT NULL,
    checksum VARCHAR(64) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_change_events_mezmur ON content_change_events(mezmur_id);

CREATE TABLE device_installations (
    id UUID PRIMARY KEY,
    device_identifier VARCHAR(128) NOT NULL UNIQUE,
    platform VARCHAR(32) NOT NULL,
    app_version VARCHAR(32),
    last_sync_cursor BIGINT NOT NULL DEFAULT 0,
    last_synced_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY,
    actor_id UUID,
    actor_email VARCHAR(255),
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(64) NOT NULL,
    entity_id VARCHAR(64),
    details TEXT,
    ip_address VARCHAR(64),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);
