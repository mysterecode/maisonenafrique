<?php

session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php'; // Connect to your database

// Get the cta_link from the URL
$cta_link = $_GET['cta_link'] ?? null;

if ($cta_link) {
    // Fetch blog post data based on cta_link
    $query = "SELECT * FROM blog_posts WHERE cta_link = ?";
    $stmt = $connection->prepare($query);
    $stmt->bind_param("s", $cta_link);
    $stmt->execute();
    $result = $stmt->get_result();
    $post = $result->fetch_assoc();

if ($post):
?>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Comprendre l’évolution du marché immobilier en 2024 - MaisonenAfrique</title>
<meta name="description" content="Analyse des tendances du marché immobilier pour vous aider à prendre des décisions éclairées en 2024.">
<meta name="keywords" content="marché immobilier, tendances 2024, investissement immobilier, acheter maison, immobilier Afrique">
<meta property="og:title" content="Comprendre l’évolution du marché immobilier en 2024">
<meta property="og:description" content="Analyse des tendances du marché immobilier pour vous aider à prendre des décisions éclairées en 2024.">
<meta property="og:image" content="https://maisonenafrique.com<?php echo htmlspecialchars($post['image_url']); ?>">
<link rel="stylesheet" href="/assets/css/blog-post.css">
<?php 
$v_index = "index, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
</head>
<body>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 
?>
<main class="blog-content">
<div class="blog-header">
<div class="header-text">
<span class="main-nav"><a href="/blog">Maison en Afrique Blog</a></span>
<h2><?php echo htmlspecialchars($post['title']); ?></h2>
<p class="blog-date">Publié le <?php echo date("d F Y", strtotime($post['publish_date'])); ?></p>
</div>
<img src="<?php echo htmlspecialchars($post['image_url']); ?>" alt="Marché immobilier 2024" class="header-image">
</div>
<?php echo $post['content']; ?>
<div class="share-buttons">
<a href="https://www.facebook.com/sharer/sharer.php?u=<?php echo urlencode("https://maisonenafrique.com/blog/" . $cta_link); ?>" target="_blank" class="share-button facebook"><i class="fab fa-facebook-f"></i></a>
<a href="https://x.com/intent/tweet?url=<?php echo urlencode("https://maisonenafrique.com/blog/" . $cta_link); ?>" target="_blank" class="share-button twitter"><i class="fab fa-twitter"></i></a>
<a href="https://www.linkedin.com/shareArticle?mini=true&url=<?php echo urlencode("https://maisonenafrique.com/blog/" . $cta_link); ?>" target="_blank" class="share-button linkedin"><i class="fab fa-linkedin-in"></i></a>
<a href="mailto:?subject=Marché Immobilier 2024&body=<?php echo urlencode("https://maisonenafrique.com/blog/" . $cta_link); ?>" class="share-button email"><i class="fas fa-envelope"></i></a>
</div>
<aside class="related-posts">
<h3>Articles Connexes</h3>
<ul>
<?php 

// Fetch three latest articles for "Articles Connexes" section
$related_query = "SELECT title, cta_link FROM blog_posts WHERE cta_link != ? ORDER BY publish_date DESC LIMIT 3";
$related_stmt = $connection->prepare($related_query);
$related_stmt->bind_param("s", $cta_link);
$related_stmt->execute();
$related_result = $related_stmt->get_result();

while ($related_post = $related_result->fetch_assoc()) { ?>
<li><a href="<?php echo htmlspecialchars($related_post['cta_link']); ?>" class="related-link">
<?php echo htmlspecialchars($related_post['title']); ?>
</a></li>
<?php } ?>
</ul>
</aside>
</main>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>
<?php else: ?>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/blog-not-found.php'; ?>
<?php endif; ?>
<?php } else include $_SERVER['DOCUMENT_ROOT'] . '/includes/blog-not-found.php';
$connection->close();
?>