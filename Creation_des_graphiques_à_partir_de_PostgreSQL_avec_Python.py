Connexion PostgreSQL (base de ton école)
import psycopg2
import pandas as pd
import matplotlib.pyplot as plt

conn = psycopg2.connect(
    host="localhost",
    database="gestion_ecole",
    user="postgres",
    password="mot_de_passe"
)

Graphique 1 : Répartition par genre (camembert)
query = """
SELECT genre, COUNT(*) AS effectif
FROM View_case_genre
GROUP BY genre;
"""

df = pd.read_sql(query, conn)

plt.figure()
plt.pie(df['effectif'], labels=df['genre'], autopct='%1.1f%%', startangle=90)
plt.title("Répartition des élèves par genre")
plt.show()

Graphique 2 : Effectif par niveau (barres)
query = """
SELECT niveau, COUNT(*) AS effectif
FROM View_case_genre
GROUP BY niveau
ORDER BY niveau;
"""

df = pd.read_sql(query, conn)

plt.figure()
plt.bar(df['niveau'], df['effectif'])
plt.xlabel("Niveau")
plt.ylabel("Nombre d'élèves")
plt.title("Effectif des élèves par niveau")
plt.xticks(rotation=45)
plt.show()

Graphique 3 : Répartition par province (Top 5)
query = """
SELECT province, COUNT(*) AS effectif
FROM View_case_genre
GROUP BY province
ORDER BY effectif DESC
LIMIT 5;
"""

df = pd.read_sql(query, conn)

plt.figure()
plt.barh(df['province'], df['effectif'])
plt.xlabel("Nombre d'élèves")
plt.title("Top 5 des provinces représentées")
plt.show()

Graphique 4 : Taux de féminisation par niveau
query = """
SELECT 
    niveau,
    COUNT(*) FILTER (WHERE genre='Feminin') AS filles,
    COUNT(*) AS total
FROM View_case_genre
GROUP BY niveau;
"""

df = pd.read_sql(query, conn)
df['taux_feminisation'] = (df['filles'] / df['total']) * 100

plt.figure()
plt.plot(df['niveau'], df['taux_feminisation'], marker='o')
plt.xlabel("Niveau")
plt.ylabel("Taux de féminisation (%)")
plt.title("Taux de féminisation par niveau")
plt.grid(True)
plt.show()

Exporter les graphiques (pour rapport PDF)
plt.savefig("effectif_par_niveau.png", dpi=300)

