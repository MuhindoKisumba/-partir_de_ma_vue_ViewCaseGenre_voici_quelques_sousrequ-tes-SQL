Élèves masculins d’une province donnée
SELECT *
FROM View_case_genre
WHERE matricule IN (
    SELECT matricule
    FROM View_case_genre
    WHERE genre = 'Masculin'
    AND province = 'Nord-Kivu'
);

Compter les élèves par province (sous-requête + GROUP BY)
SELECT province, total
FROM (
    SELECT province, COUNT(*) AS total
    FROM View_case_genre
    GROUP BY province
) AS stats_province;

Élèves ayant le même niveau que les filles (sous-requête corrélée)
SELECT *
FROM View_case_genre v
WHERE niveau IN (
    SELECT DISTINCT niveau
    FROM View_case_genre
    WHERE genre = 'Feminin'
);

Élèves dont le statut est le plus fréquent (sous-requête avancée)
SELECT *
FROM View_case_genre
WHERE statut = (
    SELECT statut
    FROM View_case_genre
    GROUP BY statut
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

Pourcentage de filles et garçons (sous-requêtes mathématiques)
SELECT
    ROUND(
        (SELECT COUNT(*) FROM View_case_genre WHERE genre='Feminin') * 100.0 /
        (SELECT COUNT(*) FROM View_case_genre), 2
    ) AS pourcentage_feminin,
    ROUND(
        (SELECT COUNT(*) FROM View_case_genre WHERE genre='Masculin') * 100.0 /
        (SELECT COUNT(*) FROM View_case_genre), 2
    ) AS pourcentage_masculin;

