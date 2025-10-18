<!DOCTYPE html>
<html lang="fr">
<head>
<title>Publiez votre annonce immobilière en Afrique | Maison en Afrique</title>
<meta name="description" content="Découvrez comment publier votre annonce immobilière en Afrique sur Maison en Afrique. Maximisez la visibilité de votre propriété grâce à notre plateforme spécialisée. Rejoignez-nous dès maintenant pour vendre ou louer votre propriété en Afrique.">
<?php
session_start();

error_reporting(E_ALL);
ini_set('display_errors', 1);

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$v_index = "index, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<link rel="stylesheet" href="/assets/css/pub-annonce.css">
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.7.1/dist/leaflet.css" />
<script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
</head>
<body>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; ?>
<div class=pub>
<div class=subpub id=form-container>
<h2>Publier une annonce</h2>
<form id=myForm action=service/submit.php method=post enctype=multipart/form-data>
<div class=email>
<label for=email class=email>email <br>
<input type=email id=email name=email placeholder="Votre adresse email" autocomplete="email" required>
</label><br><br>
<label for=confirm-email class=confirm-email name=confirmEmail>Confirmez votre email <br>
<input type=email id=confirm-email name=confirmEmail placeholder="Confirmez votre adresse email" required>
</label><br>
</div>
<br>
<div class=type>
<label for=typebien class=type>Type de bien</label> <br>
<select name="typebien" id="typebien" style="width:100%" required>
  <option value="appartement">Appartement</option>
  <option value="maison">Maison</option>
  <option value="villa">Villa</option>
  <option value="chambre">Chambre</option>
  <option value="studio">Studio</option>
  <option value="penthouse">Penthouse</option>
  <option value="terrain">Terrain</option>
  <option value="bureau">Bureau</option>
  <option value="commerce">Commerce</option>
  <option value="entrepot">Entrepot</option>
</select>
<div class="furnished" id=furnished-ctn>
<label for="furnished">Meublé :</label>
<input type="checkbox" id="furnished" name="furnished" value="1">
</div>
</div>
<br>
<div class=superficie>
<label for=superficie>Superficie (en m²) <br>
<input type=number id=superficie name=superficie placeholder="Superficie de votre bien (facultatif)">
</label>
</div>
<br>
<div class=adresse>
<label for=adresse>adresse <br>
<input id=adresse name=adresse  aria-label="Adresse du bien" placeholder="Adresse du bien" required>
</label>
</div>
<br>
<div class=description>
<label for=description>description <br>
<div class=descriptiontextarea>
<textarea id=description name=description cols=30 rows=10 placeholder="Décrivez votre annonce" required></textarea>
</div>
</label>
</div>
<br>
<div>
<label for=price class=prix>Prix <br>
<input type=number id=price name=prix placeholder="Prix de l'annonce" required>
</label>
</div>
<br>
<div class=unite id=unite>
<label for=chambre class=chambre>Nombre de chambre <br>
<input type=number min=0 max=10 id=chambre name=chambre placeholder="Chambres" required>
</label><br><br>
<label for=sallebain class=sallebain>Nombre de salle de bain <br>
<input type=number min=0 max=10 id=sallebain name=sallebain placeholder="Salles de bain" required>
</label>
</div>
<br>
<div class=typeplan id="typeplan-container">
<label for=typeplan class=typeplanstyle>vente ou location<br>
<select id=typeplan name=typeplan onchange=handleTypePlanChange() style="width:100%" required>
<option value="" disabled selected hidden>Vente ou location</option>
<option value=vente>Vente</option>
<option value=location>Location</option>
</select>
</label><br><br>
<label for=typesejour id=typeSejourLabel style=display:none>Type de location <br>
<select id=typesejour name=typesejour style="width:100%" required>
<option value=journalier>
Journalier
</option>
<option value=mensuel>
Mensuel
</option>
</select>
<br><br>
</label>
</div>
<?php

// Query to fetch countries from the database
$sql = "SELECT id, name FROM pays";
$result = $connection->query($sql);

?>

<div class="pays">
<label for="pays">Pays <br>
<select id="pays" name="pays" required>
<option value="" disabled selected hidden>Pays</option>
<?php
if ($result->num_rows > 0) {
    // Output data of each row
while ($row = $result->fetch_assoc()) {
echo "<option value=" . $row["name"] . ">" . ucfirst($row["name"]) . "</option>";
}
}
?>
</select>
</label> <br><br>
<label for=ville class=ville>Ville <br>
<select id=ville name=ville required>
<option value="" disabled selected hidden>Ville</option>
</select>
</label> <br><br>
</div>
<br>
<div>
<label for="phone" class="phone">Numéro de téléphone: <br>
<div class="phone-wa-div" id="phone-container">
<span id=countryCode name=countryCode></span>
<input type="tel" id="phone" name="telephone" placeholder="Numéro de téléphone" autocomplete="tel" required>
</div>
</label>
</div>
<br>
<div>
<label for=whatsapp class=whatsapp>Numero whatsapp: <br>
<div class=phone-wa-div id="whatsapp-container"><br>
<span class="plus-symbol">+</span>
<input type="tel" class="indicator" id="indicatif_whatsapp" name="indicatif_whatsapp" placeholder="Indicatif" required>
<input type=tel id=whatsapp name=whatsapp placeholder="WhatsApp" required>
</div>
</label>
</div>
<br>
<div class="equipments" id=equipments-ctn>
  <span id="equipments-label">Équipements (facultatif)</span><br>
  <div id="equipments-list">
    <?php
      $equipmentsQuery = "SELECT id, name FROM equipments";
      $result = $connection->query($equipmentsQuery);
      if ($result->num_rows > 0) {
          while ($row = $result->fetch_assoc()) {
              echo "<label><input type='checkbox' name='equipments[]' value='" . $row['id'] . "'> " . ucfirst($row['name']) . "</label><br>";
          }
      }
    ?>
  </div>
</div>
<br>
<div class="map-selection">
<span>Sélectionner l'emplacement sur la carte (facultatif)</span><br>
<div id="map"></div>
<input type="hidden" id="latitude" name="latitude">
<input type="hidden" id="longitude" name="longitude">
</div>
<script>
<?php
// Passing PHP session country data to JavaScript
$sessionCountry = isset($_SESSION['session_country']) ? $_SESSION['session_country'] : null;
echo "const sessionCountry = '" . $sessionCountry . "';";
?>
const africaCoords = { lat: 8.0, lng: 16.0 };
const countryCoords = {
    senegal: { lat: 14.4974, lng: -14.4524 },
    congo: { lat: -4.2634, lng: 15.2429 },
    cameroun: { lat: 3.848, lng: 11.5021 },
    mauritanie: { lat: 20.254, lng: -10.555 },
    cotedivoire: { lat: 7.539989, lng: -5.54708 },
    mali: { lat: 17.570692, lng: -3.996166 },
    niger: { lat: 17.607789, lng: 8.081666 }
};

var map = L.map('map').setView([africaCoords.lat, africaCoords.lng], 3);
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19 }).addTo(map);

var marker = L.marker([africaCoords.lat, africaCoords.lng], { draggable: true }).addTo(map);

let isGeolocationActive = false;

function updateCoordinates(lat, lng, zoom = 13) {
    map.setView([lat, lng], zoom);
    marker.setLatLng([lat, lng]);
    document.getElementById("latitude").value = lat;
    document.getElementById("longitude").value = lng;
}

function setCoordinatesBasedOnSelection() {
    if (isGeolocationActive) return;

    const selectedOption = document.getElementById("ville");
    const selectedCountry = sessionCountry || document.getElementById("pays").value;

    if (selectedOption && selectedOption.hasAttribute("data-latitude") && selectedOption.hasAttribute("data-longitude")) {
        const latitude = parseFloat(selectedOption.getAttribute("data-latitude"));
        const longitude = parseFloat(selectedOption.getAttribute("data-longitude"));
        updateCoordinates(latitude, longitude);
    } else if (selectedCountry && countryCoords[selectedCountry]) {
        const { lat, lng } = countryCoords[selectedCountry];
        updateCoordinates(lat, lng, 5);
    } else {
        updateCoordinates(africaCoords.lat, africaCoords.lng, 3);
    }
}

function setMapCoordinates() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
            function(position) {
                isGeolocationActive = true;
                updateCoordinates(position.coords.latitude, position.coords.longitude);
            },
            function() {
                isGeolocationActive = false;
                setCoordinatesBasedOnSelection();
            }
        );
    } else {
        setCoordinatesBasedOnSelection();
    }
}

document.addEventListener("DOMContentLoaded", setMapCoordinates);

document.getElementById("pays").addEventListener("change", function() {
    if (!isGeolocationActive) {
        const selectedCountry = this.value;
        if (countryCoords[selectedCountry]) {
            const { lat, lng } = countryCoords[selectedCountry];
            updateCoordinates(lat, lng, 5);
        } else {
            updateCoordinates(africaCoords.lat, africaCoords.lng, 3);
        }
    }
});

document.getElementById("ville").addEventListener("change", function() {
    if (!isGeolocationActive) {
        const selectedOption = this.options[this.selectedIndex];
        if (selectedOption.hasAttribute("data-latitude") && selectedOption.hasAttribute("data-longitude")) {
            updateCoordinates(
                parseFloat(selectedOption.getAttribute("data-latitude")),
                parseFloat(selectedOption.getAttribute("data-longitude"))
            );
        }
    }
});

map.on('click', function(e) {
        var position = e.latlng;
        marker.setLatLng(position);
        document.getElementById("latitude").value = position.lat;
        document.getElementById("longitude").value = position.lng;
});
</script>
<br>
<div class=image>
<span>Sélectionner l'image principale</span><br><br>
<div class="form-image" id=image-container>
<input type="file" name="image1" id="file-1" accept="image/*" required>
<label for="file-1" id="file-1-preview">
<img id=file-1-img src="image-input.jpg" alt="">
<div>
<span>+</span>
</div>
</label>
</div>
<br>
<label>Sélectionner des images supplémentaires (facultatif) <br><br>
<div class=optionalimage id=optionalimage>
<?php
for ($i = 2; $i <= 20; $i++) {
echo '<div class="form-image">
<input type="file" name="image' . $i . '" id="file-' . $i . '" accept="image/*">
<label for="file-' . $i . '" id="file-' . $i . '-preview">
<img src="image-input.jpg" alt="">
<div>
<span>+</span>
</div>
</label>
</div>
';
}
?>
</div>
</label>
</div>
<br>
<div class="accept-email">
  <label>
    <input type="checkbox" id="accepts_email" name="accepts_email" value="1"> Accepter les contacts par email
  </label>
</div>
<div id=error-message>
</div>
<div class=submit>
<button type=submit name=publier id=publier>Publier</button>
</div>
</form>
<script defer>

function handleFileSelect(event) {
  const imageElement = event.target.nextElementSibling;
  const file = event.target.files[0];

  if (file) {
    const reader = new FileReader();

    reader.onload = function(e) {
      imageElement.src = e.target.result;
    };

    reader.readAsDataURL(file);
  }
}

const fileInputs = document.querySelectorAll('.image input[type="file"]');
fileInputs.forEach(input => {
  input.addEventListener('change', handleFileSelect);
});


function handleTypePlanChange() {
if (typePlanSelect.value === "location") typeSejourLabel.style.display = "block";
else typeSejourLabel.style.display = "none";
}

var cityData = {};

<?php
$sql = "SELECT v.name AS city, v.id AS city_id, v.latitude, v.longitude, p.name AS country FROM ville v JOIN pays p ON v.country_id = p.id";
$result = $connection->query($sql);

$citiesByCountry = array();

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $country = $row["country"];
        $cityId = $row["city_id"];
        $cityName = $row["city"];
        $latitude = $row["latitude"];
        $longitude = $row["longitude"];

        if (!isset($citiesByCountry[$country])) {
            $citiesByCountry[$country] = array();
        }

        $citiesByCountry[$country][] = array(
            "id" => $cityId,
            "name" => $cityName,
            "latitude" => $latitude,
            "longitude" => $longitude
        );
    }

    foreach ($citiesByCountry as $country => $cities) {
        echo "cityData['$country'] = " . json_encode($cities) . ";\n";
    }
}

$connection->close();

?>

const emailInput = document.getElementById("email");
const confirmEmailInput = document.getElementById("confirm-email");
const typeBienSelect = document.getElementById("typebien");
const adresseInput = document.getElementById("adresse");
const descriptionInput = document.getElementById("description");
const priceInput = document.getElementById("price");
const uniteDiv = document.getElementById("unite");
const chambreInput = document.getElementById("chambre");
const sallebainInput = document.getElementById("sallebain");
const typePlanContainer = document.getElementById("typeplan-container");
const typePlanSelect = document.getElementById("typeplan");
const typesejourLabel = document.getElementById("typeSejourLabel");
const typesejourSelect = document.getElementById("typesejour");
const paysSelect = document.getElementById("pays");
const villeSelect = document.getElementById("ville");
const countryCodeInput = document.getElementById("countryCode");
const phoneInput = document.getElementById("phone");
const indicatif_whatsapp = document.getElementById("indicatif_whatsapp");
const numWhatsapp = document.getElementById("whatsapp");
const equipmentCtn = document.getElementById("equipments-ctn");
const furnishedCtn = document.getElementById("furnished-ctn");

typeBienSelect.addEventListener("change", function() {

    if (typeBienSelect.value === "terrain") {

        uniteDiv.style.display = "none";

        chambreInput.value = 0;
        sallebainInput.value = 0;

        typePlanContainer.style.display = "none";

        typePlanSelect.value = "vente";

        equipmentCtn.style.display = "none";

        furnishedCtn.style.display = "none";

        document.getElementById("furnished").checked = false;
    } else {

        uniteDiv.style.display = "flex";

        typePlanContainer.style.display = "block";

        equipmentCtn.style.display = "block";

        furnishedCtn.style.display = "block";
    }
});

const defaultCountryCode = "221";

var countryNumberLimits = {
  senegal: 9,
  congo: 9,
  cameroun: 9,
  mauritanie: 8,
  cotedivoire: 10,
  mali: 9,
  niger: 9
};

countryCodeInput.textContent =  "+" + defaultCountryCode;

indicatif_whatsapp.value = defaultCountryCode;

paysSelect.addEventListener("change", function() {

var selectedPays = paysSelect.value;

villeSelect.innerHTML = "<option value='' disabled selected hidden>Ville</option>";

var selectedCountry = paysSelect.value;
var countryCodes = {
  senegal: "221",
  congo: "243",
  cameroun: "237",
  mauritanie: "222",
  cotedivoire: "225",
  mali: "223",
  niger: "227"
};

if (selectedCountry in countryCodes) {
    var countryCode = countryCodes[selectedCountry];
    countryCodeInput.textContent = "+" + countryCode;
    indicatif_whatsapp.value = countryCode;
  } else {
    countryCodeInput.value = "+" + defaultCountryCode;
    indicatif_whatsapp.value = defaultCountryCode;
  }

  if (cityData.hasOwnProperty(selectedCountry)) {
        var cities = cityData[selectedCountry];
        cities.forEach(function(city) {
            var option = document.createElement("option");
            option.value = city.id;
            option.textContent = city.name;
            option.setAttribute("data-latitude", city.latitude);
            option.setAttribute("data-longitude", city.longitude);
            villeSelect.appendChild(option);
        });
    }

});

phoneInput.addEventListener("input", function() {
    var selectedCountry = paysSelect.value;
    var numberLimit = countryNumberLimits[selectedCountry];
    var currentValue = phoneInput.value;

    currentValue = currentValue.replace(/\D/g, '');

    if (currentValue.length > numberLimit) {
        currentValue = currentValue.slice(0, numberLimit);
    }

    phoneInput.value = currentValue;

    if (numWhatsapp.value === "" || numWhatsapp.value !== phoneInput.value) {
        numWhatsapp.value = phoneInput.value;

        if (numWhatsapp.classList.contains("error-field")) {
            numWhatsapp.classList.remove("error-field");
        }

    }
});


emailInput.addEventListener("input", removeErrorClass);
confirmEmailInput.addEventListener("input", removeErrorClass);
adresseInput.addEventListener("input", removeErrorClass);
descriptionInput.addEventListener("input", removeErrorClass);
typePlanSelect.addEventListener("change", removeErrorClass);
priceInput.addEventListener("input", removeErrorClass);
chambreInput.addEventListener("input", removeErrorClass);
sallebainInput.addEventListener("input", removeErrorClass);
paysSelect.addEventListener("change", removeErrorClass);
villeSelect.addEventListener("input", removeErrorClass);
phoneInput.addEventListener("input", removeErrorClass);
numWhatsapp.addEventListener("input", removeErrorClass);

function removeErrorClass(event) {
  event.target.classList.remove("error-field");
}

<?php
// Create the array with elements from 1 to 10
$imageInputIds = [];
for ($i = 1; $i <= 20; $i++) {
    $imageInputIds[] = 'file-' . $i;
}
?>

const imageInputIds = <?php echo json_encode($imageInputIds); ?>;

imageInputIds.forEach(id => previewBeforeUpload(id));

function previewBeforeUpload(id) {
    const input = document.querySelector("#" + id);

    const previewDiv = document.querySelector("#" + id + "-preview div");

    const previewImg = document.querySelector("#" + id + "-preview img");

    input.addEventListener("change", function(e) {
        if (e.target.files.length === 0) {
          return;
        }

        const file = e.target.files[0];
        if (file.size > 5 * 1024 * 1024) {
          alert("La taille de l'image est trop grande. Veuillez sélectionner une image de moins de 5 Mo.");
          input.value = '';
          return;
        }

        const url = URL.createObjectURL(file);
        previewDiv.innerText = file.name;
        previewImg.src = url;
    });
}

const submitButton = document.getElementById("publier");

function validateForm(event) {
    event.preventDefault();

    var image1Input = document.getElementById("file-1");

    var errorMessage = document.getElementById("error-message");

    var errorFields = document.querySelectorAll(".error-field");
    errorFields.forEach(function(field) {
      field.classList.remove("error-field");
    });


    var hasErrors = false;
    var firstErrorElement = null;

    if (emailInput.value === "") {
        emailInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = emailInput;
        }
    }

    if (confirmEmailInput.value === "") {
        confirmEmailInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = confirmEmailInput;
        }
    }

    if (adresseInput.value === "") {
        adresseInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = adresseInput;
        }
    }

    if (descriptionInput.value === "") {
        descriptionInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = descriptionInput;
        }
    } else {
        descriptionInput.classList.remove("error-field");
    }


    if (priceInput.value === "") {
        priceInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = priceInput;
        }
    }

    if (chambreInput.value === "") {
        chambreInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = chambreInput;
        }
    }

    if (sallebainInput.value === "") {
        sallebainInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = sallebainInput;
        }
    }

    if (typePlanSelect.value === "") {
        typePlanSelect.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = typePlanSelect;
        }
    }

    if (paysSelect.value === "") {
        paysSelect.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = paysSelect;
        }
    }

    if (villeSelect.value === "") {
        villeSelect.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = villeSelect;
        }
    }

    var selectedCountry = paysSelect.value;
    var numberLimit = countryNumberLimits[selectedCountry];
    var phoneValue = phoneInput.value.replace(/\D/g, '');

    if (phoneValue === "") {
        phoneInput.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = phoneInput;
        }
    }

    if (numWhatsapp.value === "") {
        numWhatsapp.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
          firstErrorElement = numWhatsapp;
        }
    }

    if (image1Input.value === "") {
        image1Input.classList.add("error-field");
        hasErrors = true;
        if (!firstErrorElement) {
            firstErrorElement = image1Input;
        }
    }

    if (hasErrors) {
        errorMessage.textContent = "Veuillez remplir tous les champs requis.";

        alert("Veuillez vérifier les champs du formulaire et corriger les erreurs.");

        if (firstErrorElement) {
        firstErrorElement.scrollIntoView({ behavior: "smooth", block: "start" });
        }
        return;
    }


    if (emailInput.value !== confirmEmailInput.value) {
      confirmEmailInput.classList.add("error-field");
      errorMessage.textContent = "Email confirmation does not match.";
      return;
    }


    errorMessage.textContent = "";

    submitButton.disabled = true;
    const loadingIcon = document.createElement("i");
    loadingIcon.classList.add("fa-solid", "fa-spinner", "fa-spin");

    submitButton.disabled = true;
    submitButton.textContent = "";
    submitButton.appendChild(loadingIcon);

    var form = document.getElementById("myForm");

    var formData = new FormData(form);

    var xhr = new XMLHttpRequest();
    xhr.open("POST", "service/submit.php", true);
    xhr.onreadystatechange = function () {
    if (xhr.readyState === 4 && xhr.status === 200) {
       var successMessage = document.getElementById("success-message");
       successMessage.style.display = "block";

       var formContainer = document.getElementById("form-container");
       formContainer.style.display = "none";

       window.scrollTo({ top: 0, behavior: 'smooth' });
   }
 };
xhr.send(formData);
}

submitButton.addEventListener("click", validateForm);

</script>
<br><br><br><br>
</div>
<div id="success-message" style="display:none">
<br><br><br><br>
<i class="fas fa-check"></i><h3>Annonce publiée avec succès</h3><p>Merci d'avoir publié votre annonce! Retournez à la <a href="/">page d'accueil</a>.</p>
</div>
</div>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>