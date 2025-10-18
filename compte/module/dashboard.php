<?php
$user_id = $_SESSION['user_id'];

// Fetch total number of listings
$query = "SELECT COUNT(*) as total_listings FROM listings WHERE email = (SELECT email FROM users WHERE id = ?)";
$stmt = $connection->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$total_listings = $stmt->get_result()->fetch_assoc()['total_listings'];

// Fetch today's, weekly, and monthly visits
$query = "SELECT
    SUM(CASE WHEN DATE(view_date) = CURDATE() THEN 1 ELSE 0 END) as today_visits,
    SUM(CASE WHEN view_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY) THEN 1 ELSE 0 END) as week_visits,
    SUM(CASE WHEN view_date >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH) THEN 1 ELSE 0 END) as month_visits
        FROM listing_analytics
        WHERE listing_id IN (SELECT id FROM listings WHERE email = (SELECT email FROM users WHERE id = ?))
        AND interaction_type = 'view' ";

$stmt = $connection->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$visits = $stmt->get_result()->fetch_assoc();

// Fetching analytics data for this week's visits
$query = "SELECT DATE(view_date) as view_date, COUNT(*) as visit_count
          FROM listing_analytics
          WHERE listing_id IN (SELECT id FROM listings WHERE email = (SELECT email FROM users WHERE id = ?))
          AND view_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
          AND interaction_type = 'view'
          GROUP BY DATE(view_date)";

$stmt = $connection->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$analytics_data = $stmt->get_result();


// Pagination settings
$listingsPerPage = 10; // Number of listings per page
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1; // Get the page number from URL or default to 1
$offset = ($page - 1) * $listingsPerPage; // Calculate offset for SQL

// Fetch total number of listings
$query = "SELECT COUNT(*) as total_listings FROM listings WHERE email = (SELECT email FROM users WHERE id = ?)";
$stmt = $connection->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$total_listings = $stmt->get_result()->fetch_assoc()['total_listings'];

// Calculate total pages
$totalPages = ceil($total_listings / $listingsPerPage);

// Fetch paginated listings
$listingsQuery = "SELECT l.id, l.prix, l.chambre, l.sallebain, l.adresse, li.image_url, l.is_premium,
                   l.listing_date,
                   (SELECT COUNT(*) FROM listing_analytics WHERE listing_id = l.id AND interaction_type = 'view') AS total_visitors,
                   (SELECT COUNT(*) FROM listing_analytics WHERE listing_id = l.id AND interaction_type = 'view' AND DATE(view_date) = CURDATE()) AS today_visitors
                   FROM listings l
                   LEFT JOIN listing_images li ON l.id = li.listing_id AND li.image_order = 1
                   WHERE l.email = (SELECT email FROM users WHERE id = ?)
                   ORDER BY l.id DESC
                   LIMIT ? OFFSET ?";

$stmt = $connection->prepare($listingsQuery);
$stmt->bind_param("iii", $user_id, $listingsPerPage, $offset);
$stmt->execute();
$active_listings = $stmt->get_result();
?>
<div class="dashboard">
<div class="cards">
<div class="card total">
<div class=card-p>
<h2>Total des Annonces</h2>
<p><?php echo $total_listings; ?></p>
</div>
<div class=card-p-icon>
<i class="fa-solid fa-chart-pie"></i>
</div>
</div>
<div class="card today-visits">
<div class=card-p>
<h2>Visites Aujourd'hui</h2>
<p><?php echo $visits['today_visits'] ?? 0; ?></p>
</div>
<div class=card-p-icon>
<i class="fa-solid fa-calendar-alt"></i>
</div>
</div>
<div class="card week-visits">
<div class=card-p>
<h2>Visites Cette Semaine</h2>
<p><?php echo $visits['week_visits'] ?? 0; ?></p>
</div>
<div class=card-p-icon>
<i class="fa-solid fa-calendar-week"></i>
</div>
</div>
<div class="card month-visits">
<div class=card-p>
<h2>Visites Ce Mois</h2>
<p><?php echo $visits['month_visits'] ?? 0; ?></p>
</div>
<div class=card-p-icon>
<i class="fa-solid fa-calendar"></i>
</div>
</div>
</div>
<style>
@media (max-width:768px){
    body{
        background:transparent;
    }
    
    .dashboard{
        padding:20px 5px;
        background:transparent;
        box-shadow: unset;
    }
    
    .cards{
    display: flex;
    flex-wrap: wrap;
    padding: 8px;
    gap:8px;
    }
    
    .card p {
    font-size: 1.5em;
    font-weight: 700;
    }
    .card {
    width: calc(100% / 2 - 5px);
    }
}
</style>
<div class="chart-section">
<h2>Évolution Hebdomadaire</h2>
<canvas id="weeklyAnalyticsChart"></canvas>
</div>
<h2 id=listingctn>Annonces Actives</h2>
<div class="listings">
<?php if ($active_listings->num_rows > 0) : ?>
<?php while ($listing = $active_listings->fetch_assoc()) :
// Calculate active days
$listingDate = new DateTime($listing['listing_date']);
$currentDate = new DateTime();
$activeDays = $currentDate->diff($listingDate)->days;

// Format listing date in French
setlocale(LC_TIME, 'fr_FR.UTF-8');
$formattedDate = date('d M Y', strtotime($listing['listing_date']));
?>
<div class="listing">
<div class="listing-details">
<img src="<?php echo htmlspecialchars($listing['image_url']); ?>" alt="Image de la propriété" loading=lazy>
</div>
<div class="listing-details">
<div class="listing-d-top">
<h3><?php echo number_format($listing['prix']); ?> FCFA</h3>
<p><?php echo $listing['chambre']; ?> chambres, <?php echo $listing['sallebain']; ?> salles de bain</p>
</div>
<div class="listing-d-bottom">
<p><i class="fa-solid fa-location-dot icon-loc"></i> <?php echo htmlspecialchars($listing['adresse']); ?></p>
</div>
</div>
<div class="listing-details">
<div class="listing-d-top">
<p class=listing-act-d>Active depuis <?php echo $activeDays; ?> jours</p>
<p><?php echo $formattedDate; ?></p>
</div>
<div class="listing-d-bottom">
<!--<a href="promo/?boost_annonce=<?php echo $listing['id']; ?>" class="promo-btn">-->
<?php 
// echo $listing['is_premium'] ? 'Renouveler Promo' : 'Booster l\'annonce'; 
?>
<!--</a>-->
</div>
</div>
<div class="listing-details">
<div class="listing-d-top">
<i class="fa-solid fa-chart-line chart-d"></i>
</div>
<div class="listing-d-top">
<p><i class="fa fa-eye"></i> <?php echo $listing['total_visitors']; ?> visiteur(s) + <?php echo $listing['today_visitors']; ?> Aujourd'hui</p>
</div>
</div>
</div>
<?php endwhile; ?>
<?php else : ?>
<div class="no-listings">
<i class="fa-solid fa-folder-open"></i>
<p>Vous n'avez actuellement aucune annonce active.</p>
<a href="publier-une-annonce.php" class="publish-btn">Publier une annonce</a>
</div>
<?php endif; ?>
</div>
<?php

$currentpage = $page;

if($totalPages > 1){

echo '<div class="pagination" id="pagination">';


    if ($page > 1) {
        echo "<a href=?page=" . ($page - 1) . "#listingctn class=\"pagination-link\">«</a>";
    }

    $activeClass = ($currentpage == 1) ? ' active' : '';

    // Always show link to the first page
    echo "<a href=?page=1#listingctn class=\"pagination-link".$activeClass."\">1</a>";

    // Display ellipsis if not on the first page
    if ($currentpage > 3) {
        echo '<span class=pagination-link>...</span>';
    }


    for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
        if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
            $activeClass = ($currentpage == $i) ? ' active' : '';
            echo "<a href=?page=$i#listingctn class=\"pagination-link".$activeClass."\">$i</a>";
        }
    }

    // Display ellipsis if not on the last page
    if ($currentpage < $totalPages - 2) {
        echo '<span class=pagination-link>...</span>';
    }

    $activeClass = ($currentpage == $totalPages) ? ' active' : '';

    if($totalPages > 1){

    // Always show link to the last page
    echo "<a href=?page=$totalPages#listingctn class=\"pagination-link".$activeClass."\">$totalPages</a>";

    if ($page < $totalPages) {
        echo "<a href=?page=" . ($page + 1) . "#listingctn class=\"pagination-link".$activeClass."\">»</a>";
    }

    }

    echo '</div>';

}

?>
</div>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
const ctx = document.getElementById('weeklyAnalyticsChart').getContext('2d');
const weeklyAnalyticsChart = new Chart(ctx, {
    type: 'line',
    data: {
        labels: [
        <?php
        $days = ['Sun' => 'Dim', 'Mon' => 'Lun', 'Tue' => 'Mar', 'Wed' => 'Mer', 'Thu' => 'Jeu', 'Fri' => 'Ven', 'Sat' => 'Sam'];
        foreach ($analytics_data as $data) {
            $day = date('D', strtotime($data['view_date']));
            echo '"' . $days[$day] . '", ';
        }
        ?>
        ],
        datasets: [{
            label: 'Visites',
            data: [
                <?php
                foreach ($analytics_data as $data) {
                    echo $data['visit_count'] . ', ';
                }
                ?>
            ],
            borderColor: '#000',
            backgroundColor: 'rgba(173, 216, 230, 0.2)',
            pointBackgroundColor: '#000',
            pointBorderColor: '#D3D3D3',
            pointHoverBackgroundColor: '#D3D3D3',
            pointHoverBorderColor: '#000',
            fill: true,
            tension: 0.4,
            pointRadius: 4,
            pointHoverRadius: 4
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        aspectRatio: 2,
        layout: {
            padding: {
                left: 0,
                right: 0,
                top: 10,
                bottom: 10
            }
        },
        scales: {
            x: {
                display: true,
                grid: { display: false },
                title: {
                    display: true,
                    text: 'Derniers 7 jours',
                    color: '#aaa'
                },
                ticks: {
                    color: '#aaa'
                }
            },
            y: {
                display: true,
                beginAtZero: true,
                grid: {
                    color: 'rgba(211, 211, 211, 0.2)'
                },
                title: {
                    display: false
                },
                ticks: {
                    color: '#aaa'
                }
            }
        },
        plugins: {
            legend: {
                display: false
            },
            title: {
                display: true,
                text: 'Visites',
                color: '#333',
                font: {
                    size: 16,
                    weight: 'bold'
                },
                padding: {
                    top: 10,
                    bottom: 20
                }
            },
            tooltip: {
                backgroundColor: '#fff',
                titleColor: '#333',
                bodyColor: '#333',
                borderColor: '#D3D3D3',
                borderWidth: 1,
                callbacks: {
                    label: function(context) {
                        return `Visites: ${context.raw}`;
                    }
                }
            }
        },
        elements: {
            line: {
                borderWidth: 2
            }
        }
    }
});
</script>