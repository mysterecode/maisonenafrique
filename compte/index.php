<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
session_start();
setlocale(LC_TIME, 'fr_FR.UTF-8');

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

?>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel=icon href=/assets/icon/favicon.ico type=image/x-icon>
<link rel=apple-touch-icon sizes=180x180 href=/assets/icon/apple-touch-icon.png>
<link rel=icon type=image/png sizes=32x32 href=/assets/icon/favicon-32x32.png>
<link type="text/css" rel=stylesheet href="/assets/css/font/font.css">
<link type="text/css" rel=stylesheet href=/assets/css/font/fontawesome-6.2.1/css/all.css  media="print" onload="this.media='all'">
<link rel=stylesheet  type="text/css" href=/assets/css/login.css defer>
<link rel=stylesheet type="text/css" href=/assets/css/share.css defer>
<link type="text/css" rel=stylesheet href=/assets/css/comptev2.css>
<link rel=stylesheet type="text/css" href=/assets/css/loginv2.css>
<link type="text/css" rel=stylesheet href=/assets/css/proprety-cardv1.css>
<meta name="robots" content="noindex, nofollow">
<title>Mon Compte - Maison en Afrique</title>
<meta name="description" content="Gérez votre compte sur maison en afrique. Modifiez vos informations, consultez vos annonces, et plus encore.">
<!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-4DRBHBVTQ4"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-4DRBHBVTQ4');
</script>
</head>
<body>
<?php

function formatPriceWithCurrency($price, $countryCode) {
    // Define the currency symbol based on the country code
    $currencySymbols = [
        'mauritanie' => 'UM',  // Replace with the actual currency symbol for Mauritania
        'congo' => 'FCFA',      // Replace with the actual currency symbol for Congo
        'cameroun' => 'FCFA',   // Replace with the actual currency symbol for Cameroon
        'niger' => 'XOF',      // Replace with the actual currency symbol for Niger
        'mali' => 'XOF',       // Replace with the actual currency symbol for Mali
        'cotedivoire' => 'XOF', // Replace with the actual currency symbol for Côte d'Ivoire
        'senegal' => 'XOF',     // Replace with the actual currency symbol for Senegal
    ];

    $currencySymbol = $currencySymbols[$countryCode] ?? '';

    // Format the price with a space for every three digits
    $formattedPrice = number_format($price, 0, ',', ' ');

    return $formattedPrice . ' ' . $currencySymbol;
}

if (isset($_SESSION['user_id'])) {

$user_id = $_SESSION['user_id'];

$totalNotificationsQuery = "SELECT COUNT(*) as total_count FROM user_notifications WHERE (user_id = ? OR user_id IS NULL) AND status = 'unread'";
$paramsTotal = [$user_id];
$typesTotalString = 'i';

$stmtTotal = $connection->prepare($totalNotificationsQuery);
$stmtTotal->bind_param($typesTotalString, ...$paramsTotal);
$stmtTotal->execute();
$totalResult = $stmtTotal->get_result();
$totalNotifications = $totalResult->fetch_assoc()['total_count'];
$stmtTotal->close();

$favorisUnreadCount = $totalNotifications ?? 0;

?>
<div class="nav">
<div class="logo-c">
<a href="/" class="logo">
<div><img src="/assets/icon/compte-icon.png" alt="logo"></div>
<div>Maison en Afrique</div>
</a>
</div>
<div class=menu-toggle onclick="menuContainer()"><i class="fas fa-bars"></i></div>
<div class="menu-c" id="menu">
<div class="menu">
<ul>
<li><a href="?"<?php if(!isset($_GET['rel'])) echo ' class=active ' ?>><i class="fa-solid fa-tachometer-alt"></i> Tableau de Bord</a></li>
<li><a href="?rel=annonce"<?php if(isset($_GET['rel'])&&($_GET['rel']=='annonce')) echo ' class=active ' ?>><i class="fa-solid fa-house"></i>Mes Annonces</a></li>
<!--<li><a href="?rel=publicites"<?php if(isset($_GET['rel'])&&($_GET['rel']=='publicites')) echo ' class=active ' ?>><i class="fa-solid fa-ad"></i> Publicités</a></li>-->
<!--<li><a href="?rel=payment_history" <?php if(isset($_GET['rel']) && $_GET['rel'] == 'payment_history') echo 'class=active'; ?>><i class="fa-solid fa-receipt"></i> Historique de Paiement</a></li>-->
<li><a href="?rel=favoris"<?php if(isset($_GET['rel'])&&($_GET['rel']=='favoris')) echo ' class=active ' ?>><i class="fa-solid fa-star"></i> Favoris</a></li>
<li><a href="?rel=alertes&type=all"<?php if(isset($_GET['rel'])&&($_GET['rel']=='alertes')) echo ' class=active ' ?>><i class="fa-solid fa-bell"></i> Alertes
<?php if ($favorisUnreadCount > 0): ?>
<span class="h-a-badge" id=alerte-badge><?= $favorisUnreadCount; ?></span>
<?php endif; ?>
</a></li>
<li><a href="?rel=parametres"<?php if(isset($_GET['rel'])&&($_GET['rel']=='parametres')) echo ' class=active ' ?>><i class="fa-solid fa-gear"></i> Parametres</a></li>
</ul>
</div>
<div class="deconnexion-div"><button onclick="logout()"><i class="fa-solid fa-right-from-bracket"></i>Deconnexion</button></div>
</div>
</div>
<script>
function menuContainer(){var e=document.getElementById("menu");e.style.display="none"===e.style.display||""===e.style.display?"block":"none"}function confirmLogout(){window.confirm("\xcates-vous s\xfbr de vouloir vous d\xe9connecter ?")&&logout()}function logout(){var o=new XMLHttpRequest;o.open("POST","/api/login_signup.php",!0),o.setRequestHeader("Content-Type","application/x-www-form-urlencoded"),o.onreadystatechange=function(){o.readyState===XMLHttpRequest.DONE&&(200===o.status?window.location.href="/":alert("Une erreur s'est produite lors de la d\xe9connexion."))},o.send("logout=true")}
</script>
<div class="compte-container">
<div class="content" <?php if(isset($_GET['rel'])&&($_GET['rel']=='parametres')) echo ' style="margin:0" ' ?>>
<?php

$relValue = isset($_GET['rel']) ? $_GET['rel'] : '';

if (!isset($_GET['rel']) || empty($_GET['rel'])) { ?>

<?php include 'module/dashboard.php'  ?>
<?php
} elseif ($relValue === 'annonce'){ ?>
<?php include 'module/annonce.php'  ?>
<?php }elseif ($relValue === 'publicites'){ ?>
<?php include 'module/publicite.php'  ?>
<?php }elseif ($relValue === 'payment_history'){ ?>
<?php include 'module/payment_history.php'  ?>
<?php } elseif ($relValue === 'favoris') {?>
<?php include 'module/favoris.php'  ?>
<?php } elseif ($relValue === 'alertes') {?>
<?php include 'module/notification.php'  ?>
<?php } elseif ($relValue === 'parametres') {?>
<?php include 'module/account.php'  ?>
<?php } else{?>
<?php include 'module/dashboard.php'  ?>
<?php }?>
<?php
$user_id = $_SESSION['user_id'] ?? null;
$deletionDate = null;
$remainingDays = null;

if ($user_id) {
    $stmt = $connection->prepare("SELECT deletion_requested_at FROM users WHERE id = ?");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $stmt->bind_result($deletionDate);
    $stmt->fetch();
    $stmt->close();

    // Calculate remaining days if deletion is requested
    if ($deletionDate) {
        $deletionDateTime = new DateTime($deletionDate);
        $now = new DateTime();
        $interval = $now->diff($deletionDateTime->modify('+30 days'));
        $remainingDays = $interval->days;
    }
}
?>
<?php if ($remainingDays !== null && $remainingDays > 0): ?>
<div id="accdeletionPopup" class="accpopup-overlay">
<div class="accpopup-content">
<h3>Suppression de Compte en Cours</h3>
<p>Votre compte sera supprimé dans <strong><?= $remainingDays ?></strong> jour(s).</p>
<p>Souhaitez-vous annuler cette action ou vous déconnecter ?</p>
<div class="accpopup-buttons">
<button onclick="cancelDeletion()" class="acccancel-button">Annuler la Suppression</button>
<button onclick="logout()" class="acclogout-button">Déconnexion</button>
</div>
</div>
</div>
<script>
function cancelDeletion() {
    fetch('service/cancel_deletion.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ user_id: <?= json_encode($user_id) ?> })
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            window.location.reload();
        } else {
            alert('Erreur : ' + data.message);
        }
    });
}
</script>
<?php endif; ?>
<?php
$connection->close();
?>
</div>
</div>
<?php
} else {
// User is not connected
?>
<div class=login-container id=login-container style="display:flex">
<div class=login>
<div class=p-login>
<div class=lg-container id=lg-container>
<div class=login-titre><h2>Connexion</h2></div>
<div class=login-input>
<label for=login-email>Adresse Email :</label> <br>
<input type=email id=login-email placeholder=Email required> <br><br>
<label for=login-password>Mot de passe :</label><br>
<input type=password id=login-password placeholder="Mot de passe" required> <br>
<div class=f-passw><a href=/compte/mot-de-passe-oublie.php aria-label="mot de passe oublie" rel=nofollow>mot de passe oublié?</a></div><br>
<button class=login-btn id=log-in-btn onclick=loginUser()>Se connecter</button><br> <br>
<span class=connect-option>Envie de nous rejoindre ? <span class=blue id=create-account onclick=switchToSignup()>Créer un compte</span></span>
</div>
</div>
<div class=sp-container id=sp-container>
<div class=login-titre><h2>Inscription</h2></div>
<div class=login-input>
<label for=sign-up-mail>Adresse Email :</label> <br>
<input type=email id=sign-up-mail placeholder=Email required> <br><br>
<label for=sign-up-password>Mot de passe :</label><br>
<input type=password id=sign-up-password placeholder="Mot de passe" required> <br><br>
<label for=confirm-sign-up-password>Confirmer le Mot de passe :</label><br>
<input type=password id=confirm-sign-up-password placeholder="Mot de passe" required> <br><br>
<button class=login-btn id=sign-up-btn onclick=signupUser()>S'inscrire</button><br><br>
<span class=connect-option>Vous avez déjà un compte ? <span class=blue id=log-to-account onclick=switchToLogin()>Me connecter</span></span>
</div>
</div>
</div>
</div>
</div>
<script src="https://code.jquery.com/jquery-3.6.4.min.js" defer></script>
<script src="/assets/js/loginv2.js" defer></script>
<?php
}
?>
</body>
</html>