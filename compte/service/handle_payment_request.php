<?php
session_start();

$user_id = $_SESSION['user_id'];


// Check if user is logged in
if (!isset($_SESSION['user_id'])) {
    http_response_code(403);
    echo "Vous devez être connecté pour soumettre une demande.";
    exit();
}

function post($url, $data = [], $header = [])
{
    $strPostField = http_build_query($data);

    $ch = curl_init($url);
    curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");
    curl_setopt($ch, CURLOPT_POSTFIELDS, $strPostField);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, 0);
    curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 0);
    curl_setopt($ch, CURLOPT_HTTPHEADER, array_merge($header, [
        'Content-Type: application/x-www-form-urlencoded;charset=utf-8',
        'Content-Length: ' . mb_strlen($strPostField)
    ]));

    return curl_exec($ch);
}

if ($_SERVER['REQUEST_METHOD'] === 'GET') {

require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$listing_id = (int)$_GET['listing_id'];
$plan = mysqli_real_escape_string($connection, $_GET['plan']);
$name = mysqli_real_escape_string($connection, $_GET['name']);

// Step 1: Verify Ownership
// Check user's email
$user_email_query = "SELECT email FROM users WHERE id = ?";
$stmt = $connection->prepare($user_email_query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$stmt->bind_result($user_email);
$stmt->fetch();
$stmt->close();

// Check listing's email
$listing_email_query = "SELECT email FROM listings WHERE id = ?";
$stmt = $connection->prepare($listing_email_query);
$stmt->bind_param("i", $listing_id);
$stmt->execute();
$stmt->bind_result($listing_email);
$stmt->fetch();
$stmt->close();

if ($user_email !== $listing_email) {
    http_response_code(403);
    echo "Vous n'êtes pas autorisé à soumettre une demande pour cette annonce.";
    exit();
}

// Step 3: Define Premium Plan and Price
$transaction_number = "TXN_" . $listing_id . "_" . rand(100000000, 999999999);
$premium_plan_id = 0;
$price = 0;

switch ($plan) {
    case "Premium":
        $premium_plan_id = 1;
        $price = 5000;
    break;

    case "Gold":
        $premium_plan_id = 2;
        $price = 15000;
    break;

    case "Platinum":
        $premium_plan_id = 3;
        $price = 30000;
    break;

    case "Diamond":
        $premium_plan_id = 4;
        $price = 60000;
    break;

    default:
        http_response_code(400);
        echo "Plan non valide.";
        exit();
}

$currentDate = date('Y-m-d H:i:s');

// Step 4: Insert into `premium_listings`
$query = "INSERT INTO premium_listings (listing_id, premium_plan_id, start_date, end_date, amount_paid, payment_status, transaction_number)
              VALUES (?, ?, ?, NULL, $price, 'pending', ?)";
$stmt = $connection->prepare($query);
$stmt->bind_param("iiss", $listing_id, $premium_plan_id, $currentDate, $transaction_number);

if ($stmt->execute()) {

    $api_key = "c85355bd94758f831bd57925a753b8b4e41c4bd47facc0db236dcb0496de5d32";

    $api_secret = "ec0c621df87e4a276371742ed8ec80e526028fd7e71b63f46a406a9b6d1b6191";

    // Step 5: Initiate Payment with PayTech API
    $postFields = array(
        "item_name"    => "Boost " . $plan . " pour l'annonce " . $listing_id,
        "item_price"   => $price,
        "currency"     => "XOF",
        "ref_command"  => $transaction_number,
        "command_name" => "Boost " . $plan,
        "env" => "prod",
        "success_url"  => "https://www.maisonenafrique.com/payment/payment-success.php",
        "ipn_url"      => "https://www.maisonenafrique.com/payment/ipn.php",
        "cancel_url"   => "https://www.maisonenafrique.com/payment/payment-cancel.php",
        "custom_field" => json_encode(["listing_id" => $listing_id, "user_id" => $user_id])
    );

    $response = post('https://paytech.sn/api/payment/request-payment', $postFields, [
        "API_KEY: " . $api_key,
        "API_SECRET: " . $api_secret
    ]);

    $result = json_decode($response, true);

    if ($result['success'] == 1) {
        echo "Demande soumise avec succès. Redirection vers la page de paiement...";
        header("Location: " . $result['redirect_url']);
        exit();
    } else {
        http_response_code(500);
        // echo "Erreur lors de la demande de paiement.";
        echo "Les services de paiement sont actuellement en cours d'activation. Veuillez réessayer ultérieurement";
    }

} else {
    http_response_code(500);
    echo "Erreur lors de la soumission de la demande dans premium_listings.";
}

$stmt->close();

}
?>