<?php

function get($name) {
    return !empty($_POST[$name]) ? $_POST[$name] : '';
}

// Fetch IPN parameters
$type_event = get('type_event');
$ref_command = get('ref_command');  // Use this to identify the premium listing transaction
$api_key_sha256 = get('api_key_sha256');
$api_secret_sha256 = get('api_secret_sha256');

// Verify source with API key and secret
$my_api_key = "c85355bd94758f831bd57925a753b8b4e41c4bd47facc0db236dcb0496de5d32";
$my_api_secret = "ec0c621df87e4a276371742ed8ec80e526028fd7e71b63f46a406a9b6d1b6191";

if (hash('sha256', $my_api_secret) === $api_secret_sha256 && hash('sha256', $my_api_key) === $api_key_sha256) {

    require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

    // Fetch premium listing details using ref_command (transaction number)
    $premiumListingQuery = "SELECT * FROM premium_listings WHERE transaction_number = ?";
    $stmt = $connection->prepare($premiumListingQuery);
    $stmt->bind_param("s", $ref_command);
    $stmt->execute();
    $premiumListingResult = $stmt->get_result();
    $premiumListing = $premiumListingResult->fetch_assoc();

    if ($premiumListing) {
        $listing_id = $premiumListing['listing_id'];
        $premium_plan_id = $premiumListing['premium_plan_id'];
        $payment_id = $premiumListing['id'];

        // Fetch listing details to get user email
        $listingQuery = "SELECT email, is_premium FROM listings WHERE id = ?";
        $stmt = $connection->prepare($listingQuery);
        $stmt->bind_param("i", $listing_id);
        $stmt->execute();
        $listingResult = $stmt->get_result();
        $listing = $listingResult->fetch_assoc();
        $userEmail = $listing['email'];

        // Fetch user ID based on email from listings table
        $userQuery = "SELECT id FROM users WHERE email = ?";
        $stmt = $connection->prepare($userQuery);
        $stmt->bind_param("s", $userEmail);
        $stmt->execute();
        $userResult = $stmt->get_result();
        $user = $userResult->fetch_assoc();
        $user_id = $user['id'];

        if ($type_event === 'sale_complete') {
            // Retrieve the premium plan duration
            $planQuery = "SELECT duration_days FROM premium_plans WHERE id = ?";
            $stmt = $connection->prepare($planQuery);
            $stmt->bind_param("i", $premium_plan_id);
            $stmt->execute();
            $planResult = $stmt->get_result();
            $premiumPlan = $planResult->fetch_assoc();
            $duration_days = $premiumPlan['duration_days'];

            // Calculate start and end dates
            $startDate = date('Y-m-d H:i:s');
            $endDate = date('Y-m-d H:i:s', strtotime("+{$duration_days} days"));

            // Update premium_listings table with verified status
            $updatePaymentQuery = "UPDATE premium_listings SET payment_status = 'verified', start_date = ?, end_date = ? WHERE id = ?";
            $stmt = $connection->prepare($updatePaymentQuery);
            $stmt->bind_param("ssi", $startDate, $endDate, $payment_id);
            $stmt->execute();

            // Update listings table to mark as premium
            $updateListingQuery = "UPDATE listings SET is_premium = ? WHERE id = ?";
            $stmt = $connection->prepare($updateListingQuery);
            $stmt->bind_param("ii", $premium_plan_id, $listing_id);
            $stmt->execute();

            // Send success notification
            $listingUrl = "compte/?rel=annonce";
            $message = "Votre paiement a été effectué avec succès. Merci pour votre achat.";
            $link = "/$listingUrl";
            $addNotification = "INSERT INTO user_notifications (user_id, type, message, link) VALUES (?, 'Listing_Approved', ?, ?)";
            $stmt = $connection->prepare($addNotification);
            $stmt->bind_param("iss", $user_id, $message, $link);
            $stmt->execute();

        } elseif ($type_event === 'sale_canceled') {
            // Update payment status to 'rejected'
            $updatePaymentQuery = "UPDATE premium_listings SET payment_status = 'rejected', end_date = start_date WHERE id = ?";
            $stmt = $connection->prepare($updatePaymentQuery);
            $stmt->bind_param("i", $payment_id);
            $stmt->execute();

            // Send rejection notification
            $message = "Nous n'avons pas pu vérifier votre paiement. Si vous pensez qu'il s'agit d'une erreur, veuillez contacter contact@maisonenafrique.com.";
            $addNotification = "INSERT INTO user_notifications (user_id, type, message) VALUES (?, 'Listing_Rejected', ?)";
            $stmt = $connection->prepare($addNotification);
            $stmt->bind_param("is", $user_id, $message);
            $stmt->execute();
        }
    } else {
        // Transaction not found
        http_response_code(404);
        echo "Transaction introuvable.";
    }
} else {
    // Invalid request source
    http_response_code(403);
    echo "Requête non autorisée.";
}
?>