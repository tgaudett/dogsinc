-- Dogs Inc Schema
-- Litter code format: [letter(s)][2-digit year] e.g. G26, AA27
-- Puppy code format: [number][litter_code] e.g. 1G26, 4G26

CREATE TABLE clubs (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    region      VARCHAR(100),
    advisor_name VARCHAR(100),
    created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE raisers (
    id          SERIAL PRIMARY KEY,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(200),
    phone       VARCHAR(20),
    club_id     INT REFERENCES clubs(id),
    is_active   BOOLEAN DEFAULT TRUE,
    created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE litters (
    id          SERIAL PRIMARY KEY,
    litter_code VARCHAR(10) NOT NULL UNIQUE,  -- e.g. G26, AA27
    dam_name    VARCHAR(100),                 -- mother
    sire_name   VARCHAR(100),                 -- father
    birth_date  DATE,
    litter_size INT,
    notes       TEXT,
    created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE dogs (
    id            SERIAL PRIMARY KEY,
    puppy_number  INT,                        -- numeric position within litter
    name          VARCHAR(100),               -- given name if assigned (e.g. Silver)
    puppy_code    VARCHAR(20) UNIQUE,         -- e.g. 1G26
    gender        VARCHAR(10) CHECK (gender IN ('male', 'female')),
    color         VARCHAR(50),
    litter_id     INT REFERENCES litters(id),
    current_status VARCHAR(50) CHECK (current_status IN (
        'in_raising', 'in_training', 'matched', 'graduated',
        'career_changed', 'released_pet'
    )),
    career        VARCHAR(50) CHECK (career IN (
        'guide', 'skilled_companion', 'facility_dog', 'gold_star',
        'scent_detection', 'therapy', 'pet', 'other'
    )),
    career_change_reason TEXT,
    created_at    TIMESTAMP DEFAULT NOW()
);

CREATE TABLE raising_assignments (
    id              SERIAL PRIMARY KEY,
    dog_id          INT NOT NULL REFERENCES dogs(id),
    raiser_id       INT NOT NULL REFERENCES raisers(id),
    assignment_type VARCHAR(20) CHECK (assignment_type IN (
        'full_term', 'starter', 'sitter', 'raising_partner'
    )),
    start_date      DATE,
    end_date        DATE,
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT NOW()
);

CREATE TABLE classes (
    id           SERIAL PRIMARY KEY,
    class_label  VARCHAR(20),   -- e.g. '2026-1', '2026-2'
    start_date   DATE,
    end_date     DATE,
    notes        TEXT,
    created_at   TIMESTAMP DEFAULT NOW()
);

CREATE TABLE matches (
    id              SERIAL PRIMARY KEY,
    dog_id          INT NOT NULL REFERENCES dogs(id),
    class_id        INT REFERENCES classes(id),
    match_date      DATE,
    graduation_date DATE,
    notes           TEXT,                     -- no client PII stored
    created_at      TIMESTAMP DEFAULT NOW()
);

-- Indexes for common lookups
CREATE INDEX idx_dogs_litter     ON dogs(litter_id);
CREATE INDEX idx_dogs_status     ON dogs(current_status);
CREATE INDEX idx_raising_dog     ON raising_assignments(dog_id);
CREATE INDEX idx_raising_raiser  ON raising_assignments(raiser_id);
CREATE INDEX idx_matches_dog     ON matches(dog_id);