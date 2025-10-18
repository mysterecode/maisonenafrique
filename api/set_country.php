<?php
// /php/set_country.php
session_start();

// Get the raw POST data
$rawData = file_get_contents("php://input");
$data = json_decode($rawData, true);

// Check if 'country' is set
if(isset($data['country'])) {
    // Sanitize the input
    $country = htmlspecialchars($data['country']);
    
    // Store in session
    $_SESSION['selected_country'] = $country;
    
    // Respond with success
    echo json_encode(['status' => 'success', 'country' => $country]);
} else {
    // Respond with error
    echo json_encode(['status' => 'error', 'message' => 'No country selected.']);
}
?>