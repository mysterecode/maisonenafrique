<!DOCTYPE html>
<html lang="fr">
<head>
<title>Contactez-nous | Maison en Afrique - Services Immobiliers</title>
<meta name="description" content="Contactez Maison en Afrique pour des évaluations de biens, des achats, ventes ou locations. Notre équipe est à votre disposition pour répondre à tous vos besoins immobiliers. N'attendez plus, contactez-nous dès maintenant !">
<?php 
session_start();

$v_index = "noindex, nofollow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
<link rel="stylesheet" href="/assets/css/contact.css">
</head>
<body>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 

// Capture the service type from the URL
$service = isset($_GET['service']) ? $_GET['service'] : 'location'; // default is location

$propertyTypes = ['appartement', 'maison', 'villa', 'chambre', 'studio', 'penthouse', 'terrain', 'bureau', 'commerce', 'entrepot'];

// Filter property types based on service (e.g., 'chambre' can't be sold)
if ($service === 'vente') {
    $propertyTypes = array_filter($propertyTypes, function($type) {
        return $type !== 'chambre'; // Remove 'chambre' from sellable properties
    });
}

?>
<div class="contact-container">
<div class="contact-wrapper">
<h1 class="contact-title">Contactez-nous</h1>
<p class="contact-subtitle">
<?php 
if ($service === 'vente') {
            echo "Confiez-nous la vente de votre bien pour un accompagnement complet, de l'estimation à la recherche d'acheteurs sérieux.";
        } elseif ($service === 'location') {
            echo "Simplifiez la gestion de la location de votre bien en nous confiant la recherche de locataires et la mise en ligne de votre annonce.";
        } elseif ($service === 'evaluation') {
            echo "Obtenez une évaluation gratuite et précise de la valeur de votre bien sur le marché actuel pour prendre des décisions éclairées.";
        } elseif ($service === 'conseils') {
            echo "Recevez des conseils immobiliers personnalisés pour optimiser la vente ou la location de votre propriété.";
        }
        ?>
</p>
<ul class="contact-services">
<li><a href="?service=vente">Confiez-nous la vente de votre bien</a></li>
<li><a href="?service=location">Confiez-nous la location de votre bien</a></li>
<li><a href="?service=evaluation">Évaluation gratuite de votre bien</a></li>
<li><a href="?service=conseils">Conseils immobiliers personnalisés</a></li>
</ul>
<form class="contact-form" id="contactForm">
<div class="form-group">
<label for="email">Email <span class="required">*</span></label>
<input type="email" id="email" name="email" placeholder="Votre email" required>
</div>
<div class="form-group">
<label for="phone">Téléphone <span class="required">*</span></label>
<input type="tel" id="phone" name="phone" placeholder="Votre numéro de téléphone" required>
</div>
<div class="form-group">
<label for="whatsapp">WhatsApp (facultatif)</label>
<input type="text" id="whatsapp" name="whatsapp" placeholder="Votre numéro WhatsApp">
</div>
<div class="form-group">
<label for="property-type">Type de bien <span class="required">*</span></label>
<select id="property-type" name="property-type" required>
<option value="" disabled selected>Choisissez un type de bien</option>
<?php foreach ($propertyTypes as $type): ?>
<option value="<?php echo $type; ?>"><?php echo ucfirst($type); ?></option>
<?php endforeach; ?>
</select>
</div>
<?php if ($service === 'vente' || $service === 'location'): ?>
<div class="form-group">
<label for="price-range">Gamme de prix souhaitée (CFA) <span class="required">*</span></label>
<input type="text" id="price-range" name="price-range" placeholder="Exemple : 5,000,000 - 10,000,000" required>
</div>
<div class="form-group">
<label for="description">Détails de la propriété <span class="required">*</span></label>
<textarea id="description" name="description" rows="6" placeholder="Type, emplacement, superficie, chambres, équipements spéciaux, etc." required></textarea>
</div>
<?php endif; ?>
<div class="form-group checkbox-group">
<input type="checkbox" id="consent" name="consent" required>
<label for="consent">Je consens à ce que mes données soient utilisées pour me contacter concernant mon bien.</label>
</div>
<div class="form-group">
<button type="submit" id="submit-btn">Envoyer ma demande <span id="loading-icon" class="fas fa-spinner fa-spin" style="display: none;"></span></button>
</div>
</form>
</div>
</div>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; 
?>
<script>

var service = "<?php echo $service; ?>";

document.getElementById("contactForm").addEventListener("submit", function(event) {
    event.preventDefault(); 

    var form = this;
    var formData = new FormData(this);
    formData.append("service", service);
    var xhr = new XMLHttpRequest();
    xhr.open("POST", "/compte/service/contact-submit.php", true);

    document.getElementById("loading-icon").style.display = "inline-block";
    document.getElementById("submit-btn").disabled = true;    

    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE) {
            
            document.getElementById("loading-icon").style.display = "none";
            document.getElementById("submit-btn").disabled = false;

            var status = xhr.status;
            var response = JSON.parse(xhr.responseText);

            clearNotifications();

            if (status === 0 || (status >= 200 && status < 400)) {
                if (response.status === "success") {
                    showNotification(response.message, 'success');
                    form.reset();
                } else if (response.status === "error") {
                    if (Array.isArray(response.message)) {
                        response.message.forEach(function(error) {
                            showNotification(error, 'error');
                        });
                    } else {
                        showNotification(response.message, 'error');
                    }
                }
            } else {
                showNotification("Erreur lors de l'envoi de la demande. Veuillez réessayer.", 'error');
            }
        }
    };

    xhr.send(formData);
});

let notificationCount = 0; 

function showNotification(message, type) {
    var notification = document.createElement('div');
    notification.classList.add('notification');
    notification.classList.add(type === 'success' ? 'success' : 'error');
    notification.innerText = message;

    notification.style.top = (70 + notificationCount * 60) + 'px'; 
    notificationCount++; 

    document.body.appendChild(notification);

    setTimeout(function() {
        notification.classList.add('show');
    }, 100);

    setTimeout(function() {
        notification.classList.remove('show');
        notification.classList.add('hide');

        setTimeout(function() {
            notification.remove();
            notificationCount--; 
            updateNotificationPositions(); 
        }, 500);
    }, 5000);
}

function updateNotificationPositions() {
    var existingNotifications = document.querySelectorAll('.notification.show');
    existingNotifications.forEach(function(notification, index) {
        notification.style.top = (70 + index * 60) + 'px';
    });
}

function clearNotifications() {
    var existingNotifications = document.querySelectorAll('.notification');
    existingNotifications.forEach(function(notification) {
        notification.remove();
    });
    notificationCount = 0; 
}

</script>
</body>
</html>