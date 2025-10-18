<!DOCTYPE html>
<html lang="fr">
<head>
<title>Paiement Annulé</title>
<?php
session_start();

$v_index = "noindex, nofollow";

include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
</head>
<body>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; ?>
<div class="cancel-container">
<div class="cancel-box">
<h1>Paiement Annulé</h1>
<p>Votre transaction a été annulée. Si cela est une erreur, vous pouvez réessayer ou contacter notre support pour obtenir de l'aide.</p>
<a href="/compte/?rel=annonce" class="btn-home">Retour à l'accueil</a>
</div>
</div>
<style>
body {
background-color: #f4f6f9;
color: #333;
margin: 0;
padding: 0;
display: flex;
flex-direction: column;
align-items: center;
}
.cancel-container {
text-align: center;
padding: 50px 20px;
max-width: 600px;
margin-top: 80px;
}
.cancel-box{
background-color: #ffffff;
padding: 30px;
border-radius: 8px;
box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
max-width: 500px;
width: calc(100% - 60px);
}
.cancel-container h1 {
color: #d9534f;
font-size: 2em;
margin-bottom: 20px;
}
.cancel-container p {
font-size: 1.1em;
line-height: 1.6;
margin-bottom: 30px;
color: #666;
}
.btn-home {
display: inline-block;
padding: 12px 25px;
font-size: 1em;
color: #fff;
background-color: #5bc0de;
border: none;
border-radius: 5px;
text-decoration: none;
transition: background-color 0.3s ease;
}
.btn-home:hover {
background-color: #31b0d5;
}
</style>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>