<?php 
session_start();

if (isset($_SESSION['id']) && isset($_SESSION['user_name'])) {

 ?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>tables</title>
    <link rel="stylesheet" href="style.css">

    <style>
        body {
            background-color:rgb(7, 7, 38);
            font-family: "Nunito", sans-serif;
        }

        #mother {
            width: 100%;
            font-size: 20px;
        }

        main {
         text-align:center;
        }


        #tbl {
            width:100%;
            font-size: 20px;
        }

        #tbl th {
            background-color:rgb(27, 89, 110);
            color:#000;
            font-size: 20px;
            padding: 10px;

        }
        #search{
            width:300px;
            border-radius: 30px;
            text-align:center;

        }
        #tbl td  {
            border:1px solid black;
            color: #000;
            font-size: 20px;
            padding: 10px;
            text-align: center;
            background-color: whitesmoke;

        }

        

        aside button {
            width: 190px;
            padding: 8px;
            margin-top: 7px;
            font-size: 17px;
            font-family: "Tajawal", sans-serif;
            font-weight: bold;
        }
        #title,#tables_title{
            color:white;
        }
        #user_name{
            color:red;
        }
        p{
            color:white;
        }
        #site_web_name{
            color:green;
        }
        .highlight {
    background-color: yellow;
    color:red;
}




    </style>
    <script src="filterTable.js"></script>
</head>
<body>
<?php
    $host = 'localhost';
    $user = 'root';
    $pass = '';
    $db = 'offres';

    // Connexion à la base de données
    $con = mysqli_connect($host, $user, $pass, $db);
    if (!$con) {
        die("Échec de la connexion : " . mysqli_connect_error());
    }

    // Récupération des données des étudiants
    $res_domaines = mysqli_query($con, "SELECT * FROM all_domains");
    if (!$res_domaines) {
        die("Erreur de requête : " . mysqli_error($con));
    }

    $res_details = mysqli_query($con, "SELECT * FROM offerdetails");
    if (!$res_details) {
        die("Erreur de requête : " . mysqli_error($con));
    }

    // Récupération des données POST
    $choice = '';


    if (isset($_POST['all_domaines'])) {
        $choice ="all_domaines";
        
    } elseif (isset($_POST['offredetails'])) {
        $choice = "domainedetails";
 
    }

    ?>

<div id='mother'>
    <form method="post">
       <nav>
    <div class="logo">
          <a href=""><img src="logo_scrapper.png" alt=""></a> 
        </div>
             <div class="barre">
             <input id="search" type="search " placeholder="Recherche..." onkeyup="filterTable()">
             <span>  <button name="offredetails"  style="  margin-left:10px;  padding:10px; font-size:15px">offres</button></span>
           <span> <button name="all_domaines"  style="  margin-left:7px; padding:10px; font-size:15px"> domaines</button></span>
           <span><button class="logout" style=" background:red; margin-left:50px; padding:10px; font-size:15px"><a href="logout.php">Déconnexion</a></button></span>



         
           
        </div>
    </nav>        
        <main>
        <?php
           if($choice=="all_domaines"){
             ?>
             <div>
                <br>
                <h3 id="tables_title"> Types de <b id="site_web_name"> domaines </b> et quantités par secteur </h3><br>
              
            </div>
            <?php
           }elseif($choice=="domainedetails"){
            ?>
                <div>
                    <br>
                <h3 id="tables_title">Informations détaillées<b id="site_web_name"> l'offre  </b> et les délais</h3><br>

            </div>
            <?php
            }
         else{
                  ?>
                  <div>
              <br><br><h1 id="title">Bienvenue<b id="user_name"> <?php echo $_SESSION['name']; ?></b> sur <b id="site_web_name">  ScrapperTenders Maroc </b> </h1><br><br><br><br><br><br><br>
              
                <p>Veuillez cliquer sur un bouton pour afficher votre table sélectionnée </p><br><br><br><br>
            </div>
            <?php
            }
          
           ?>
            
            
          
            </div>
                <table id="tbl">
                    <?php
                    if ($choice == "all_domaines") {
                        echo "<tr>";
                        echo "<th>Type de domaine </th>";
                        echo "<th>Secteur</th>";
                        echo "<th>Nombre</th>";
                        echo "</tr>";

                        while ($row = mysqli_fetch_array($res_domaines)) {
                            echo "<tr>";
                            echo "<td>" . $row['domaine_type'] . "</td>";
                            echo "<td>" . $row['secteur'] . "</td>";
                            echo "<td>" . $row['nombre'] . "</td>";
                            echo "</tr>";
                        }
                    } elseif($choice=="domainedetails") {
                        echo "<tr>";
                        echo "<th>Procédure </th>";
                        echo "<th>Disponibilité</th>";
                        echo "<th>Catégorie</th>";
                        echo "<th>Date de publication</th>";
                        echo "<th>Référence </th>";
                        echo "<th>Objet</th>";
                        echo "<th>Acheteur public </th>";
                        echo "<th>Date limite </th>";
                
                        echo "</tr>";

                        while ($row = mysqli_fetch_array($res_details)) {
                            echo "<tr>";
                            echo "<td>" . $row['proc_name'] . "</td>";
                            echo "<td>" . $row['availability'] . "</td>";
                            echo "<td>" . $row['category'] . "</td>";
                            echo "<td>" . $row['publication_date'] . "</td>";
                            echo "<td>" . $row['reference'] . "</td>";
                            echo "<td>" . $row['object_text'] . "</td>";
                            echo "<td>" . $row['public_buyer_text'] . "</td>";
                            echo "<td>" . $row['Deadline'] . "</td>";
                            echo "</tr>";
                        }
                    }
                    ?>
                </table>
            </main>
        
    </form>
</div>
</body>
</html>
<?php 
}else{
     header("Location: index.php");
     exit();
}
 ?>