
<h1 align="center">🌐 🔍 Scraper des Appels d'Offres (Maroc)</h1>

<p align="center">
  Une solution "Full-Stack" complète pour automatiser la collecte, le stockage et la visualisation des appels d'offres publics au Maroc.
  <br />
  Ce projet combine la puissance de <strong>Python (BeautifulSoup)</strong> pour le scraping et un <strong>Dashboard PHP/MySQL</strong> pour la visualisation et le filtrage.
</p>

<p align="center">
  <img src="demo/scraper-demo.gif" alt="Démo animée du Scraper et du Dashboard" width="85%"/>
</p>

---

## ✨ Fonctionnalités Principales

* **🤖 Scraping Automatisé :** Un script Python (`scraping.py`) utilisant `BeautifulSoup` et `requests` pour extraire avec précision les détails des offres depuis le portail des marchés publics.
* **🗃️ Centralisation des Données :** Les données scrapées sont nettoyées et importées automatiquement dans une base de données MySQL (`offres`) via un script Python (`import_to_mysql.py`).
* **🖥️ Dashboard de Visualisation :** Une interface web PHP (`home.php`) sécurisée par un système de connexion (`login.php`) pour consulter, trier et analyser les données.
* **🔍 Filtrage Instantané (JS) :** Un script JavaScript non-intrusif (`filterTable.js`) pour filtrer le tableau des offres en temps réel, sans recharger la page.
* **⚙️ Planification des Tâches :** Le projet est conçu pour une autonomie complète grâce à un script batch (`run_scraper.bat`) pouvant être exécuté par le Planificateur de tâches Windows.

---

## 🛠️ Stack Technique (Hybride)

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/BeautifulSoup-4C7B13?style=for-the-badge&logo=python&logoColor=white" alt="BeautifulSoup"/>
  
  <img src="https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white" alt="PHP"/>
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"/>
  
  <img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JavaScript"/>
  <img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5"/>
  <img src="https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white" alt="CSS3"/>
</p>

---

## 📊 Aperçu du Dashboard

<p align="center">
  <img src="demo/dashboard-screenshot.png" alt="Aperçu du Dashboard PHP" width="85%"/>
</p>

---

## 🚀 Installation et Lancement

Ce projet nécessite deux environnements : **Python** (pour le scraping) et **PHP** (pour le serveur web).

### 1. Environnement Python (Scraping)

1.  **Cloner le dépôt :**
    ```bash
    git clone https://github.com/MohamedAmineAitJaakike/Web-Scraping-Appels-Offres-Maroc.git
    cd Web-Scraping-Appels-Offres-Maroc
    ```

2.  **Créer un environnement virtuel & Installer les dépendances :**
    (Assurez-vous d'avoir un fichier `requirements.txt`)
    ```bash
    python -m venv venv
    source venv/bin/activate  # Sur Windows: venv\Scripts\activate
    pip install -r requirements.txt 
    ```
    *Si vous n'avez pas de `requirements.txt`, installez manuellement :*
    ```bash
    pip install beautifulsoup4 requests pymysql
    ```

### 2. Environnement Web (PHP & BDD)

1.  **Base de Données :**
    * Lancez WAMP/XAMPP et ouvrez phpMyAdmin.
    * Créez une base de données (ex: `db_offres`).
    * Importez le fichier `offres.sql` fourni pour créer les tables.

2.  **Serveur Web :**
    * Placez l'ensemble du dossier du projet dans votre répertoire `www` ou `htdocs`.

3.  **Configuration :**
    * Ouvrez `import_to_mysql.py` et mettez à jour les identifiants de connexion MySQL (hôte, utilisateur, mot de passe, nom de la BDD).
    * Ouvrez les fichiers PHP (`login.php`, `home.php`) et assurez-vous qu'ils se connectent à la même base de données.

---

## 🏃 Exécution

1.  **Exécution Manuelle (Test) :**
    *Ouvrez un terminal et activez votre environnement virtuel (`venv\Scripts\activate`).*
    ```bash
    # 1. Lancer le scraping pour générer les .csv
    python scraping.py
    
    # 2. Importer les .csv dans la BDD
    python import_to_mysql.py
    ```

2.  **Accéder à l'interface :**
    * Ouvrez votre navigateur et allez sur `http://localhost/[NOM_DU_DOSSIER]/index.php` (page de connexion).

3.  **Exécution Automatisée (Production) :**
    * Faites un clic droit sur `run_scraper.bat` et "Exécuter en tant qu'administrateur".
    * **Mieux :** Ouvrez le **Planificateur de tâches Windows**, créez une nouvelle tâche, et configurez-la pour exécuter `run_scraper.bat` tous les jours à une heure précise.

---

## 📂 Structure du Répertoire

```
.
├── scraping.py             # Script de scraping (Python)
├── import_to_mysql.py      # Script d'importation (Python)
│
├── index.php               # Page de connexion (PHP)
├── login.php               # Logique d'authentification (PHP)
├── logout.php              # Déconnexion (PHP)
├── home.php                # Dashboard principal (PHP)
│
├── filterTable.js          # Script de filtrage (JS)
├── style.css               # Feuille de style
│
├── run_scraper.bat         # Fichier Batch pour l'automatisation
├── offres.sql              # Structure de la base de données
├── requirements.txt        # Dépendances Python
│
├── offerdetails.csv        # Données brutes (générées)
└── all_domains.csv         # Données brutes (générées)
```

---

## 🧑‍💻 Auteur

* **Mohamed Amine AIT JAAKIK**
* `mohamedamine.aitjaakike@etu.uae.ac.ma`
* ENSA Tétouan - Université Abdelmalek Essaâdi
