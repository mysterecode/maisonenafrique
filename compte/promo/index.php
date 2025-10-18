<?php
session_start();

require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

if (!isset($_SESSION['user_id'])) {
header('Location: /compte/');
exit();
}

if (!isset($_GET['boost_annonce']) || !filter_var($_GET['boost_annonce'], FILTER_VALIDATE_INT)) {
header('Location: /compte/');
exit();
}

$listing_id = (int)$_GET['boost_annonce'];
$user_id = $_SESSION['user_id'];

$query = "
SELECT l.*, li.image_url
FROM listings l
LEFT JOIN listing_images li ON l.id = li.listing_id AND li.image_order = 1
WHERE l.id = ?
AND l.email = (SELECT email FROM users WHERE id = ?)
";
$stmt = $connection->prepare($query);

$stmt->bind_param("ii", $listing_id, $user_id);

$stmt->execute();

$result = $stmt->get_result();
$listing = $result->fetch_assoc();

if (!$listing) {
header('Location: /compte/');
exit();
}

$plan = isset($_GET['plan']) ? $_GET['plan'] : '';

$stmt->close();
?>
<!DOCTYPE html>
<html lang="fr">
<head>
<title>Boostez votre visibilité immobilière</title>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="Faites passer votre annonce au niveau supérieur avec nos plans de promotion. Augmentez vos chances de vente ou de location rapidement.">
<?php
$v_index = "noindex, nofollow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<link rel=stylesheet type="text/css" href=/assets/css/promo.css>
</head>
<body>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php';
?>
<main>
<div class="plans-head-container">
<div class="boost-title">
<h1><i class="fa-solid fa-rocket"></i> Booster Votre Annonce</h1>
<p>Augmentez la visibilité de votre annonce pour attirer plus d'attention.</p>
</div>
<div class=listing-table-wrapper>
<div class="listing-table">
<div class="listing-table-header">
<div class="header-cell">Image</div>
<div class="header-cell">Adresse</div>
<div class="header-cell">Prix</div>
<div class="header-cell">Chambres</div>
<div class="header-cell">Salles de Bain</div>
<div class="header-cell">Type</div>
</div>
<div class="listing-row">
<div class="listing-cell">
<img src="<?php echo htmlspecialchars($listing['image_url']); ?>" alt="Listing Image" class="listing-image">
</div>
<div class="listing-cell"><?php echo htmlspecialchars($listing['adresse']); ?></div>
<div class="listing-cell"><?php echo htmlspecialchars(number_format($listing['prix'], 0, ',', ' ') . ' FCFA'); ?></div>
<div class="listing-cell"><?php echo htmlspecialchars($listing['chambre']); ?></div>
<div class="listing-cell"><?php echo htmlspecialchars($listing['sallebain']); ?></div>
<div class="listing-cell"><?php echo htmlspecialchars($listing['typeBien']); ?></div>
</div>
</div>
</div>
</div>
<div class="plans-container">
<div class="plan premium">
<div class="plan-header">
<i class="fa-solid fa-star"></i>
<h2>Plan Premium</h2>
</div>
<div class="plan-content">
<p><i class="fa-solid fa-check"></i> <strong>Durée :</strong> 2 jours</p>
<p><i class="fa-solid fa-check"></i> <strong>Prix :</strong> 5 000 XOF</p>
<p><i class="fa-solid fa-check"></i> <strong>Visibilité :</strong> Standard</p>
<p><i class="fa-solid fa-check"></i> <strong>Analyse :</strong> Vue d'ensemble des performances</p>
<p><i class="fa-solid fa-check"></i> <strong>Support :</strong> Email uniquement</p>
<p><i class="fa-solid fa-check"></i> <strong>Position :</strong> Bas dans les résultats</p>
</div>
<a href="/compte/service/handle_payment_request.php?listing_id=<?php echo htmlspecialchars($listing['id']); ?>&plan=Premium" class="action-button">Souscrire</a>
</div>
<div class="plan gold">
<div class="plan-header">
<i class="fa-solid fa-award"></i>
<h2>Plan Or</h2>
</div>
<div class="plan-content">
<p><i class="fa-solid fa-check"></i> <strong>Durée :</strong> 1 semaine</p>
<p><i class="fa-solid fa-check"></i> <strong>Prix :</strong> 15 000 XOF</p>
<p><i class="fa-solid fa-check"></i> <strong>Visibilité :</strong> Prioritaire</p>
<p><i class="fa-solid fa-check"></i> <strong>Analyse :</strong> Vue d'ensemble des performances</p>
<p><i class="fa-solid fa-check"></i> <strong>Support :</strong> Email uniquement</p>
<p><i class="fa-solid fa-check"></i> <strong>Position :</strong> Moyenne dans les résultats</p>
</div>
<a href="/compte/service/handle_payment_request.php?listing_id=<?php echo htmlspecialchars($listing['id']); ?>&plan=Gold" class="action-button">Souscrire</a>
</div>
<div class="plan platinum">
<div class="plan-header">
<i class="fa-solid fa-gem"></i>
<h2>Plan Platine</h2>
</div>
<div class="plan-content">
<p><i class="fa-solid fa-check"></i> <strong>Durée :</strong> 15 jours</p>
<p><i class="fa-solid fa-check"></i> <strong>Prix :</strong> 30 000 XOF</p>
<p><i class="fa-solid fa-check"></i> <strong>Visibilité :</strong> Haute priorité</p>
<p><i class="fa-solid fa-check"></i> <strong>Analyse :</strong> Vue d'ensemble des performances</p>
<p><i class="fa-solid fa-check"></i> <strong>Support :</strong> Email uniquement</p>
<p><i class="fa-solid fa-check"></i> <strong>Position :</strong> En haut des résultats</p>
</div>
<a href="/compte/service/handle_payment_request.php?listing_id=<?php echo htmlspecialchars($listing['id']); ?>&plan=Platinum" class="action-button">Souscrire</a>
</div>
<div class="plan diamond">
<div class="plan-header">
<i class="fa-solid fa-crown"></i>
<h2>Plan Diamant</h2>
</div>
<div class="plan-content">
<p><i class="fa-solid fa-check"></i> <strong>Durée :</strong> 30 jours</p>
<p><i class="fa-solid fa-check"></i> <strong>Prix :</strong> 60 000 XOF</p>
<p><i class="fa-solid fa-check"></i> <strong>Visibilité :</strong> Priorité maximale</p>
<p><i class="fa-solid fa-check"></i> <strong>Analyse :</strong> Vue d'ensemble des performances</p>
<p><i class="fa-solid fa-check"></i> <strong>Support :</strong> Email uniquement</p>
<p><i class="fa-solid fa-check"></i> <strong>Position :</strong> En première place des résultats</p>
</div>
<a href="/compte/service/handle_payment_request.php?listing_id=<?php echo htmlspecialchars($listing['id']); ?>&plan=Diamond" class="action-button">Souscrire</a>
</div>
</div>
<div class="contact-section">
<p>Vous avez un problème ? Contactez-nous par email</p>
<a href="mailto:contact@maisonenafrique.com?subject=Demande%20d%27information%20%20sur%20la%20%20publicit%C3%A9%20%20de%20%20l%27annonce%20%20n%C2%B0<?php echo htmlspecialchars($listing['id']); ?>" class="contact-button">Obtenir de l'aide</a>
</div>
</main>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>