<?php

session_start();

require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$v_index = "index, follow";

$countries = [
    'mr' => 'mauritanie',
    'sn' => 'senegal',
    'cd' => 'congo',
    'ml' => 'mali',
    'ne' => 'niger',
    'ci' => "cotedivoire",
    'cm' => 'cameroun'
];

$search = isset($_GET['search']) ? $_GET['search'] : '';
$pays = isset($_SESSION['selected_country']) ? (isset($countries[$_SESSION['selected_country']]) ? $countries[$_SESSION['selected_country']] : '') : '';
$typedebien = isset($_GET['typedebien']) ? $_GET['typedebien'] : '';
$typeplan = isset($_GET['typeplan']) ? $_GET['typeplan'] : '';
$typesejour = isset($_GET['typesejour']) ? $_GET['typesejour'] : '';
$prixmin = isset($_GET['prixmin']) ? $_GET['prixmin'] : '';
$prixmax = isset($_GET['prixmax']) ? $_GET['prixmax'] : '';
$chambre = isset($_GET['chambre']) ? $_GET['chambre'] : '';
$salledebain = isset($_GET['salledebain']) ? $_GET['salledebain'] : '';
$superficieMin = isset($_GET['superficieMin']) ? intval($_GET['superficieMin']) : '';
$superficieMax = isset($_GET['superficieMax']) ? intval($_GET['superficieMax']) : '';
$equipements = isset($_GET['equipements']) ? $_GET['equipements'] : '';

// Default values
$title = "Annonces immobilières en Afrique - Maison en Afrique";
$description = "Trouvez votre maison idéale en Afrique, qu'il s'agisse d'une villa, d'un appartement, d'un terrain ou d'un bien commercial. Notre large sélection d'annonces couvre tout le continent.";

// Function to format price with currency
function formatPriceWithCurrency($price, $countryCode) {
    // Define the currency symbol based on the country code
    $currencySymbols = [
        'mauritanie' => 'UM',  // Replace with the actual currency symbol for Mauritania
        'congo' => 'FCFA',      // Replace with the actual currency symbol for Congo
        'cameroun' => 'FCFA',   // Replace with the actual currency symbol for Cameroon
        'niger' => 'XOF',      // Replace with the actual currency symbol for Niger
        'mali' => 'XOF',       // Replace with the actual currency symbol for Mali
        'cotedivoire' => 'XOF', // Replace with the actual currency symbol for Côte d'Ivoire
        'senegal' => 'XOF',     // Replace with the actual currency symbol for Senegal
    ];

    $currencySymbol = $currencySymbols[$countryCode] ?? '';

    // Format the price with a space for every three digits
    $formattedPrice = number_format($price, 0, ',', ' ');

    return $formattedPrice . ' ' . $currencySymbol;
}

// Generate dynamic title and description based on parameters
if ($pays && $typeplan) {

    $m_typedebien = $m_typeplan = $m_salledebain = $m_chambre = $m_prixmin = $m_prixmax = "";

    $title = "Toutes les propriétés à ";

    $m_typedebien = "propriétés";

    // Check if typedebien is empty
    if (!empty($typedebien)) {
        $title = ucfirst($typedebien) . "s à ";
        $m_typedebien = ucfirst($typedebien) . "s";
    }

    // Adjust typeplan based on "Acheter" or "Louer"
    if ($typeplan === "Acheter") {
        $title .= "vendre ";
        $m_typeplan = "Vente";

    } elseif ($typeplan === "Louer") {
        $title .= "louer ";
        $m_typeplan = "Location";
    }

    // $title .=  ucfirst($ville);

    if ($chambre && $chambre !== "Tout") {
        $title .= " avec $chambre chambre" . ($chambre > 1 ? "s" : "");
        $m_chambre = "avec $chambre chambre". ($chambre > 1 ? "s" : "");
    }

    if ($salledebain && $salledebain !== "Tout") {
        if ($chambre) {
            $title .= ", ";

        $m_salledebain = "et $salledebain salle de bain" . ($salledebain > 1 ? "s" : "") . " de bain";
        }
        $title .= " $salledebain salle de bain" . ($salledebain > 1 ? "s" : "") . " de bain";
    }

    if ($prixmin) {
        $title .= " à partir " . formatPriceWithCurrency($prixmin, $pays);
        $m_prixmin = " dès " . formatPriceWithCurrency($prixmin, $pays);
    }

    if ($prixmin && $prixmax) {
        $title .= " Jusqu'à " . formatPriceWithCurrency($prixmax, $pays);
        $m_prixmax =  " Jusqu'à " . formatPriceWithCurrency($prixmax, $pays);
    }

    $description = "Découvrez des $m_typedebien $m_chambre et $m_salledebain à $m_prixmin. $m_typeplan abordable pour votre vie urbaine. Trouvez votre chez-vous idéal dans cette ville dynamique dès maintenant!";
}


// Pagination
$page = isset($_GET['page']) ? max(1, intval($_GET['page'])) : 1;
$perPage = 16;
$offset = ($page - 1) * $perPage;

if(isset($_GET['page'])) $v_index = "noindex, follow";

$sql = "
    SELECT listings.*, listing_images.image_url
    FROM listings
    LEFT JOIN listing_images ON listings.id = listing_images.listing_id AND listing_images.image_order = 1
";

// Query to get the minimum and maximum price from listings
$priceQuery = "SELECT MIN(prix) AS minPrice, MAX(prix) AS maxPrice FROM listings";

$url="?";
// Initialize an array to store filter conditions
$conditions = array();


if ($search) {
    $search = str_replace([',', '-', "'"], ' ', $search);

    // Split the search string into an array of keywords
    $keywords = explode(' ', $search);

    // Create an array to store individual LIKE conditions for each keyword
    $likeConditions = [];

    // Iterate through the keywords and create LIKE conditions
    foreach ($keywords as $keyword) {
        $likeConditions[] = "(adresse LIKE '%$keyword%' OR ville LIKE '%$keyword%' OR pays LIKE '%$keyword%')";
    }

    // Combine the LIKE conditions with OR
    $conditions[] = '(' . implode(' AND ', $likeConditions) . ')';

    $url .= "search=$search&";
}

if ($pays) {
    $conditions[] = "pays = '$pays'";
}


if ($typedebien) {
    // Check if typedebien contains multiple values
    if (strpos($typedebien, '_') !== false) {
        // If multiple values, split them and create an IN condition
        $typedebienValues = explode('_', $typedebien);
        $typedebienConditions = array_map(function ($value) {
            return $value == 'autre' ? "typeBien = 'propriete'" : "typeBien = '$value'";
        }, $typedebienValues);
        $conditions[] = '(' . implode(' OR ', $typedebienConditions) . ')';
    } elseif ($typedebien == "autre") {
        $conditions[] = "typeBien = 'propriete'";
    } else {
        $conditions[] = "typeBien = '$typedebien'";
    }

    $url .= "typedebien=$typedebien&";
}

if ($typeplan) {
    ($typeplan == "Acheter") ? $plan = "vente" : $plan = "location";
    $conditions[] = "typeplan = '$plan'";

    $url .= "typeplan=$typeplan&";
}

if($typesejour){
    $conditions[] = "typesejour = '$typesejour'";

    $url .= "typesejour=$typesejour&";
}


if ($prixmin&& $prixmax) {
    $conditions[] = "prix BETWEEN $prixmin AND $prixmax";
    $url .= "prixmin=$prixmin&prixmax=$prixmax&";
} elseif ($prixmin) {
    $conditions[] = "prix >= $prixmin";
    $url .= "prixmin=$prixmin&";
} elseif ($prixmax) {
    $conditions[] = "prix <= $prixmax";
    $url .= "prixmax=$prixmax&";
}


if ($chambre && $chambre !== 'Tout') {
    $conditions[] = "chambre = $chambre";
    $url .= "chambre=$chambre&";
}

if ($salledebain && $salledebain !== 'Tout') {
    $conditions[] = "sallebain = $salledebain";
    $url .= "salledebain=$salledebain&";

}

// **Superficie Filter**
if ($superficieMin && $superficieMax) {
    $conditions[] = "superficie BETWEEN $superficieMin AND $superficieMax";
    $url .= "superficieMin=$superficieMin&superficieMax=$superficieMax&";
} elseif ($superficieMin) {
    $conditions[] = "superficie >= $superficieMin";
    $url .= "superficieMin=$superficieMin&";
} elseif ($superficieMax) {
    $conditions[] = "superficie <= $superficieMax";
    $url .= "superficieMax=$superficieMax&";
}

// Equipements filter
if ($equipements) {
    // Split the equipements into an array
    $equipementsArray = explode('_', $equipements);

    // Prepare the equipment conditions
    $equipmentConditions = [];
    foreach ($equipementsArray as $equipement) {
        $equipmentConditions[] = "equipments.name = '$equipement'";
    }

    // Combine the equipment conditions using OR
    $equipmentFilter = '(' . implode(' AND ', $equipmentConditions) . ')';

    // Add the condition for filtering by equipment
    $conditions[] = "EXISTS (
        SELECT 1
        FROM listing_equipments
        JOIN equipments ON listing_equipments.equipment_id = equipments.id
        WHERE listing_equipments.listing_id = listings.id
        AND $equipmentFilter
    )";

    $url .= "equipements=$equipements&";
}

$conditions[] = "statut = 'online'";

// Check if any conditions are present
if (!empty($conditions)) {
    $priceQuery .= " WHERE " . implode(' AND ', $conditions);
    // Add WHERE clause if conditions are present
    $sql .= " WHERE " . implode(' AND ', $conditions);
}

$priceQuery = rtrim($priceQuery, " AND ");

// Remove trailing "AND" if filters are present
$sql = rtrim($sql, " AND ");

$countSql = "SELECT COUNT(*) AS total FROM ($sql) AS countTable";
$countResult = $connection->query($countSql);
$totalCount = $countResult->fetch_assoc()['total'];

// Sorting logic
$sortOption = isset($_GET['sort']) ? $_GET['sort'] : 'default';

switch ($sortOption) {
    case 'recent':
        $sql .= " ORDER BY is_premium DESC, id DESC"; // Assuming date_creation is the field for the creation date
        break;
    case 'price-asc':
        $sql .= " ORDER BY is_premium DESC, prix ASC";
        break;
    case 'price-desc':
        $sql .= " ORDER BY is_premium DESC, prix DESC";
        break;
    case 'area-asc':
        $sql .= " ORDER BY is_premium DESC, superficie ASC";
        break;
    case 'area-desc':
        $sql .= " ORDER BY is_premium DESC, superficie DESC";
        break;
    default:
        // Default sort: premium listings first, followed by top-performing, then recent listings
        $sql .= " ORDER BY is_premium DESC, FIELD(listings.id, ";

        // Get the top 10 most performing listings in the last month
        $analyticsSql = "
            SELECT listing_id
            FROM listing_analytics
            WHERE interaction_type = 'view'
            AND view_date >= (CURDATE() - INTERVAL 1 MONTH)
            GROUP BY listing_id
            ORDER BY COUNT(*) DESC
            LIMIT 10
        ";

        $analyticsResult = $connection->query($analyticsSql);
        $topPerformingListings = [];
        while ($analyticsRow = $analyticsResult->fetch_assoc()) {
            $topPerformingListings[] = $analyticsRow['listing_id'];
        }

        if (!empty($topPerformingListings)) {
            // Add the top-performing listing IDs to the SQL query
            $sql .= implode(', ', $topPerformingListings);
        } else {
            // If no top-performing listings, use a placeholder to avoid syntax errors
            $sql .= "NULL";
        }

        // End FIELD() function and fallback to ordering by ID (recent)
        $sql .= ") DESC, id DESC";

        break;
}

$sql .= " LIMIT $offset, $perPage";

// Fetch all equipment from the database
$equipments_result = $connection->query("SELECT name FROM equipments");

$equipment_list = [];
if ($equipments_result->num_rows > 0) {
    while ($row = $equipments_result->fetch_assoc()) {
        $equipment_list[] = $row['name'];
    }
}

// Fetch selected equipment from GET request, split into array
$selected_equipments = $equipements ? explode('_', $equipements) : [];

$listingTitle = "Résultats de la recherche";


if ($search) {
    $listingTitle = "Résultats de la recherche pour \"$search\"";
}

if ($typedebien) {
    $listingTitle .= " - " . ucfirst($typedebien);
}

// Fetch total count from the SQL result
$listingCount = $totalCount . " résultats trouvés";

// SQL to fetch the most popular city if no search query
if (empty($search)) {
    if (!empty($pays)) {
        // Fetch city with most listings in the selected country
        $cityWithMostListingsQuery = "
            SELECT ville, COUNT(*) as listing_count
            FROM listings
            WHERE pays = '$pays' AND statut = 'online'
            GROUP BY ville
            ORDER BY listing_count DESC
            LIMIT 1
        ";
    } else {
        // If no country selected, fetch the city with the most listings overall
        $cityWithMostListingsQuery = "
            SELECT ville, COUNT(*) as listing_count
            FROM listings
            WHERE statut = 'online'
            GROUP BY ville
            ORDER BY listing_count DESC
            LIMIT 1
        ";
    }

    // Execute the query and set the city
    $result = $connection->query($cityWithMostListingsQuery);
    $city = $result->fetch_assoc()['ville'];
} else {
    $city = $search;
}

// Default values for city, neighborhood, and country
$searchCity = '';
$searchNeighborhood = '';
$searchCountry = '';

// Correct country names for display
$countryNames = [
    'mauritanie' => 'Mauritanie',
    'senegal' => 'Sénégal',
    'cotedivoire' => 'Côte d\'Ivoire',
    'congo' => 'Congo',
    'mali' => 'Mali',
    'niger' => 'Niger',
    'cameroun' => 'Cameroun'
];

// Define prepositions for countries
$countryPrepositions = [
    'Mauritanie' => 'en',
    'Sénégal' => 'au',
    'Côte d\'Ivoire' => 'en',
    'Congo' => 'au',
    'Mali' => 'au',
    'Niger' => 'au',
    'Cameroun' => 'au'
];

if ($search) {
    // Clean the search string
    $search = str_replace([',', '-', "'"], ' ', $search);
    $keywords = explode(' ', $search);

    $likeConditions = [];
    foreach ($keywords as $keyword) {
        if (!$keyword) continue;
        $escapedKeyword = mysqli_real_escape_string($connection, $keyword);
        $likeConditions[] = "(v.name LIKE '%$keyword%' OR p.name LIKE '%$keyword%')";
    }

    $combinedConditions = '(' . implode(' OR ', $likeConditions) . ')';

    $cityQuery = "SELECT v.name AS city, p.name AS country FROM ville v
                  JOIN pays p ON v.country_id = p.id
                  WHERE $combinedConditions";
    $cityResult = $connection->query($cityQuery);

    if ($cityResult && $cityResult->num_rows > 0) {
        $cityData = $cityResult->fetch_assoc();
        $searchCity = $cityData['city'];
        $searchCountry = strtolower($cityData['country']);

        // Check for potential neighborhood
        foreach ($keywords as $keyword) {
            if (stripos($keyword, $searchCity) === false && stripos($searchCity, $keyword) === false) {
                $searchNeighborhood = $keyword;
                break;
            }
        }
    }
}

// Set the country name and preposition
if ($searchCountry && isset($countryNames[$searchCountry])) {
    $searchCountry = $countryNames[$searchCountry];
}
$preposition = isset($countryPrepositions[$searchCountry]) ? $countryPrepositions[$searchCountry] : 'en';

// Build the custom title
$titleParts = [];
if ($totalCount > 0) {
    $titleParts[] = "$totalCount";
    if ($typedebien) {
        $titleParts[] = strpos($typedebien, '_') !== false ? "Biens immobiliers" : ucfirst($typedebien) . "s";
        
    if ($typeplan == 'Louer' && $typesejour == 'journalier') {
        switch ($typedebien) {
        case 'appartement':
        case 'maison':
        case 'villa':
        case 'studio':
        case 'penthouse':
            $titleParts[] = 'meublés';
            break;
        case 'chambre':
            $titleParts[] = 'meublées'; // Si la chambre est individuelle
            // Si la chambre fait partie d'un logement plus grand, on pourrait envisager :
            // $titleParts[] = 'dans logement meublé';
            break;
        case 'terrain':
        case 'bureau':
        case 'commerce':
        case 'entrepot':
            // Ces types de biens ne sont généralement pas meublés pour une location journalière
            $titleParts[] = ''; // On ne rajoute rien
            break;
        }
    }
    
    } else {
        $titleParts[] = "Biens immobiliers";
    }

    $titleParts[] = $typeplan == 'Louer' ? 'en location' : 'en vente';
    $titleParts[] = "disponible";

    if ($searchNeighborhood) {
        $titleParts[] = "à $searchNeighborhood, $searchCity";
    } elseif ($searchCity) {
        $titleParts[] = "à $searchCity";
    }

    if ($searchCountry) {
        $titleParts[] = "$preposition $searchCountry";
    }
} else {
    $v_index = "noindex, follow";
    $titleParts[] = "Aucun bien trouvé";
    if ($typedebien) $titleParts[] = "pour " . ucfirst($typedebien) . "s";
    if ($searchCity) $titleParts[] = "à $searchCity";
    if ($searchCountry) $titleParts[] = "$preposition $searchCountry";
}

// Create the final title
$title = implode(" ", $titleParts);

// Build custom description based on ville and pays
$descriptionParts = [];

if ($totalCount > 0) {
    $descriptionParts[] = "Découvrez des annonces";
    if ($typedebien) {
        $descriptionParts[] = "pour " . ucfirst($typedebien);
    }
    if ($typeplan == 'location') {
        $descriptionParts[] = "à louer";
    } elseif ($typeplan == 'vente') {
        $descriptionParts[] = "à vendre";
    }
    if ($searchCity) {
        if ($searchNeighborhood) {
            $descriptionParts[] = "à $searchNeighborhood, $searchCity";
        } else $descriptionParts[] = "dans la ville de $searchCity";
    } elseif ($search) {
        $descriptionParts[] = "dans la ville de $search"; // Fallback to $search if city is not found
    }
    if ($searchCountry) {
        $descriptionParts[] = "$preposition $searchCountry";
    }
    $descriptionParts[] = "sur Maison en Afrique. Consultez notre sélection variée et trouvez votre bien idéal.";
} else {
    $descriptionParts[] = "Aucun bien immobilier trouvé";
    if ($typedebien) {
        $descriptionParts[] = "pour " . ucfirst($typedebien);
    }
    if ($searchCity) {
        $descriptionParts[] = "à $searchCity";
    }
    if ($searchCountry) {
        $descriptionParts[] = "$preposition $searchCountry";
    }
    $descriptionParts[] = "sur Maison en Afrique. Revenez bientôt pour découvrir de nouvelles annonces.";
}

$description = implode(" ", $descriptionParts);

$priceResult = $connection->query($priceQuery);

if ($priceResult->num_rows > 0) {
    $priceData = $priceResult->fetch_assoc();
    $tminPrice = $priceData['minPrice'];
    $tmaxPrice = $priceData['maxPrice'];
} else {
    // Default values if no prices are found
    $tminPrice = 0;
    $tmaxPrice = 0;
}


if ($searchNeighborhood) {
    $tarea = htmlspecialchars($searchNeighborhood . ',' . $searchCity);
} elseif($searchCity) $tarea = htmlspecialchars($searchCity);
else $tarea = htmlspecialchars($searchCountry);

if(!$searchCountry && !$searchCity) $tarea = $pays ? $searchCountry : "Afrique";

?>
<!DOCTYPE html>
<html lang="fr">
<head>
<title><?php echo htmlspecialchars($title); ?></title>
<meta name=description content="<?php echo htmlspecialchars($description); ?>">
<meta charset=UTF-8>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="pagename" content="search_results" />
<?php if ($v_index == "index, follow") : ?>
<meta name="changefreq" content="daily">
<meta name="priority" content="1.0">
<?php endif; ?>
<script type="application/ld+json">{"@context":"https://schema.org","@type":"RealEstateListing","name":"<?php echo htmlspecialchars($title); ?>","description":"<?php echo htmlspecialchars($description); ?>","offers":{"@type":"AggregateOffer","offerCount":<?php echo $totalCount; ?>,"lowPrice":"<?php echo $tminPrice; ?>","highPrice":"<?php echo $tmaxPrice; ?>","priceCurrency":"XOF"},"areaServed":{"@type":"Place","name":"<?php echo $tarea; ?>"},"category":"<?php echo $typedebien ? ucfirst($typedebien) . 's' : 'Biens immobiliers'; ?>","mainEntityOfPage":{"@type":"WebPage","@id":"<?php echo 'https://' . $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI']; ?>"},"provider":{"@type":"Organization","name":"Maison en Afrique","url":"https://www.maisonenafrique.com","logo":"https://www.maisonenafrique.com/assets/icon/favicon-32x32.png"}}</script>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<link type="text/css" rel=stylesheet href=/assets/css/annoncev8.css>
<link type="text/css" rel=stylesheet href=/assets/css/proprety-cardv1.css>
</head>
<body>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php';
?>
<div class="container">
<?php
// <div class="h-ad-container" id="h-ad-container">
// <div class="h-ad" style="display:flex;justify-content:center;align-items: center;">
// <div class="ma-annonce-txt txt-ad-hd"><h2>Maison en Afrique<sub>Publicite</sub></h2> </div>


function isMobile() {
  $useragent = $_SERVER['HTTP_USER_AGENT'];
  $devices = array(
    '/tablets?i/', // Match various tablets
    '/mobile|Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i' // Match common mobile devices
  );

  foreach ($devices as $device) {
    if (preg_match($device, $useragent)) {
      return true;
    }
  }
  return false;
}

// if (isMobile()) {
// echo '';
// }else{
// echo"";
// }


// </div>
// </div>
?>
</div>
<div class="option-container" id="option-container">
<?php

// Get filters from request

$propertyTypes = ['appartement', 'maison', 'villa', 'chambre', 'studio', 'penthouse','terrain' , 'bureau', 'commerce', 'entrepot'];

$checkedCount = count(array_filter(explode('_', $typedebien)));

$critereCount = 0;

if ($typeplan !== '') {
    $critereCount++;
}

if ($typesejour) {
    $critereCount++;
}

if($superficieMax || $superficieMax){
    $critereCount++;
}

if($equipements){
    $critereCount++;
}

if ($prixmin !== '' || $prixmax !== '') {
    // Prix filter is applied
    $prixTitle = 'Prix (Filtré)';
} else {
    // Prix filter is not applied
    $prixTitle = 'Prix';
}

function generateDefaultText($checkedTypes) {
    if (empty($checkedTypes)) {
        return 'Type de Bien';
    } else {
        return implode(',', $checkedTypes);
    }
}

$isCheckedAny = false;
foreach ($propertyTypes as $type) {
    if (in_array($type, explode('_', $typedebien))) {
        $isCheckedAny = true;
        break;
    }
}

?>
<div class="option o-search o-m-l" id="option-search">
<input type="text" name="search" id="search" placeholder="Où voulez-vous habiter?" <?php if($search) { echo 'value="'. $search .'"'; } ?>>
<button type="submit" id="search-btn" aria-label="rechercher" class="recherchebutton">
<i class="fas fa-search"></i>
<span class="hidden">rechercher</span>
</button>
</div>
<div class="option hide-option-m" onclick="toggleOption('type-de-bien')">
<div class="option-t o-tt"><?php echo generateDefaultText($isCheckedAny ? array_filter($propertyTypes, function ($type) use ($typedebien) {
            return in_array($type, explode('_', $typedebien));
        }) : []); ?></div>
<div class="option-icon"><i class="fas fa-chevron-down"></i></div>
<div class="option-d" id="type-de-bien">
<h2>Quel type de bien voulez-vous ?</h2>
<div class="tb-input-c">
<?php foreach ($propertyTypes as $type) : ?>
<?php
    $isChecked = in_array($type, explode('_', $typedebien));
?>
<div><input type="checkbox" name="<?php echo $type; ?>" class="tb-input" value="<?php echo $type; ?>" <?php echo $isChecked ? 'checked' : ''; ?>><?php echo ucfirst($type); ?></div>
<?php endforeach; ?>
</div>
<div class="appliquer-div">
<button class="btn-appliquer" id="f-p-type-de-bien">Appliquer</button>
</div>
</div>
</div>
<div class="option hide-option-m" onclick="toggleOption('prix')"><div class="o-tt"><?php echo $prixTitle; ?></div><div class="option-icon"><i class="fas fa-chevron-down"></i></div>
<div class="option-d" id="prix">
<h2>Fourchette de prix</h2>
<div class="prix-input-c">
<div><input type="text" name="min" class="prix-input" placeholder="No Min" value="<?php echo htmlspecialchars($prixmin); ?>" id="min"></div>
<div> - </div> <div><input name="max" type="text" class="prix-input" placeholder="No Max" value="<?php echo htmlspecialchars($prixmax); ?>" id="max"></div>
</div>
<div class="appliquer-div">
<button class="btn-appliquer" id="f-p-prix">Appliquer</button>
</div>
</div>
</div>
<div class="option hide-option-m" onclick="toggleOption('chambre-container')">
<div class="o-tt">
<?php

if($chambre === '' || $chambre === 'Tout') echo "Chambre";

if($chambre === '1') echo "1 chambre";

echo ($chambre !== '' && $chambre !== 'Tout' && $chambre > 1) ? ($chambre === '5' ? '5+ ' : $chambre) . ' chambres' : ''; ?>
</div>
<div class="option-icon"><i class="fas fa-chevron-down"></i></div>
<div class="option-d c-l-o" id="chambre-container">
<h2>Nombre de chambres</h2>
<div class="chambre-container">
<div class="chambre <?php echo ($chambre === 'Tout') ? 'selected' : ''; ?>">Tout</div>
<?php for ($i = 1; $i <= 5; $i++) : ?>
<?php $isSelectedChambre = ($chambre === strval($i)) ? ' selected' : ''; ?>
<div class="chambre<?php echo $isSelectedChambre; ?>"><?php echo $i; ?></div>
<?php endfor; ?>
</div>
<div class="appliquer-div">
<button class="btn-appliquer" id="f-p-chambre">Appliquer</button>
</div>
</div>
</div>
<div class="option hide-option-m" onclick="toggleOption('salle-de-bain-ctn')">
<div class="o-tt">
<?php

if($salledebain === '' || $salledebain === 'Tout') echo "salle de bain";

if($salledebain === '1') echo "1 salle de bain";

echo ($salledebain !== '' && $salledebain !== 'Tout' && $salledebain > 1) ? ($salledebain === '5' ? '5+ ' : $salledebain) . ' salle de bains' : ''; ?>
</div>
<div class="option-icon"><i class="fas fa-chevron-down"></i></div>
<div class="option-d c-l-o" id="salle-de-bain-ctn">
<h2>Nombre de salle de bains</h2>
<div class="chambre-container">
<div class="salledebain <?php echo ($salledebain === 'Tout') ? 'selected' : ''; ?>">Tout</div>
<?php for ($i = 1; $i <= 5; $i++) : ?>
<?php $isSelectedSalleDeBain = ($salledebain === strval($i)) ? ' selected' : ''; ?>
<div class="salledebain <?php echo $isSelectedSalleDeBain; ?>"><?php echo $i; ?></div>
<?php endfor; ?>
</div>
<div class="appliquer-div">
<button class="btn-appliquer" id="f-p-salledebain">Appliquer</button>
</div>
</div>
</div>
<div class="option hide-option-m"  onclick="toggleOption('critere')"><div class="o-tt"><?php echo ($critereCount > 0) ? ( $critereCount === 1 ? "1 critère" : $critereCount . " critères") : '+ de critères'; ?></div><div class="option-icon"><i class="fas fa-chevron-down"></i></div>
<div class="option-d no-pd l-o" id="critere">
<div class=critere-ctn>
<div class="a-l-container" id="typeplan">
<div class="a-l typeplan <?php echo ($typeplan === 'Acheter') ? 'selected' : ''; ?>" data-typeplan="Acheter">Acheter</div>
<div class="a-l typeplan <?php echo ($typeplan === 'Louer') ? 'selected' : ''; ?>" data-typeplan="Louer">Louer</div>
</div>
<br>
<div class="a-l-s-ctn <?php echo ($typeplan === 'Louer') ? '' : 'hide'; ?>" id="typesejour">
<h2>Type de Séjour</h2>
<div class="a-l-container">
<div class="a-l typesejour <?php echo ($typesejour === 'journalier') ? 'selected' : ''; ?>" data-typesejour="journalier">Journalier</div>
<div class="a-l typesejour <?php echo ($typesejour === 'mensuel') ? 'selected' : ''; ?>" data-typesejour="mensuel">mensuel</div>
</div>
</div>
<div class="a-l-s-ctn" id="superficie">
<label for="min-surface">Superficie (m²)</label>
<input type="text" id="min-surface" placeholder="Min" value="<?php echo htmlspecialchars($superficieMin);?>">
<input type="text" id="max-surface" placeholder="Max" value="<?php echo htmlspecialchars($superficieMax);?>">
</div>
<div class="a-l-s-ctn" id="equipements">
<h2>Équipements supplémentaires</h2>
<?php foreach ($equipment_list as $equipement): ?>
<div class="equipement-checkbox">
<input type="checkbox" id="<?= strtolower(str_replace(' ', '-', $equipement)); ?>" class="equipement" value="<?= htmlspecialchars($equipement); ?>" <?= in_array($equipement, $selected_equipments) ? 'checked' : ''; ?>>
<label for="<?= strtolower(str_replace(' ', '-', $equipement)); ?>">
<?= htmlspecialchars($equipement); ?>
</label>
</div>
<?php endforeach; ?>
</div>
</div>
<div class="appliquer-div">
<button class="btn-renitialiser" id="f-p-reset">Tout réinitialiser</button>
<button class="btn-appliquer" id="f-p-critere">Appliquer</button>
</div>
</div>
</div>
<div class="option show-option-m" onclick="toggleFiltreContainer()"><div class="o-tt">filtres</div><div class="option-icon"><i class="fas fa-chevron-down"></i></div>
</div>
</div>
<div class="filtre-container" id="filtre-container">
<div class="filtre">
<div class="close-filtre">
<span class="filtre-titre">Filtre</span>
<button class="close-button f-c" onclick="toggleFiltreContainer()">
<span>&times;</span>
</button>
</div>
<div class="filtre-ctn">
<div class="a-l-container" id="typeplan-mobile">
<div class="a-l-m typeplan <?php echo ($typeplan === 'Acheter') ? 'selected' : ''; ?>" data-typeplan="Acheter">Acheter</div>
<div class="a-l-m typeplan <?php echo ($typeplan === 'Louer') ? 'selected' : ''; ?>" data-typeplan="Louer">Louer</div>
</div>
<div class="a-l-s-ctn <?php echo ($typeplan === 'Louer') ? '' : 'hide'; ?>" id="typesejour-mobile">
<h2>Type de Séjour</h2>
<div class="a-l-container">
<div class="a-l typesejour <?php echo ($typesejour === 'journalier') ? 'selected' : ''; ?>" data-typesejour="journalier">Journalier</div>
<div class="a-l typesejour <?php echo ($typesejour === 'mensuel') ? 'selected' : ''; ?>" data-typesejour="mensuel">mensuel</div>
</div>
</div>
<h2>Fourchette de prix</h2>
<div class="prix-input-c" id="prix-mobile">
<div><input type="text" class="prix-input" placeholder="No Min" value="<?php echo htmlspecialchars($prixmin); ?>" id="min-mobile"></div><div class="f-c"> -
</div> <div><input type="text" class="prix-input" value="<?php echo htmlspecialchars($prixmax); ?>" placeholder="No Max" id="max-mobile"></div>
</div>
<h2>Nombre de chambres</h2>
<div class="chambre-container" id="chambre-mobile">
<div class="chambre <?php echo ($chambre === 'Tout') ? 'selected' : ''; ?>">Tout</div>
<?php for ($i = 1; $i <= 5; $i++) : ?>
<?php
    $isSelectedChambre = ($chambre === strval($i)) ? ' selected' : '';
?>
<div class="chambre<?php echo $isSelectedChambre; ?>"><?php echo $i; ?></div>
<?php endfor; ?>
</div>
<h2>Nombre de salle de bain</h2>
<div class="chambre-container" id="salledebain-mobile">
<div class="salledebain <?php echo ($salledebain === 'Tout') ? 'selected' : ''; ?>">Tout</div>
<?php for ($i = 1; $i <= 5; $i++) : ?>
<?php $isSelectedSalleDeBain = ($salledebain === strval($i)) ? ' selected' : ''; ?>
<div class="salledebain<?php echo $isSelectedSalleDeBain; ?>"><?php echo $i; ?></div>
<?php endfor; ?>
</div>
<div class="a-l-s-ctn" id="superficie-mobile">
<label for="min-surface">Superficie (m²)</label>
<div class="f-c sp-bw">
<input type="text" id="min-surface-mobile" placeholder="Min" value="<?php echo htmlspecialchars($superficieMin);?>">
<input type="text" id="max-surface-mobile" placeholder="Max" value="<?php echo htmlspecialchars($superficieMax);?>">
</div>
</div>
<h2>Quel type de bien voulez-vous ?</h2>
<div class="tb-input-c" id="type-de-bien-mobile">
<?php foreach ($propertyTypes as $type) : ?>
<?php $isChecked = in_array($type, explode('_', $typedebien));?>
<div><input type="checkbox" name="<?php echo $type; ?>" class="tb-input" value="<?php echo $type; ?>" <?php echo $isChecked ? 'checked' : ''; ?>><?php echo ucfirst($type); ?></div>
<?php endforeach; ?>
</div>
<div class="a-l-s-ctn" id="equipement-mobile">
<h2>Équipements supplémentaires</h2>
<?php foreach ($equipment_list as $equipement): ?>
<div class="equipement-checkbox">
<input type="checkbox" id="<?= strtolower(str_replace(' ', '-', $equipement)); ?>-mobile" class="equipement" value="<?= htmlspecialchars($equipement); ?>" <?= in_array($equipement, $selected_equipments) ? 'checked' : ''; ?>>
<label for="<?= strtolower(str_replace(' ', '-', $equipement)); ?>">
<?= htmlspecialchars($equipement); ?>
</label>
</div>
<?php endforeach; ?>
</div>
</div>
<div class="filtre-btn-c">
<button class="btn-renitialiser" id="filtre-reset">Tout réinitialiser</button>
<button class="btn-appliquer chng" id="filtre-btn">Appliquer</button>
</div>
<br><br>
</div>
</div>
</div>
<div class="listing-header">
<div class="header-info">
<h2 class="listing-title"><?php echo $listingTitle; ?></h2>
<p class="listing-count"><?php echo $listingCount; ?></p>
</div>
<div class="sort-container">
<select id="sort-options" class="sort-dropdown">
<option value="default" <?php echo $sortOption == "default" ? 'selected' : ''; ?>>Trier par défaut</option>
<option value="recent" <?php echo $sortOption == "recent" ? 'selected' : ''; ?>>Les plus récents</option>
<option value="price-asc" <?php echo $sortOption == "price-asc" ? 'selected' : ''; ?>>Prix croissant</option>
<option value="price-desc" <?php echo $sortOption == "price-desc" ? 'selected' : ''; ?>>Prix décroissant</option>
<option value="area-asc" <?php echo $sortOption == "area-asc" ? 'selected' : ''; ?>>Surface croissante</option>
<option value="area-desc" <?php echo $sortOption == "area-desc" ? 'selected' : ''; ?>>Surface décroissante</option>
</select>
</div>
</div>
<div class=proprety-container>
<?php


// Execute the query
$result = $connection->query($sql);

if (!$result) {
    // Output the error for debugging purposes
    die('Error: ' . $connection->error);
}

if ($result->num_rows > 0) {

$count = 0;

$ipAddress = $_SERVER['REMOTE_ADDR'];
$userAgent = $_SERVER['HTTP_USER_AGENT'];

while ($row = $result->fetch_assoc()) {

$listing_imp_id = $row['id'];
$insert_sql = "INSERT INTO listing_analytics (listing_id, interaction_type, ip_address, user_agent)
                   VALUES ('$listing_imp_id', 'impression', '$ipAddress', '$userAgent')";

if (!$connection->query($insert_sql)) {
    die('Error inserting impression: ' . $connection->error);
}

include $_SERVER['DOCUMENT_ROOT'] . '/includes/proprety.php';

$count++;

}
}else{
echo "
<div class=\"erreur-container\">
<div class=\"erreur\">
<h2>Aucune propriété trouvée</h2>
<p>Nous sommes désolés, mais aucune propriété ne correspond à vos critères de recherche.</p> <br>
<a class=\"erreur-link\" href=/annonce/>Explorer nos annonces</a>
</div>
</div>";
}


function isMobileOrTablet() {
    return preg_match("/(android|avantgo|blackberry|iemobile|nokia|iphone|ipod|opera mini|mobile|kindle|silk|webos|windows phone)/i", $_SERVER['HTTP_USER_AGENT']);
}

$connection->close();
?>
</div>
<?php

$currentpage = $page;

$totalPages = ceil($totalCount / $perPage);

if($totalPages > 0){

echo '<div class="pagination" id="pagination">';

// for ($i = 1; $i <= $totalPages; $i++) {
//     $activeClass = ($currentpage == $i) ? 'class="active"' : '';
//     echo "<li $activeClass><a href=\"$url"."page=$i\">$i</a></li>";
// }

    if ($page > 1) {
        echo "<a href=\"$url"."page=" . ($page - 1) . "\" class=\"pagination-link\">«</a>";
    }

    $activeClass = ($currentpage == 1) ? ' active' : '';

    // Always show link to the first page
    echo "<a href=\"$url"."page=1\" class=\"pagination-link".$activeClass."\">1</a>";

    // Display ellipsis if not on the first page
    if ($currentpage > 3) {
        echo '<span class=pagination-link>...</span>';
    }


    for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
        if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
            $activeClass = ($currentpage == $i) ? ' active' : '';
            echo "<a href=\"$url"."page=$i\" class=\"pagination-link".$activeClass."\">$i</a>";
        }
    }

    // Display ellipsis if not on the last page
    if ($currentpage < $totalPages - 2) {
        echo '<span class=pagination-link>...</span>';
    }

    $activeClass = ($currentpage == $totalPages) ? ' active' : '';

    if($totalPages > 1){

    // Always show link to the last page
    echo "<a href=\"$url"."page=$totalPages\" class=\"pagination-link".$activeClass."\">$totalPages</a>";

    if ($page < $totalPages) {
        echo "<a href=\"$url"."page=" . ($page + 1) . "\" class=\"pagination-link".$activeClass."\">»</a>";
    }

    }

    echo '</div>';

}

?>
<script src="/assets/js/filtre_annoncev4.js" async></script>
<script src="https://code.jquery.com/jquery-3.6.4.min.js" defer></script>
<script defer>
let lastScrollY = 0;

window.addEventListener('scroll', debounce(function() {
  const optionContainer = document.getElementById('option-container');
  const containerHeight = document.querySelector('.container').offsetHeight + 70;
  const headerHeight = 60;

  const scrollY = window.scrollY;

  if (scrollY > containerHeight) {
    optionContainer.classList.add('header-fixed');

    const smoothTopValue = Math.min(headerHeight, Math.max(0, scrollY - containerHeight));
    optionContainer.style.top = smoothTopValue + 'px';

  } else {
    optionContainer.classList.remove('header-fixed');

    requestAnimationFrame(function() {
      optionContainer.style.top = '0';
    });
  }

  lastScrollY = scrollY;
}), 100);

function debounce(fn, delay) {
  let timeout;
  return function() {
    clearTimeout(timeout);
    timeout = setTimeout(fn, delay);
  };
}


function addToFavorites(id) {
  $.ajax({
    type: "POST",
    url: "/api/add_to_favorites.php",
    data: { listing_id: id },
    success: function (response) {
      console.log(response);

      if (response === "Listing added to favorites") {
        $("#proprety_id_" + id).addClass("red");
      } else {
        removeFromFavorites(id);
      }
    },
  });
}

function removeFromFavorites(id) {
  $.ajax({
    type: "POST",
    url: "/api/remove_favorite.php",
    data: { listing_id: id },
    success: function (response) {
      if (response === "Listing removed from favorites successfully") {
        $("#proprety_id_" + id).removeClass("red");
      }
    },
  });
}

</script>
<div class="quick-links-section">
<h3 class="section-title">Trouvez ce que vous cherchez dans la location</h3>
<div class="quick-links-container">
<div class="quick-link-column">
<h4 class="column-title">Choisissez un Appartement par Commodité</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&equipements=Parking">Appartements avec parking à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&tysejour=journalier">Appartements meublés à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&equipements=Piscine">Appartements avec piscine à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&tysejour=journalier">Appartements de luxe à <?= htmlspecialchars($city) ?></a></li>
</ul>
<h4 class="column-title">Appartements pas chers</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&sort=price-asc">Appartements pas chers à <?= htmlspecialchars($city) ?></a></li>
</ul>
</div>
<div class="quick-link-column">
<h4 class="column-title">Rechercher par Taille de Chambre</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&chambre=1">Appartements 1 Chambre à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&chambre=2">Appartements 2 Chambres à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&chambre=3">Appartements 3 Chambres à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement&chambre=4">Appartements 4 Chambres à <?= htmlspecialchars($city) ?></a></li>
</ul>
<h4 class="column-title">Maisons par Taille de Chambre</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=maison&chambre=1">Maisons 1 Chambre à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=maison&chambre=2">Maisons 2 Chambres à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=maison&chambre=3">Maisons 3 Chambres à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=maison&chambre=4">Maisons 4 Chambres à <?= htmlspecialchars($city) ?></a></li>
</ul>
</div>
<div class="quick-link-column">
<h4 class="column-title">Sélectionner le Type de Propriété</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement">Appartements à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=maison">Maisons à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=villa">Villas à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=penthouse">Penthouses à <?= htmlspecialchars($city) ?></a></li>
</ul>
<h4 class="column-title">Autres Types de Propriétés</h4>
<ul class="quick-link-items">
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=appartement">Duplexes à <?= htmlspecialchars($city) ?></a></li>
<li><a href="?search=<?= htmlspecialchars($city) ?>&typedebien=terrain">Terrains à <?= htmlspecialchars($city) ?></a></li>
</ul>
</div>
</div>
</div>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>