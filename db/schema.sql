PRAGMA foreign_keys = ON;

BEGIN;

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

INSERT INTO students VALUES
    (1, 'Студент 1', 'student1@example.test'),
    (2, 'Студент 2', 'student2@example.test'),
    (3, 'Студент 3', 'student3@example.test'),
    (4, 'Студент 4', 'student4@example.test'),
    (5, 'Студент 5', 'student5@example.test');

CREATE TABLE profiles (
    student_id INTEGER PRIMARY KEY REFERENCES students(id),
    career_goal TEXT NOT NULL
);

INSERT INTO profiles VALUES
    (1, 'Python backend'),
    (2, 'Web frontend'),
    (3, 'Data analytics'),
    (4, 'QA automation'),
    (5, 'SQL analytics');

CREATE TABLE skills (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

INSERT INTO skills VALUES
    (1, 'Python'),
    (2, 'JavaScript'),
    (3, 'Pandas'),
    (4, 'Pytest'),
    (5, 'SQL'),
    (6, 'FastAPI');

CREATE TABLE student_skills (
    student_id INTEGER NOT NULL REFERENCES students(id),
    skill_id INTEGER NOT NULL REFERENCES skills(id),
    level INTEGER NOT NULL CHECK(level BETWEEN 1 AND 5),
    PRIMARY KEY(student_id, skill_id)
);

INSERT INTO student_skills VALUES
    (1, 1, 3),
    (1, 5, 2),
    (2, 2, 3),
    (2, 3, 2),
    (3, 3, 3),
    (3, 4, 2),
    (4, 4, 3),
    (4, 5, 2),
    (5, 5, 3),
    (5, 1, 2);

CREATE TABLE employers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

INSERT INTO employers VALUES
    (1, 'Компания 1'),
    (2, 'Компания 2'),
    (3, 'Компания 3'),
    (4, 'Компания 4'),
    (5, 'Компания 5');

CREATE TABLE internships (
    id INTEGER PRIMARY KEY,
    employer_id INTEGER NOT NULL REFERENCES employers(id),
    title TEXT NOT NULL
);

INSERT INTO internships VALUES
    (1, 1, 'Python backend Intern'),
    (2, 2, 'Web frontend Intern'),
    (3, 3, 'Data analytics Intern'),
    (4, 4, 'QA automation Intern'),
    (5, 5, 'SQL analytics Intern');

CREATE TABLE internship_skills (
    internship_id INTEGER NOT NULL REFERENCES internships(id),
    skill_id INTEGER NOT NULL REFERENCES skills(id),
    PRIMARY KEY(internship_id, skill_id)
);

INSERT INTO internship_skills VALUES
    (1, 1),
    (1, 5),
    (2, 2),
    (2, 4),
    (3, 3),
    (3, 5),
    (4, 4),
    (4, 1),
    (5, 5),
    (5, 2),
    (1, 6);

CREATE TABLE trajectories (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES profiles(student_id),
    created_at TEXT NOT NULL
);

INSERT INTO trajectories VALUES
    (1, 1, '2026-11-21'),
    (2, 2, '2026-11-22'),
    (3, 3, '2026-11-23'),
    (4, 4, '2026-11-24'),
    (5, 5, '2026-11-25');

CREATE TABLE trajectory_steps (
    id INTEGER PRIMARY KEY,
    trajectory_id INTEGER NOT NULL REFERENCES trajectories(id),
    position INTEGER NOT NULL CHECK(position > 0),
    title TEXT NOT NULL,
    UNIQUE(trajectory_id, position)
);

INSERT INTO trajectory_steps VALUES
    (1, 1, 1, 'Жетіспейтін дағдыны үйрену'),
    (2, 1, 2, 'Практикалық жоба жасау'),
    (3, 2, 1, 'Жетіспейтін дағдыны үйрену'),
    (4, 2, 2, 'Практикалық жоба жасау'),
    (5, 3, 1, 'Жетіспейтін дағдыны үйрену'),
    (6, 3, 2, 'Практикалық жоба жасау'),
    (7, 4, 1, 'Жетіспейтін дағдыны үйрену'),
    (8, 4, 2, 'Практикалық жоба жасау'),
    (9, 5, 1, 'Жетіспейтін дағдыны үйрену'),
    (10, 5, 2, 'Практикалық жоба жасау');

COMMIT;
