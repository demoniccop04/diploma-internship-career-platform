-- Прецедент: Профильді көру
SELECT s.full_name, p.career_goal FROM students s JOIN profiles p ON p.student_id = s.id WHERE s.id = 1;

-- Прецедент: Дағдыларды көру
SELECT k.name, x.level FROM student_skills x JOIN skills k ON k.id = x.skill_id WHERE x.student_id = 1 ORDER BY k.name;

-- Прецедент: Стажировка ұсыныстарын көру
SELECT i.title, e.name AS employer, COUNT(ss.skill_id) AS matched, COUNT(r.skill_id) AS required
FROM internships i JOIN employers e ON e.id = i.employer_id
JOIN internship_skills r ON r.internship_id = i.id
LEFT JOIN student_skills ss ON ss.skill_id = r.skill_id AND ss.student_id = 1
GROUP BY i.id, i.title, e.name HAVING COUNT(ss.skill_id) > 0
ORDER BY matched * 1.0 / required DESC, i.title;

-- Прецедент: Жетіспейтін дағдыларды көру
SELECT k.name FROM internship_skills r JOIN skills k ON k.id = r.skill_id
WHERE r.internship_id = 2 AND NOT EXISTS
    (SELECT 1 FROM student_skills ss WHERE ss.student_id = 1 AND ss.skill_id = r.skill_id)
ORDER BY k.name;

-- Прецедент: Сақталған траекторияны көру
SELECT t.id, t.created_at, st.position, st.title
FROM trajectories t JOIN trajectory_steps st ON st.trajectory_id = t.id
WHERE t.student_id = 1 ORDER BY t.created_at DESC, t.id DESC, st.position;
