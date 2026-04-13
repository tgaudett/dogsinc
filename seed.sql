-- Raisers: Tom and Skye
INSERT INTO raisers (first_name, last_name, email) VALUES
    ('Tom',  'Gaudette', 'tgaudett@gmail.com'),
    ('Skye', 'Gaudette', 'skyegaudette@gmail.com');

-- Litter G26: Lyssa × Dewey, born 2/7/2026, at least 8 puppies
INSERT INTO litters (litter_code, dam_name, sire_name, birth_date, litter_size) VALUES
    ('G26', 'Lyssa', 'Dewey', '2026-02-07', NULL);

-- Known puppies from G26 (3 black males still available)
INSERT INTO dogs (puppy_number, puppy_code, gender, color, litter_id, current_status)
SELECT 1, '1G26', 'male', 'black', id, 'in_raising' FROM litters WHERE litter_code = 'G26';

INSERT INTO dogs (puppy_number, puppy_code, gender, color, litter_id, current_status)
SELECT 4, '4G26', 'male', 'black', id, 'in_raising' FROM litters WHERE litter_code = 'G26';

INSERT INTO dogs (puppy_number, puppy_code, gender, color, litter_id, current_status)
SELECT 8, '8G26', 'male', 'black', id, 'in_raising' FROM litters WHERE litter_code = 'G26';

-- Current class: in session until May 1, 2026
INSERT INTO classes (class_label, end_date) VALUES
    ('2026-1', '2026-05-01');

-- Gracie: first dog Tom and Skye raised, currently being matched
-- (litter unknown - fill in later)
INSERT INTO dogs (name, gender, current_status) VALUES
    ('Gracie', 'female', 'matched');

INSERT INTO matches (dog_id, class_id, match_date)
SELECT d.id, c.id, NOW()::date
FROM dogs d, classes c
WHERE d.name = 'Gracie' AND c.class_label = '2026-1';

-- Link Tom and Skye as full-term raisers for Gracie
INSERT INTO raising_assignments (dog_id, raiser_id, assignment_type)
SELECT d.id, r.id, 'full_term'
FROM dogs d, raisers r
WHERE d.name = 'Gracie' AND r.first_name = 'Tom';

INSERT INTO raising_assignments (dog_id, raiser_id, assignment_type)
SELECT d.id, r.id, 'full_term'
FROM dogs d, raisers r
WHERE d.name = 'Gracie' AND r.first_name = 'Skye';