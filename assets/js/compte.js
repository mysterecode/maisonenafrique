function shareProperty(a) {
    // Create the share container
    let e = document.createElement("div");
    e.className = "share_social_media";
    e.id = "share_social_media";
    e.innerHTML = `
    <div class="social_media_div" id="share_sc_url">
        <div class="social_media_div_title">
            <h2 class="heading_content">Partager</h2>
            <span class="close_social_media" onclick="closeShareContainer()">&times;</span>
        </div>
        <hr style="border:1px solid #ccc">
        <div>Partagez cette annonce via</div><br>
        <div class="sh-social-icon-c">
            <a href="https://www.facebook.com/sharer/sharer.php?u=${a}" class="social_media_link" rel="nofollow" target="_blank">
                <div class="social_media_el">
                    <i class="fab fa-facebook"></i>
                    <span class="sm_txt hidden">Facebook</span>
                </div>
            </a>
            <a href="https://twitter.com/share?url=${a}" class="social_media_link" rel="nofollow" target="_blank">
                <div class="social_media_el">
                    <i class="fab fa-twitter"></i>
                    <span class="sm_txt hidden">Twitter</span>
                </div>
            </a>
            <a href="https://wa.me/?text=${a}" class="social_media_link" rel="nofollow" target="_blank">
                <div class="social_media_el">
                    <i class="fab fa-whatsapp"></i>
                    <span class="sm_txt hidden">Whatsapp</span>
                </div>
            </a>
            <a href="https://t.me/share/url?url=${a}" class="social_media_link" rel="nofollow" target="_blank">
                <div class="social_media_el">
                    <i class="fab fa-telegram"></i>
                    <span class="sm_txt hidden">Telegram</span>
                </div>
            </a>
        </div>
        <br>
        <span class="sm_txt" style="display:flex">Lien vers la page &nbsp;</span>
        <div class="page_link" id="page-link-c">
            <span id="page_url_link">${a}</span>
            <i class="fa fa-clone" id="copy-p-u-l-icon" onclick="copyPageLink()"></i>
        </div>
    </div>
    `;

    document.body.appendChild(e);
    e.style.display = "flex";

    // Delay adding the event listener to avoid immediate closure
    setTimeout(() => {
        document.addEventListener("click", handleOutsideClick);
    }, 0);
}

// Copy URL to Clipboard and Show Temporary Feedback
function copyPageLink() {
    const pageUrlLink = document.getElementById("page_url_link");
    const pageLinkContainer = document.getElementById("page-link-c");

    // Create a temporary text area to hold the URL for copying
    const tempInput = document.createElement("textarea");
    tempInput.value = pageUrlLink.textContent;
    document.body.appendChild(tempInput);
    tempInput.select();
    document.execCommand("copy");
    document.body.removeChild(tempInput);

    // Display temporary feedback
    const originalText = pageUrlLink.textContent;
    pageUrlLink.textContent = "Copié !"; // Temporary feedback text in French
    pageLinkContainer.style.backgroundColor = "#007bff"; // Blue background
    pageLinkContainer.style.color = "#fff"; // White text color

    // Revert back to the original state after a few seconds
    setTimeout(() => {
        pageUrlLink.textContent = originalText; // Original URL text
        pageLinkContainer.style.backgroundColor = ""; // Remove background color
        pageLinkContainer.style.color = ""; // Remove text color
    }, 2000); // 2 seconds
}

function closeShareContainer() {
    let a = document.getElementById("share_social_media");
    a && a.remove();
    document.removeEventListener("click", handleOutsideClick);
}

function handleOutsideClick(event) {
    const socialMediaDiv = document.getElementById("share_sc_url");

    // Check if the click happened outside the social media div
    if (socialMediaDiv && !socialMediaDiv.contains(event.target)) {
        closeShareContainer();
    }
}


function ShowDeleteContainer(a) {
    // Create the share container
    let e = document.createElement("div");
    e.className = "d-confirmation-popup";
    e.id = "delete-confirmation-popup";
    e.innerHTML = `
    <div class="d-confirmation-content" id=d-confirmation-content>
        <h3>Confirmation</h3>
        <p>Que souhaitez-vous faire ?</p>
        <button id="d-deactivate-btn" onclick=deactivateListing(${a})>Désactiver</button>
        <button id="d-delete-btn" onclick=deleteProduct(${a})>Supprimer</button>
        <button id="d-cancel-delete-btn" onclick="closeLoginContainer()">Annuler</button>
    </div>
    `;

    document.body.appendChild(e);
    e.style.display = "flex";

    // Delay adding the event listener to avoid immediate closure
    setTimeout(() => {
        document.addEventListener("click", handleOutsideClick);
    }, 0);
}


function closeLoginContainer() {
    let a = document.getElementById("delete-confirmation-popup");
    a && a.remove();
    document.removeEventListener("click", handleOutsideClick);
}

function handleOutsideClick(event) {
    const DeleteDiv = document.getElementById("d-confirmation-content");

    // Check if the click happened outside the social media div
    if (DeleteDiv && !DeleteDiv.contains(event.target)) {
        closeLoginContainer();
    }
}

function deactivateListing(id) {
    let xhr = new XMLHttpRequest();
    xhr.open("POST", "service/desactivate-listing.php", true); 
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE && xhr.status === 200) {
            window.location.reload();
        }
    };
    xhr.send("id=" + encodeURIComponent(id)); 
}


function deleteProduct(a){
    let e=new XMLHttpRequest;
    e.open("POST","service/delete-listings.php",!0),
    e.setRequestHeader("Content-Type","application/x-www-form-urlencoded"),
    e.onreadystatechange=function(){
        e.readyState===XMLHttpRequest.DONE&&200===e.status&&window.location.reload()
    },

    e.send("id="+encodeURIComponent(a))
}

function activatedProprety(id){
    let xhr = new XMLHttpRequest();
    xhr.open("POST", "service/activate-listing.php", true); 
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE && xhr.status === 200) {
            window.location.reload();
        }
    };
    xhr.send("id=" + encodeURIComponent(id));
}