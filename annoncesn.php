<?php
session_start();
error_reporting(E_ALL);
ini_set('display_errors', 1);

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

if ($id > 0) {
    $sql = "SELECT url FROM listings WHERE id = ?";
    $stmt = $connection->prepare($sql);
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $stmt->bind_result($url);

    if ($stmt->fetch()) {
        $stmt->close();
        $redirectUrl = "https://www.maisonenafrique.com/annonce/" . htmlspecialchars($url);
        header("Location: $redirectUrl", true, 301); // Set to 301 status code
    } else {
        $redirectUrl = "https://www.maisonenafrique.com/annonce/aucune-annonce-trouvee";
        header("Location: $redirectUrl", true, 404); // Send 404 for not found
    }
} else {
    $redirectUrl = "https://www.maisonenafrique.com/annonce/aucune-annonce-trouvee";
    header("Location: $redirectUrl", true, 404); // Send 404 for no ID provided
}

exit;
?>
