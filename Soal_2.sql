SELECT
    usr.id,
    usr.name,
    usr.role,
    SUM(CASE WHEN abs.status = 'H' THEN 1 ELSE 0 END) AS total_hadir,
    SUM(CASE WHEN abs.status = 'I' THEN 1 ELSE 0 END) AS total_izin,
    SUM(CASE WHEN abs.status = 'TK' THEN 1 ELSE 0 END) AS total_tanpa_keterangan
FROM users usr
LEFT JOIN absensi abs
    ON usr.id = abs.user_id
GROUP BY usr.id, usr.name, usr.role
ORDER BY usr.id;