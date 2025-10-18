<?php

// Set session lifetime to 30 days (2592000 seconds)
ini_set('session.gc_maxlifetime', 2592000);
session_set_cookie_params(2592000);

session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Vérifier si l'utilisateur est déjà connecté
function isUserLoggedIn()
{
    return isset($_SESSION['user_id']);
}

// Fonctionnalité de déconnexion
function logoutUser()
{
    session_unset();
    session_destroy();
}

// Fonctionnalité de connexion
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['email']) && isset($_POST['password'])) {
    $email = $_POST['email'];
    $password = $_POST['password'];

    // Valider les informations de l'utilisateur
    if ($email == "" || $password == "") {
        echo "Veuillez entrer votre adresse e-mail et votre mot de passe.";
        exit;
    }

    // Valider les identifiants de connexion
    $sql = "SELECT * FROM users WHERE email = '$email'";
    $result = $connection->query($sql);

    if ($result->num_rows == 1) {
        $row = $result->fetch_assoc();
        $hashedPassword = $row['password'];

        // Vérifier le mot de passe saisi par rapport au mot de passe hashé stocké
        if (password_verify($password, $hashedPassword)) {
            // Connexion réussie
            // Définir l'ID de l'utilisateur dans la session pour maintenir la connexion de l'utilisateur
            $_SESSION['user_id'] = $row['id'];

            echo "Connexion réussie";
        } else {
            // Mot de passe invalide
            echo "Mot de passe incorrect";
        }
    } else {
        // Adresse e-mail invalide
        echo "Adresse e-mail incorrecte";
    }
}

// Fonctionnalité de déconnexion
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['logout'])) {
    logoutUser();
    echo "Déconnexion réussie";
}

// Fonctionnalité d'inscription
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['signup-email']) && isset($_POST['signup-password'])) {
    $email = $_POST['signup-email'];
    $password = $_POST['signup-password'];

    // Vérifier si l'e-mail existe déjà
    $sql = "SELECT * FROM users WHERE email = '$email'";
    $result = $connection->query($sql);

    if ($result->num_rows > 0) {
        // L'e-mail existe déjà
        echo "L'e-mail existe déjà";
    } else {
        // Hasher le mot de passe
        $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

        // Insérer le nouvel utilisateur dans la base de données
        $sql = "INSERT INTO users (email, password) VALUES ('$email', '$hashedPassword')";
        if ($connection->query($sql) === TRUE) {
            // Inscription réussie
            $_SESSION['user_id'] = mysqli_insert_id($connection);
            echo "Inscription réussie";
        } else {
            // Échec de l'inscription
            echo "Erreur : " . $sql . "<br>" . $connection->error;
        }
    }
}

// Fermer la connexion à la base de données
$connection->close();
?>
