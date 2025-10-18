<!DOCTYPE html>
<html lang="fr">
<head>
<title>Page Non Trouvée - Blog | MaisonenAfrique</title>
<meta name="description" content="Page introuvable : L'article de blog que vous recherchez n'existe pas ou a été supprimé. Retournez à la liste des articles pour explorer d'autres contenus sur MaisonenAfrique." />
<?php 
$v_index = "noindex, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
<link rel="stylesheet" href="/assets/css/blog-404.css">
</head>
<body>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 
?>
<main>
<div class="not-found-container">
<h1>404</h1>
<h2>Oups ! La page que vous cherchez est introuvable.</h2>
<p>Il semble que l'article de blog que vous recherchez n'existe pas ou a été supprimé.</p>
<a href="/blog" class="back-to-blog">Retourner à la liste des articles</a>
</div>
</main>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>