/* 1. Asosiy kategoriyalar (parent kategoriyasiz) – nomi va tavsifi */
SELECT name, description
FROM kategoriyalar
WHERE parent_id IS NULL;


/* 2. Har bir asosiy kategoriya ostidagi ichki kategoriyalar soni */
SELECT p.name AS parent_name,
       COUNT(c.id) AS ichki_kategoriya_soni
FROM kategoriyalar p
LEFT JOIN kategoriyalar c ON c.parent_id = p.id
WHERE p.parent_id IS NULL
GROUP BY p.id, p.name;


/* 3. 2024-01-16 dan keyin yaratilgan kategoriyalar –
      yaratilgan sanasi bo‘yicha tartiblangan */
SELECT *
FROM kategoriyalar
WHERE created_at > '2024-01-16'
ORDER BY created_at ASC;


/* 4. "Elektronika" asosiy kategoriyasiga tegishli
      barcha ichki kategoriyalar */
SELECT c.*
FROM kategoriyalar p
JOIN kategoriyalar c ON c.parent_id = p.id
WHERE p.name = 'Elektronika';


/* 5. Nomi "lar" bilan tugaydigan kategoriyalar –
      ID, nomi va yaratilgan sanasi */
SELECT id, name, created_at
FROM kategoriyalar
WHERE name LIKE '%lar';


/* 6. Eng eski yaratilgan 3 ta kategoriya – barcha ma'lumotlari bilan */
SELECT *
FROM kategoriyalar
ORDER BY created_at ASC
LIMIT 3;
