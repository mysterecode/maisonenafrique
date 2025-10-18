<?php
// Include database connection
require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$data = json_decode(file_get_contents('php://input'), true);
$paymentId = $data['id'];
$newStatus = $data['status'];

// Fetch payment and listing details
$query = "SELECT p.listing_id, p.premium_plan_id, l.email, l.url
          FROM premium_listings p
          JOIN listings l ON p.listing_id = l.id
          WHERE p.id = ?";
$stmt = $connection->prepare($query);
$stmt->bind_param("i", $paymentId);
$stmt->execute();
$result = $stmt->get_result();
$payment = $result->fetch_assoc();

if ($payment) {
    $listingId = $payment['listing_id'];
    $listingUrl = $payment['url'];
    $premiumPlanId = $payment['premium_plan_id'];
    $userEmail = $payment['email'];

    // Fetch user_id from users table
    $userQuery = "SELECT id FROM users WHERE email = ?";
    $userStmt = $connection->prepare($userQuery);
    $userStmt->bind_param("s", $userEmail);
    $userStmt->execute();
    $userResult = $userStmt->get_result();
    $user = $userResult->fetch_assoc();
    $userId = $user['id'];

    if ($newStatus === 'verified') {
        // Fetch premium plan details for duration
        $planQuery = "SELECT duration_days FROM premium_plans WHERE id = ?";
        $planStmt = $connection->prepare($planQuery);
        $planStmt->bind_param("i", $premiumPlanId);
        $planStmt->execute();
        $planResult = $planStmt->get_result();
        $premiumPlan = $planResult->fetch_assoc();

        // Calculate start and end dates
        $startDate = date('Y-m-d H:i:s');
        $endDate = date('Y-m-d H:i:s', strtotime("+{$premiumPlan['duration_days']} days"));

        // Update payment and listing details
        $updatePaymentQuery = "UPDATE premium_listings SET payment_status = 'verified', start_date = ?, end_date = ? WHERE id = ?";
        $updateListingQuery = "UPDATE listings SET is_premium = ? WHERE id = ?";
        $stmt = $connection->prepare($updatePaymentQuery);
        $stmt->bind_param("ssi", $startDate, $endDate, $paymentId);
        $stmt->execute();

        $stmt = $connection->prepare($updateListingQuery);
        $stmt->bind_param("ii", $premiumPlanId, $listingId);
        $stmt->execute();

        // Send notification
        $message = "Votre paiement a été effectué avec succès. Merci pour votre achat.";
        $link = "/annonce/$listingUrl";
        $addNotification = "INSERT INTO user_notifications (user_id, type, message, link)
                            VALUES (?, 'Listing_Approved', ?, ?)";
        $stmt = $connection->prepare($addNotification);
        $stmt->bind_param("iss", $userId, $message, $link);
        $stmt->execute();

    } elseif ($newStatus === 'rejected') {
        $updatePaymentQuery = "UPDATE premium_listings SET payment_status = 'rejected', end_date = start_date WHERE id = ?";
        $stmt = $connection->prepare($updatePaymentQuery);
        $stmt->bind_param("i", $paymentId);
        $stmt->execute();

        // Send rejection notification
        $message = "Nous n'avons pas pu vérifier votre paiement. Si vous pensez qu'il s'agit d'une erreur, veuillez contacter contact@maisonenfrique.com.";
        $link = null;
        $addNotification = "INSERT INTO user_notifications (user_id, type, message, link)
                            VALUES (?, 'Listing_Rejected', ?, ?)";
        $stmt = $connection->prepare($addNotification);
        $stmt->bind_param("iss", $userId, $message, $link);
        $stmt->execute();
    }

    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => 'Invalid payment ID']);
}
?>