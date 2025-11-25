# 🌦️ Data Warehouse Météorologique & Pipeline ETL

Projet de conception d'un entrepôt de données météorologiques complet, intégrant un pipeline ETL automatisé et des tableaux de bord analytiques.

## 🛠️ Stack Technique
* **ETL & Orchestration :** Apache NiFi (Processors, Controller Services)
* **Data Warehouse :** PostgreSQL (Schéma en étoile)
* **Visualisation :** Power BI
* **Langages :** SQL

## 🏗️ Architecture
Ce projet implémente un **Schéma en Étoile** optimisé pour l'analyse multidimensionnelle :
* **Fait :** `fait_observations` (Mesures de température, précipitations, etc.)
* **Dimensions :** Temps, Localisation, Station, Type de Mesure.

## 🚀 Fonctionnalités du Pipeline NiFi
Le flux NiFi (`nifi/weather_etl_flow.xml`) gère :
1.  **Ingestion** des fichiers CSV bruts.
2.  **Conversion** et normalisation des données.
3.  **Lookup** automatique des clés étrangères (IDs des dimensions).
4.  **Chargement (Load)** dans PostgreSQL via `PutDatabaseRecord`.

## 📊 Résultats
Les analyses permettent de visualiser les tendances climatiques, les corrélations altitude/température et les anomalies saisonnières.