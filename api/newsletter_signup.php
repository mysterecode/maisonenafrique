<?php
// Include your database connection file
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php'; 

header("Content-Type: application/json");

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Capture and sanitize email input
    $email = filter_var(trim($_POST["email"]), FILTER_VALIDATE_EMAIL);

    // Verify email is valid
    if (!$email) {
        echo json_encode(["success" => false, "message" => "Adresse e-mail invalide."]);
        exit;
    }

    // Prepare the SQL insert statement
    $stmt = $connection->prepare("INSERT INTO newsletter_subscriptions (email) VALUES (?)");
    $stmt->bind_param("s", $email);

    try {
        // Execute the statement
        $stmt->execute();
        echo json_encode(["success" => true]);
    } catch (mysqli_sql_exception $e) {
        // Handle duplicate entry error
        if ($connection->errno == 1062) {
            echo json_encode(["success" => false, "message" => "Cet email est déjà inscrit."]);
        } else {
            echo json_encode(["success" => false, "message" => "Erreur lors de l'inscription."]);
        }
    } finally {
        $stmt->close();
        $connection->close();
    }
} else {
    echo json_encode(["success" => false, "message" => "Requête non valide."]);
}
?>
