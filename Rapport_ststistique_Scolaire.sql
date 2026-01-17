Effectif total des élèves
SELECT COUNT(*) AS effectif_total
FROM View_case_genre;

Répartition par genre (effectif + pourcentage)
SELECT 
    genre,
    COUNT(*) AS effectif,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM View_case_genre), 2) AS pourcentage
FROM View_case_genre
GROUP BY genre;

Effectif par niveau d’étude
SELECT 
    niveau,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY niveau
ORDER BY niveau;

Répartition des élèves par province
SELECT 
    province,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY province
ORDER BY effectif DESC;

Répartition par ville et genre (statistique croisée)
SELECT 
    ville,
    genre,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY ville, genre
ORDER BY ville;

Répartition selon l’état civil
SELECT 
    etat_civil,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY etat_civil;

Élèves actifs vs inactifs
SELECT 
    statut,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY statut;

Top 5 des niveaux les plus fréquentés
SELECT 
    niveau,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY niveau
ORDER BY effectif DESC
LIMIT 5;

Répartition par nationalité
SELECT 
    nationalite,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY nationalite
ORDER BY effectif DESC;

Répartition par groupe sanguin
SELECT 
    groupe_sanguin,
    COUNT(*) AS effectif
FROM View_case_genre
GROUP BY groupe_sanguin;

Provinces avec plus d’élèves que la moyenne (sous-requête)
SELECT province, COUNT(*) AS effectif
FROM View_case_genre
GROUP BY province
HAVING COUNT(*) >
    (SELECT AVG(cnt)
     FROM (
         SELECT COUNT(*) AS cnt
         FROM View_case_genre
         GROUP BY province
     ) AS moyenne);

Taux de féminisation par niveau
SELECT 
    niveau,
    COUNT(*) FILTER (WHERE genre = 'Feminin') AS filles,
    COUNT(*) AS total,
    ROUND(
        COUNT(*) FILTER (WHERE genre = 'Feminin') * 100.0 / COUNT(*), 2
    ) AS taux_feminisation
FROM View_case_genre
GROUP BY niveau
ORDER BY niveau;

Résumé global du rapport (1 seule requête)
SELECT
    (SELECT COUNT(*) FROM View_case_genre) AS total_eleves,
    (SELECT COUNT(*) FROM View_case_genre WHERE genre='Feminin') AS total_filles,
    (SELECT COUNT(*) FROM View_case_genre WHERE genre='Masculin') AS total_garcons,
    (SELECT COUNT(DISTINCT niveau) FROM View_case_genre) AS nombre_niveaux,
    (SELECT COUNT(DISTINCT province) FROM View_case_genre) AS nombre_provinces;

