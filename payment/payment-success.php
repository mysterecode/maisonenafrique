<!DOCTYPE html>
<html lang="fr">
<head>
<title>Confirmation de Paiement</title>
<?php
$v_index = "noindex, nofollow";

session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
</head>
<body>
<?php
// Include header
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php';
?>
<div class="confirmation-container">
<div class="confirmation-box">
<h1>Merci pour votre paiement !</h1>
<p>Votre paiement a été effectué avec succès, et votre annonce a été promue avec succès en tant qu'annonce premium.</p>
<p>Vous pouvez consulter vos annonces ou revenir à la page d'accueil.</p>
<div class="button-group">
<a href="/compte/?rel=publicites" class="listings">Voir Mes Annonces</a>
<a href="/compte/" class="home">Accueil</a>
</div>
</div>
</div>
<style>
body {
background-color: #f4f6f9;
color: #333;
margin: 0;
padding: 0;
}
.confirmation-container {
margin-top:60px;
display: flex;
flex-direction: column;
justify-content: center;
align-items: center;
min-height: 80vh;
padding: 20px;
text-align: center;
}
.confirmation-box {
background-color: #ffffff;
padding: 30px;
border-radius: 8px;
box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
max-width: 500px;
width: calc(100% - 60px);
}
.confirmation-box h1 {
color: #4CAF50;
font-size: 2em;
margin-bottom: 20px;
}
.confirmation-box p {
font-size: 1.1em;
line-height: 1.6;
}
.button-group {
margin-top: 20px;
}
.button-group a {
text-decoration: none;
color: #fff;
padding: 10px 20px;
border-radius: 5px;
margin: 10px;
display: inline-block;
font-weight: bold;
transition: background-color 0.3s;
}
.button-group a.home {
background-color: #4CAF50;
}
.button-group a.home:hover {
background-color: #45a049;
}
.button-group a.listings {
background-color: #007bff;
}
.button-group a.listings:hover {
background-color: #0056b3;
}
</style>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php';
?>
</body>
</html>