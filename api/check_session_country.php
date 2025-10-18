<?php
// /php/check_session_country.php
session_start();

// Check if 'selected_country' is already set in the session
if (isset($_SESSION['selected_country'])) {
    // Respond with success and the country value
    echo json_encode(['sessionSet' => true, 'country' => $_SESSION['selected_country']]);
} else {
    // Respond with session not set
    echo json_encode(['sessionSet' => false]);
}
?>
