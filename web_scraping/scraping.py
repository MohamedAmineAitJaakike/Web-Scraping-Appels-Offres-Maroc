import requests
from bs4 import BeautifulSoup
import os
import csv
import pymysql
from datetime import datetime

# URLs
url1 = "https://www.marchespublics.gov.ma/index.php?page=entreprise.EntrepriseAdvancedSearch&searchAnnCons&keyWord="
url2 = "https://www.marchespublics.gov.ma/pmmp/"

# Get page content
response1 = requests.get(url1)
response2 = requests.get(url2)

def main1(response1):
    page_content = response1.content
    soup = BeautifulSoup(page_content, "lxml")
    offer_details = []

    # Find all offers
    offers = soup.find_all("tr")

    if not offers:
        print("Aucune offre trouvée. Sortie.")
        return

    def get_offer_info(offer):
        try:
            procedure = offer.find("td", {'class': 'col-90'}).find("div", {'class': 'line-info-bulle'}).text.strip()
            availability = offer.find("td", {'class': 'col-90'}).contents[3].text.strip()
            category = offer.find("td", {'class': 'col-90'}).contents[5].text.strip()
            publication_date = offer.find("td", {'class': 'col-90'}).contents[7].text.strip()
            reference = offer.find("td", {'class': 'col-450'}).find("div", {'class': 'objet-line'}).find("span", {'class': 'ref'}).text.strip()

            object_lines = offer.find_all("div", {'class': 'objet-line'})
            object_text = "Objet non trouvé"
            public_buyer_text = "Acheteur public non trouvé"
            for div in object_lines:
                if 'Objet :' in div.text:
                    object_text = div.get_text(separator=" ", strip=True)
                elif 'Acheteur public :' in div.text:
                    public_buyer_text = div.get_text(separator=" ", strip=True)

            deadline = offer.find("td", {'class': 'col-60'}).find("div", {'class': 'cloture-line'}).text.strip()

            offer_details.append({
                "procedure": procedure, 
                "availability": availability,
                "category": category,
                "publication_date": publication_date,
                "reference": reference,
                "object_text": object_text,
                "public_buyer_text": public_buyer_text,
                "deadline": deadline
            })
            
        except AttributeError as e:
            print(f"Erreur lors de la récupération des informations de l'offre : {e}")

    for offer in offers:
        get_offer_info(offer)

    if not offer_details:
        print("Aucun détail d'offre trouvé. Sortie.")
        return

    # Output directory
    output_dir = r'C:\Users\Lenovo\Desktop\xamp\htdocs\Scraper-Automatique-des-Appels-d-Offres-Publics-au-Maroc\tables'
    os.makedirs(output_dir, exist_ok=True)
    output_file_path = os.path.join(output_dir, 'offerdetails.csv')

    # Write to CSV
    keys = offer_details[0].keys() if offer_details else []
    with open(output_file_path, 'w', newline='', encoding='utf-8') as output_file:
        dict_writer = csv.DictWriter(output_file, keys)
        dict_writer.writeheader()
        dict_writer.writerows(offer_details)
        print("Fichier CSV créé avec succès.")

    # Vider la table 'offerdetails' avant d'importer de nouvelles données
    truncate_table('offerdetails')

def main2(response2):
    src = response2.content
    soup = BeautifulSoup(src, "lxml")
    all_details = []

    domains = [
        {"name": "travaux", "summary": "Travaux", "secteur_id": "trav_secteur", "nombre_id": "trav_nb"},
        {"name": "fournitures", "summary": "Fournitures", "secteur_id": "fourn_secteur", "nombre_id": "fourn_nb"},
        {"name": "services", "summary": "Services", "secteur_id": "serv_secteur", "nombre_id": "serv_nb"}
    ]

    appels_offres = soup.find('div', {'class': 'appels-offres'})

    if appels_offres:
        appels_offres_title = appels_offres.contents[1].find('h2').text.strip()
        print(f"Appels d'offres title found: {appels_offres_title}")

        bloc_offres = appels_offres.find('div', {'class': 'content'})
        if bloc_offres:
            print("Bloc Offres found")

            for domain in domains:
                print(f"Looking for table with summary: {domain['summary']}")

                table = bloc_offres.find('table', {'summary': domain['summary'], 'class': 'data'})

                if table:
                    print(f"Table found for domain: {domain['name']}")
                    headers = table.find('thead').find_all('th')
                    if headers and len(headers) == 2:
                        trav_secteur = headers[0].text.strip()
                        trav_nombre = headers[1].text.strip()

                    body = table.find('tbody').find_all('tr', {'class': ['odd', 'even']})
                    for row in body:
                        secteur_td = row.find('td', {'headers': domain["secteur_id"]})
                        nombre_td = row.find('td', {'headers': domain["nombre_id"]})

                        if secteur_td and nombre_td:
                            secteur_link = secteur_td.find('a')
                            if secteur_link:
                                trav_secteur_offre_reel = secteur_link.text.strip()
                            else:
                                trav_secteur_offre_reel = secteur_td.text.strip()
                            trav_nombre_offre_reel = nombre_td.text.strip()

                            all_details.append({
                                "type de domaine": domain["name"],
                                f"{trav_secteur}": trav_secteur_offre_reel,
                                f"{trav_nombre}": trav_nombre_offre_reel
                            })
                else:
                    print(f"No table found for domain: {domain['name']}")

        else:
            print("Bloc offres not found")
    else:
        print("Appels d'offres not found")

    # Output directory
    output_directory = r'C:\Users\Lenovo\Desktop\xamp\htdocs\Scraper-Automatique-des-Appels-d-Offres-Publics-au-Maroc\tables'
    os.makedirs(output_directory, exist_ok=True)

    # Write to CSV
    output_file_path = os.path.join(output_directory, 'all_domains.csv')
    keys = all_details[0].keys() if all_details else []
    try:
        with open(output_file_path, 'w', newline='', encoding='utf-8') as output_file:
            dict_writer = csv.DictWriter(output_file, keys)
            dict_writer.writeheader()
            dict_writer.writerows(all_details)
        print("File created for all domains")
    except Exception as e:
        print(f"Error writing file for all domains: {e}")

    # Vider la table 'all_domains' avant d'importer de nouvelles données
    truncate_table('all_domains')

def truncate_table(table_name):
    connection = pymysql.connect(
        host='localhost',
        user='root',
        password='',
        database='offres'
    )

    try:
        with connection.cursor() as cursor:
            truncate_query = f"TRUNCATE TABLE {table_name};"
            cursor.execute(truncate_query)
            print(f"Table {table_name} vidée avec succès.")
        connection.commit()
    finally:
        connection.close()

from datetime import datetime

def import_to_mysql():
    connection = pymysql.connect(
        host='localhost',
        user='root',
        password='',
        database='offres'
    )

    try:
        with connection.cursor() as cursor:
            # Insérer les nouvelles données depuis le fichier CSV 'offerdetails.csv'
            with open(r'C:\Users\Lenovo\Desktop\xamp\htdocs\Scraper-Automatique-des-Appels-d-Offres-Publics-au-Maroc\tables\offerdetails.csv', 'r', encoding='utf-8') as csvfile:
                csvreader = csv.DictReader(csvfile)
                for row in csvreader:
                    # Convertir la date de publication au format MySQL (YYYY-MM-DD)
                    publication_date = datetime.strptime(row['publication_date'], '%d/%m/%Y').strftime('%Y-%m-%d')

                    # Vérifier si row['deadline'] n'est pas vide
                    if row['deadline']:
                        try:
                            # Convertir la date de clôture (deadline) avec l'heure spécifiée
                            deadline_datetime = datetime.strptime(row['deadline'], '%d/%m/%Y%H:%M').strftime('%Y-%m-%d %H:%M:%S')
                        except ValueError as e:
                            print(f"Erreur de conversion pour la date : {row['deadline']} - {e}")
                            deadline_datetime = None  # Gérer l'erreur, par exemple avec None
                    else:
                        deadline_datetime = None  # Ou toute autre valeur par défaut selon votre besoin

                    cursor.execute("""
                        INSERT INTO offerdetails (proc_name, availability, category, publication_date, reference, object_text, public_buyer_text, deadline)
                        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    """, (row['procedure'], row['availability'], row['category'], publication_date, row['reference'], row['object_text'], row['public_buyer_text'], deadline_datetime))

            # Insérer les nouvelles données depuis le fichier CSV 'all_domains.csv'
            with open(r'C:\Users\Lenovo\Desktop\xamp\htdocs\Scraper-Automatique-des-Appels-d-Offres-Publics-au-Maroc\tables\all_domains.csv', 'r', encoding='utf-8') as csvfile:
                csvreader = csv.DictReader(csvfile)
                for row in csvreader:
                    cursor.execute("""
                        INSERT INTO all_domains (domaine_type, secteur, nombre)
                        VALUES (%s, %s, %s)
                    """, (row['type de domaine'], row[list(row.keys())[1]], row[list(row.keys())[2]]))

        connection.commit()

    finally:
        connection.close()

    print("Les données ont été importées avec succès dans la base de données.")
    
if __name__ == "__main__":
    main1(response1)
    main2(response2)
    import_to_mysql()
