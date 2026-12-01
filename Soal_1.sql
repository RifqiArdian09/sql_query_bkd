SELECT *
FROM users
WHERE role = 'operator';

SELECT
    u.id,
    u.name,
    u.role,
    COUNT(a.id) AS total_hadir
FROM users u
LEFT JOIN absensi a
    ON a.user_id = u.id
    AND a.status = 'H'
GROUP BY u.id, u.name, u.role
ORDER BY u.id;

SELECT u.*
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM absensi a
    WHERE a.user_id = u.id
      AND a.status = 'H'