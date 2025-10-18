<?php

session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$q = "SELECT * FROM blog_posts ORDER BY id DESC";
// Fetch blog posts
$query = $connection->prepare($q);
$query->execute(); 
$blogs_result = $query->get_result();

// Store similar listings in an array
while ($row = $blogs_result->fetch_assoc()) {
    $blogs[] = $row;
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Blog - MaisonenAfrique | Votre Guide Immobilier en Afrique</title>
<meta name="description" content="Découvrez nos articles et conseils sur l'achat, l'investissement, et les tendances du marché immobilier en Afrique.">
<meta name="keywords" content="immobilier Afrique, acheter maison, investir immobilier, marché immobilier">
<meta property="og:title" content="Blog - MaisonenAfrique">
<meta property="og:description" content="Les derniers conseils et analyses du marché immobilier africain.">
<meta property="og:image" content="https://maisonenafrique.com/blog-img/blog_default.jpeg">
<meta property="og:url" content="https://maisonenafrique.com/blog">
<link rel="stylesheet" href="/assets/css/blog.css">
<?php 
$v_index = "index, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
</head>
<body>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 
?>
<div class="blog-header">
<h2 class="blog-main-title">Bienvenue sur le Blog de MaisonenAfrique</h2>
<p class="blog-subtitle">Votre source de conseils, tendances et informations sur le marché immobilier en Afrique.</p>
</div>
<section class="blog-articles">
<?php foreach ($blogs as $blog): ?>
<article class="blog-card">
<img src="<?= htmlspecialchars($blog['image_url']) ?>" alt="<?= htmlspecialchars($blog['title']) ?>" class="blog-image">
<h4 class="blog-article-title"><?= htmlspecialchars($blog['title']) ?></h4>
<p class="blog-date">Publié le <?= date('d M Y', strtotime($blog['publish_date'])) ?></p>
<p class="blog-summary"><?= htmlspecialchars($blog['summary']) ?></p>
<a href="<?= htmlspecialchars($blog['cta_link']) ?>" class="blog-cta">Lire plus</a>
</article>
<?php endforeach; ?>
</section>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>