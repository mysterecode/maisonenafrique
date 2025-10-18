<?php
session_start();
require $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$response = ['success' => false, 'message' => ''];

$user_id = $_SESSION['user_id'] ?? null;

if ($user_id && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $updates = [];
    $types = '';
    $values = [];

    // Check each field and only add it to the update query if it's not empty
    if (!empty($_POST['full_name'])) {
        $updates[] = "full_name = ?";
        $types .= 's';
        $values[] = $_POST['full_name'];
    }
    if (!empty($_POST['phone_number'])) {
        $updates[] = "phone_number = ?";
        $types .= 's';
        $values[] = $_POST['phone_number'];
    }
    if (!empty($_POST['address'])) {
        $updates[] = "address = ?";
        $types .= 's';
        $values[] = $_POST['address'];
    }

    if (!empty($_FILES['profile_picture']['name'])) {
        $user_id = $_SESSION['user_id']; // Assuming you have the user ID stored in the session
        $targetDir = __DIR__ . '/../avatar/'; // Path to "compte/avatar"
        if (!is_dir($targetDir)) {
            mkdir($targetDir, 0755, true); // Create the "avatar" directory if it doesn't exist
        }

        // Generate a new filename: img + user_id + _ + random number
        $randomNumber = rand(1000, 9999); // Random 4-digit number
        $fileType = pathinfo($_FILES['profile_picture']['name'], PATHINFO_EXTENSION); // Get original file extension
        $fileName = "img{$user_id}_{$randomNumber}." . $fileType;
        $targetFilePath = $targetDir . $fileName;

        // Check file type and move file
        $allowedTypes = ['jpg', 'jpeg', 'png'];
        if (in_array($fileType, $allowedTypes)) {
            if (move_uploaded_file($_FILES['profile_picture']['tmp_name'], $targetFilePath)) {
                $updates[] = "profile_picture = ?";
                $types .= 's';
                // Save the relative path for the image in the database
                $values[] = "/compte/avatar/" . $fileName;
            } else {
                $response['message'] = 'Erreur lors de l\'upload de la photo.';
                echo json_encode($response);
                exit;
            }
        } else {
            $response['message'] = 'Type de fichier non pris en charge.';
            echo json_encode($response);
            exit;
        }
    }

    if ($updates) {
        $query = "UPDATE users SET " . implode(', ', $updates) . " WHERE id = ?";
        $types .= 'i';
        $values[] = $user_id;

        $stmt = $connection->prepare($query);
        $stmt->bind_param($types, ...$values);

        if ($stmt->execute()) {
            $response['success'] = true;
            $response['message'] = 'Profil mis à jour avec succès.';
        } else {
            $response['message'] = 'Erreur lors de la mise à jour du profil.';
        }
    } else {
        $response['message'] = 'Aucun champ n\'a été modifié.';
    }
} else {
    $response['message'] = 'Utilisateur non identifié ou requête invalide.';
}

echo json_encode($response);
?>