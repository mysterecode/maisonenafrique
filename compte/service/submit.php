<?php

// Enable error reporting and display errors
error_reporting(E_ALL);
ini_set('display_errors', 1);


function generateSEOUrl($connection, $id, $adresse, $ville, $pays, $typebien, $typeplan) {
    // Convert accents and special characters to their closest ASCII equivalent
    $adresse = iconv('UTF-8', 'ASCII//TRANSLIT', $adresse);
    $ville = iconv('UTF-8', 'ASCII//TRANSLIT', $ville);
    $pays = iconv('UTF-8', 'ASCII//TRANSLIT', $pays);

    // Remove the city name from the address if it is included
    $adresse = str_ireplace($ville, '', $adresse);

    // Remove any commas from the address
    $adresse = str_replace(',', '', $adresse);

    // Replace spaces with hyphens and convert to lowercase
    $adresse = strtolower(str_replace(' ', '-', trim($adresse)));
    $ville = strtolower(str_replace(' ', '-', $ville));
    $pays = strtolower(str_replace(' ', '-', $pays));

    // Use 'vente' for 'achat' typeplan, else use 'location'
    $action = $typeplan;

    $actionv = ($typeplan == 'vente') ? 'vendre' : 'louer';

    // Generate the base URL
    $base_url = "{$action}/{$typebien}-a-{$actionv}-{$adresse}-{$ville}-{$pays}";

    // Check if the base URL already exists in the database
    $sql = "SELECT COUNT(*) as count FROM listings WHERE url LIKE '$base_url%'";
    $result = $connection->query($sql);
    $row = $result->fetch_assoc();
    $count = $row['count'];

    // If the URL already exists, append a number to make it unique
    $url = $base_url;
    if ($count > 0) {
        $url .= '-' . ($count + 1);
    }

    // Append the listing ID to the URL
    $url .= '-' . $id;

    $url = strtolower($url);


    return $url;
}

// Check if the form is submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  // Retrieve form data
  // Sanitize email
$email = filter_input(INPUT_POST, 'email', FILTER_SANITIZE_EMAIL);
// Sanitize and trim address, description, and other text inputs
$adresse = htmlspecialchars(trim($_POST['adresse']));
$description = htmlspecialchars(trim($_POST['description']));

// Use a whitelist approach for dropdowns
$typebien = isset($_POST['typebien']) && in_array($_POST['typebien'], ['appartement', 'maison', 'villa', 'chambre', 'studio', 'penthouse','terrain' , 'bureau', 'commerce', 'entrepot']) ? $_POST['typebien'] : 'appartement';
$typeplan = isset($_POST['typeplan']) && in_array($_POST['typeplan'], ['location', 'vente']) ? $_POST['typeplan'] : 'location';
$typesejour = isset($_POST['typesejour']) && in_array($_POST['typesejour'], ['mensuel', 'journalier']) ? $_POST['typesejour'] : 'mensuel';

// Sanitize and validate numeric inputs
$superficie = isset($_POST['superficie']) ? (float) $_POST['superficie'] : 0; // Set default to 0 if not set
$price = isset($_POST['prix']) ? (float) $_POST['prix'] : 0;
$chambre = isset($_POST['chambre']) ? (int) $_POST['chambre'] : 0;
$sallebain = isset($_POST['sallebain']) ? (int) $_POST['sallebain'] : 0;

// Sanitize and validate location inputs
$pays = htmlspecialchars(trim($_POST['pays']));
$ville_id = filter_input(INPUT_POST, 'ville', FILTER_VALIDATE_INT); // Use integer validation

$image1 = $_FILES['image1']['name'];
$image2 = $_FILES['image2']['name'];
$image3 = $_FILES['image3']['name'];
$image4 = $_FILES['image4']['name'];
$image5 = $_FILES['image5']['name'];
$image6 = $_FILES['image6']['name'];
$image7 = $_FILES['image7']['name'];
$image8 = $_FILES['image8']['name'];
$image9 = $_FILES['image9']['name'];
$image10 = $_FILES['image10']['name'];
$image11 = $_FILES['image11']['name'];
$image12 = $_FILES['image12']['name'];
$image13 = $_FILES['image13']['name'];
$image14 = $_FILES['image14']['name'];
$image15 = $_FILES['image15']['name'];
$image16 = $_FILES['image16']['name'];
$image17 = $_FILES['image17']['name'];
$image18 = $_FILES['image18']['name'];
$image19 = $_FILES['image19']['name'];
$image20 = $_FILES['image20']['name'];

$telephone = htmlspecialchars(trim($_POST['telephone']));
$indicatif_whatsapp = htmlspecialchars(trim($_POST['indicatif_whatsapp']));
$whatsapp = htmlspecialchars(trim($_POST['whatsapp']));
$accepts_email = isset($_POST['accepts_email']) ? 1 : 0;
$furnished = isset($_POST['furnished']) ? 1 : 0;

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Prepare and execute the SQL query to retrieve the ville name
$sql = "SELECT * FROM ville WHERE id = ?";
$stmt = $connection->prepare($sql);
$stmt->bind_param("i", $ville_id);
$stmt->execute();

// Get the result
$result = $stmt->get_result();
$row = $result->fetch_assoc();

// Store the ville name in the $ville variable
$ville = $row['name'];
$villeDefaultLatitude = $row['latitude'];
$villeDefaultLongitude = $row['longitude'];
// Close the statement and result
$stmt->close();
$result->close();

// Define the default coordinates for Africa and each country
$africaCoords = ['lat' => 8.0, 'lng' => 16.0];
$countryCoords = [
    'senegal' => ['lat' => 14.4974, 'lng' => -14.4524],
    'congo' => ['lat' => -4.2634, 'lng' => 15.2429],
    'cameroun' => ['lat' => 3.848, 'lng' => 11.5021],
    'mauritanie' => ['lat' => 20.254, 'lng' => -10.555],
    'cotedivoire' => ['lat' => 7.539989, 'lng' => -5.54708],
    'mali' => ['lat' => 17.570692, 'lng' => -3.996166],
    'niger' => ['lat' => 17.607789, 'lng' => 8.081666],
];

$insertLocation = true;

// Prepare the SQL statement
$stmt = $connection->prepare("INSERT INTO listings (email, typeBien, adresse, description, prix, chambre, sallebain, typeplan, typesejour, pays, ville, telephone, indicatif_whatsapp, whatsapp,  superficie, meuble, ville_id, accepts_email) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");


if ($stmt === false) {
    die('Error in prepare statement: ' . $connection->error);
}

$url = generateSEOUrl($connection, $connection->insert_id, $adresse, $ville, $pays, $typebien, $typeplan);

$stmt->bind_param("ssssdiisssssssiiii", $email, $typebien, $adresse, $description, $price, $chambre, $sallebain, $typeplan, $typesejour, $pays, $ville, $telephone, $indicatif_whatsapp, $whatsapp, $superficie, $furnished, $ville_id, $accepts_email);

if ($stmt->execute()) {
echo "Annonce publiée avec succès.";

// Get the last inserted listing ID
$newProductId = $stmt->insert_id;

$url = generateSEOUrl($connection, $newProductId, $adresse, $ville, $pays, $typebien, $typeplan);

// Prepare the SQL statement to update the URL
$updateUrlStmt = $connection->prepare("UPDATE listings SET url = ? WHERE id = ?");
$updateUrlStmt->bind_param("si", $url, $newProductId);
$updateUrlStmt->execute();
$updateUrlStmt->close();

// Prepare the SQL statement for inserting into listing_images
$stmtImages = $connection->prepare("INSERT INTO listing_images (listing_id, image_order, image_url) VALUES (?, ?, ?)");

// Get the current month and last two digits of the year
$monthYear = date('m-y'); // Format as MM-YY (e.g., "11-24")

// Set the target directory path
$targetDir = "/images/$monthYear/";

// Check if the directory exists; if not, create it
if (!is_dir($targetDir)) {
    mkdir($targetDir, 0755, true); // 0755 is the permission, and 'true' allows recursive creation
}

$absoluteImageDir = $_SERVER['DOCUMENT_ROOT'] . $targetDir;

// Loop through the images and insert into listing_images
for ($i = 1; $i <= 20; $i++) {
    $imageName = ${"image" . $i};

    if (!empty($imageName)) {
        // Define the new image name
        $newName = "image_id_" . $newProductId . "_country_" . $pays ."_n_" . $i;

        // Upload the image to a directory (adjust the directory path as needed)
        $targetFile = $absoluteImageDir . basename($newName);
        $imagedir = $targetDir . $newName;

        // Move the uploaded file to the target directory
        if (move_uploaded_file($_FILES['image' . $i]['tmp_name'], $targetFile)) {
            // Bind the parameters for listing_images insertion
            $stmtImages->bind_param("iis", $newProductId, $i, $imagedir);

            // Execute the statement for listing_images insertion
            $stmtImages->execute();
        }
    }
}

// Close the statement for listing_images insertion
$stmtImages->close();

if (!empty($_POST['equipments'])) {
    $equipmentStmt = $connection->prepare("INSERT INTO listing_equipments (listing_id, equipment_id) VALUES (?, ?)");

    foreach ($_POST['equipments'] as $equipment_id) {
        $equipmentStmt->bind_param("ii", $newProductId, $equipment_id); // Bind as integers
        $equipmentStmt->execute();
    }
    $equipmentStmt->close();
}

// Securely handle location data
if (!empty($_POST['latitude']) && !empty($_POST['longitude'])) {
    $latitude = filter_var($_POST['latitude'], FILTER_VALIDATE_FLOAT);
    $longitude = filter_var($_POST['longitude'], FILTER_VALIDATE_FLOAT);

    if ($latitude == $africaCoords['lat'] && $longitude == $africaCoords['lng']) {
        $insertLocation = false;
    }

    // Check country default coordinates based on the submitted country ($pays)
    if (array_key_exists(strtolower($pays), $countryCoords)) {
        $countryLat = $countryCoords[strtolower($pays)]['lat'];
        $countryLng = $countryCoords[strtolower($pays)]['lng'];
        if ($latitude == $countryLat && $longitude == $countryLng) {
            $insertLocation = false;
        }
    }

    // Check city (ville) default coordinates
    if ($latitude == $villeDefaultLatitude && $longitude == $villeDefaultLongitude) {
        $insertLocation = false;
    }

    if ($insertLocation) {

        $locationStmt = $connection->prepare("INSERT INTO listing_locations (listing_id, latitude, longitude) VALUES (?, ?, ?)");
        $locationStmt->bind_param("idd", $newProductId, $latitude, $longitude); // Bind as integer (listing_id) and double (latitude, longitude)
        $locationStmt->execute();
        $locationStmt->close();

    }
}

} else {
    echo "Error: " . $stmt->error;
}

// Close the statement and connection
$stmt->close();
$connection->close();

} else {
// Redirect to the form page if accessed directly without submission
header("Location: /");
exit();
}
?>