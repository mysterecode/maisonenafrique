<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Function to validate phone numbers (8 to 12 characters, spaces allowed, no specific indicatif required)
function validate_phone_number($phone) {
    // Remove spaces and special characters
    $phone = preg_replace('/\s+/', '', $phone);

    // Check if the phone number contains only digits and has a length between 8 and 12
    if (preg_match('/^\d{8,12}$/', $phone)) {
        return true; // Valid phone number
    } else {
        return false; // Invalid phone number
    }
}

// Sanitize email and phone inputs
function sanitize_input($data) {
    return htmlspecialchars(trim($data), ENT_QUOTES, 'UTF-8');
}

$propertyTypes = ['appartement', 'maison', 'villa', 'chambre', 'studio', 'penthouse', 'terrain', 'bureau', 'commerce', 'entrepot'];

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $service = isset($_POST['service']) ? sanitize_input($_POST['service']) : 'default_service';
    $email = sanitize_input($_POST['email']);
    $phone = sanitize_input($_POST['phone']);
    $whatsapp = isset($_POST['whatsapp']) ? sanitize_input($_POST['whatsapp']) : null;
    $property_type = sanitize_input($_POST['property-type']);
    $price_range = ($service === 'vente' || $service === 'location') ? sanitize_input($_POST['price-range']) : 0;
    $description = ($service === 'vente' || $service === 'location') ? sanitize_input($_POST['description']) : '';
    $consent = isset($_POST['consent']) ? 1 : 0;

    $consent_message = $consent ? 'The user has given consent to contact.' : 'The user did not give consent to contact.';

    $errors = [];

    // Validate email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Veuillez entrer une adresse e-mail valide.";
    }

    // Validate phone
    if (!validate_phone_number($phone)) {
        $errors[] = "Veuillez entrer un numéro de téléphone valide.";
    }

    // Validate WhatsApp
    if (!validate_phone_number($whatsapp)) {
        $errors[] = "Veuillez entrer un numéro WhatsApp valide.";
    }

    // Validate property type
    if (!in_array($property_type, $propertyTypes)) {
        $errors[] = "Veuillez sélectionner un type de bien valide.";
    }

    // Validate price range
    if (($service === 'vente' || $service === 'location') && empty($price_range)) {
        $errors[] = "Veuillez entrer une gamme de prix.";
    }

    // Validate description
    if (($service === 'vente' || $service === 'location') && empty($description)) {
        $errors[] = "Veuillez fournir une description de votre bien.";
    }

    // Validate consent
    if ($consent === 0) {
        $errors[] = "Vous devez donner votre consentement pour soumettre le formulaire.";
    }

    if (empty($errors)) {
        $sql = "INSERT INTO contact_form_submissions (email, phone, whatsapp, property_type, price_range, description, consent, service)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        $stmt = $connection->prepare($sql);
        $stmt->bind_param("ssssssis", $email, $phone, $whatsapp, $property_type, $price_range, $description, $consent, $service);

        if ($stmt->execute()) {
            echo json_encode(['status' => 'success', 'message' => "Demande envoyée avec succès !"]);
            include $_SERVER['DOCUMENT_ROOT'] . '/compte/service/contact-send-email.php';
        } else {
            echo json_encode(['status' => 'error', 'message' => "Erreur lors de la soumission : " . $stmt->error]);
        }

        $stmt->close();
    } else {
        echo json_encode(['status' => 'error', 'message' => $errors]);
    }
}
?>