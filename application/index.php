<!DOCTYPE html>
<html lang="fr" dir="ltr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Scrapper</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<nav>
    <div class="logo">
        <a href=""><img src="logo_scrapper.png" alt=""></a>
    </div>
    <div class="barre">
        <span><button><a href="">À propos</a></button></span>
        <span><button><a href="">Contacter nous</a></button></span>
        <span><button><a href="">Nos services</a></button></span>
        <span><button class="support"><a href="">Support</a></button></span>
    </div>
</nav>
<div class="content">
    <div class="title_description">
        <div class="title">
            <strong> ScrapperTenders Maroc</strong>
        </div>
        <div class="description">
            <span>
                <p>Marchés Publics Maroc offre des mises à jour en temps réel et des détails complets sur les appels d'offres publics au Maroc. Notre script automatisé surveille et extrait continuellement les données à partir de sources officielles, vous tenant informé des dernières opportunités dans les secteurs de la construction, des fournitures et des services.</p>
            </span>
        </div>
    </div>
    <div class="form">
        <form  method="POST" class="container_form" action="login.php">
            <div class="title_form">
                   <br><strong>Se connecter</strong> </div>
          
            <div class="inputs_form">
            <p class="message_erreur">  
            <?php if (isset($_GET['error'])) { ?>
     		<p class="error" style="color:red;text-align:center;"><?php echo $_GET['error']; ?></p>
     	<?php } ?>
            </p>
                <label>Nom d'utilisateur:</label>
                <input type="text" name="uname" >
                <label>Mot de passe :</label>
                <input type="password" name="password" id="password">
                <input type="submit" class="submit" name="log_in" value="Connexion">
            </div>
        </form>
    </div>
</div>
</body>
</html>