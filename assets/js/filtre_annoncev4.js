function toggleFiltreContainer() { 
    var e = document.getElementById("filtre-container"); 
    e.style.display = "none" === e.style.display || "" === e.style.display ? "flex" : "none" 
}

const typeplanCheckboxes = document.querySelectorAll("#typeplan-mobile .typeplan"), 
typesejourCheckboxes = document.querySelectorAll("#typesejour-mobile .typesejour"), 
chambreCheckboxes = document.querySelectorAll("#chambre-mobile .chambre"), 
salleDeBainCheckboxes = document.querySelectorAll("#salledebain-mobile .salledebain"), 
filtreBtn = document.getElementById("filtre-btn"); 

function updateFilters() { 
    let e = Array.from(document.querySelectorAll("#type-de-bien-mobile .tb-input:checked")).map(e => e.value),
    t = document.getElementById("min-mobile").value, 
    l = document.getElementById("max-mobile").value, 
    a = document.querySelector("#typeplan-mobile .typeplan.selected")?.textContent || "Tout", 
    r = document.querySelector("#chambre-mobile .chambre.selected")?.textContent || "Tout", 
    n = document.querySelector("#salledebain-mobile .salledebain.selected")?.textContent || "Tout",
        
        // Capture superficie inputs
    minSurface = document.getElementById("min-surface-mobile").value || "0", 
    maxSurface = document.getElementById("max-surface-mobile").value || "0",
    // Capture selected equipements
    equipements = Array.from(document.querySelectorAll("#equipement-mobile .equipement:checked")).map(e => e.value);

    let typesejour = document.querySelector("#typesejour-mobile .typesejour.selected");
    let dataTypesejour = "";

    if (typesejour && a !== "Acheter") {
        dataTypesejour = typesejour.getAttribute('data-typesejour');
    } 

    updateUrlParameterMobile({ 
        typedebien: e.join("_"), 
        typeplan: a, 
        prixmin: t, 
        prixmax: l, 
        chambre: r, 
        salledebain: n, 
        superficie_min: minSurface, 
        superficie_max: maxSurface,
        equipements: equipements.join("_"),
        typesejour: dataTypesejour
    });
    
    location.reload(); 
}

function updateUrlParameterMobile(e) { 
    let t = new URL(window.location.href); 
    for (let [l, a] of (t.searchParams.delete("page"), Object.entries(e))) t.searchParams.set(l, a); 
    window.history.replaceState({}, document.title, t.href) 
} 

function toggleOption(e) { 
    let t = document.getElementById(e); 
    document.querySelectorAll(".option-d").forEach(t => { t.id !== e && (t.style.display = "none") }), 
    t.style.display = "none" === t.style.display || "" === t.style.display ? "block" : "none" 
} 

function handleBodyClick(e) { 
    let t = e.target, l = t.closest(".option-d"); 
    if (!t.closest(".option") && !l) { 
        e.stopPropagation(); document.querySelectorAll(".option-d").forEach(e => { e.style.display = "none" }) 
    } 
} 

function updateUrlParameter(e, t) { 
    let l = new URL(window.location.href); 
    l.searchParams.delete("page"), 
    l.searchParams.set(e, t), 
    window.history.replaceState({}, document.title, l.href) 
} 

function applyFilters(e) { 
    switch (e) { 
        case "typedebien": 
            updateUrlParameter("typedebien", 
            Array.from(document.querySelectorAll("#type-de-bien .tb-input:checked")).map(e => e.value).join("_")
            ); 
        break; 
        
        case "prix": 
            let t = document.getElementById("min").value, 
            l = document.getElementById("max").value; 
            updateUrlParameter("prixmin", t), updateUrlParameter("prixmax", l); 
        break; 
        
        case "chambre": 
            let a = document.querySelector("#chambre-container .chambre.selected");
             a && updateUrlParameter("chambre", a.textContent.trim()); 
        break; 
        
        case "salledebain": 
            let r = document.querySelector("#salle-de-bain-ctn .salledebain.selected"); 
            r && updateUrlParameter("salledebain", r.textContent.trim()); 
        break; 
        
        case "typeplan": 
            let n = document.querySelector("#typeplan .typeplan.selected"); 
            n && updateUrlParameter("typeplan", n.textContent.trim()); 
        break; 

        case "typesejour": 
        let typesejour = document.querySelector("#typesejour .typesejour.selected");
        let b = document.querySelector("#typeplan .typeplan.selected").textContent.trim(); 
        if (typesejour && b !== "Acheter") {
            let dataTypesejour = typesejour.getAttribute('data-typesejour');
            updateUrlParameter("typesejour", dataTypesejour);
          }
        break;

        case "superficie": 
            let minSurface = document.getElementById("min-surface").value,
            maxSurface = document.getElementById("max-surface").value;
            updateUrlParameter("superficieMin", minSurface), updateUrlParameter("superficieMax", maxSurface); 
        break;

        case "equipements":
            let equipementsSelected = Array.from(document.querySelectorAll("#equipements .equipement:checked"))
                                  .map(e => e.value)
                                  .join("_");
            updateUrlParameter("equipements", equipementsSelected);
        break;

        
    }

    location.reload();
} 

function applySearchFilter() { 
    let e = document.getElementById("search").value.trim(); 
    "" !== e ? updateUrlParameter("search", e) : updateUrlParameter("search", ""),
    location.reload() 
} 

typeplanCheckboxes.forEach(e => { e.addEventListener("click", () => { 
    typeplanCheckboxes.forEach(e => e.classList.remove("selected")), 
    e.classList.add("selected") 
        
    if (e.getAttribute('data-typeplan') === 'Louer') {
        document.getElementById('typesejour-mobile').classList.remove('hide');
    } else {
        document.getElementById('typesejour-mobile').classList.add('hide');
        // Remove typesejour from URL if "Acheter" is selected
        updateUrlParameter('typesejour', '');
    }
}) }), 

typesejourCheckboxes.forEach(e => { e.addEventListener("click", () => { 
    typesejourCheckboxes.forEach(e => e.classList.remove("selected")), 
    e.classList.add("selected") 
}) }), 

chambreCheckboxes.forEach(e => { e.addEventListener("click", () => { 
    chambreCheckboxes.forEach(e => e.classList.remove("selected")), e.classList.add("selected") 
}) }), 

salleDeBainCheckboxes.forEach(e => { e.addEventListener("click", () => { 
    salleDeBainCheckboxes.forEach(e => e.classList.remove("selected")), e.classList.add("selected") 
}) }), 


filtreBtn.addEventListener("click", updateFilters), 

window.innerWidth > 1100 && (

document.body.addEventListener("click", handleBodyClick), 
    
document.querySelectorAll(".option-d").forEach(e => { 
    e.addEventListener("click", function (e) { e.stopPropagation() }) 
}), 

document.getElementById("f-p-type-de-bien").addEventListener("click", function () { 
    applyFilters("typedebien") 
}), 

document.getElementById("f-p-prix").addEventListener("click", function () { applyFilters("prix") }), 

document.querySelectorAll("#chambre-container .chambre").forEach(function (e) { 
    e.addEventListener("click", function () { 
    document.querySelectorAll("#chambre-container .chambre").forEach(function (e) { 
    e.classList.remove("selected") 
    }), 
    this.classList.add("selected") 
}) 
}), 

document.getElementById("f-p-chambre").addEventListener("click", function () { applyFilters("chambre") }), 

document.querySelectorAll("#critere .typeplan").forEach(function (e) { 
    e.addEventListener("click", function () { 
    document.querySelectorAll("#critere .typeplan").forEach(function (e) { 
        e.classList.remove("selected") 
    }), 
    
    this.classList.add("selected");
    
    if (e.getAttribute('data-typeplan') === 'Louer') {
        document.getElementById('typesejour').classList.remove('hide');
    } else {
        document.getElementById('typesejour').classList.add('hide');
        // Remove typesejour from URL if "Acheter" is selected
        updateUrlParameter('typesejour', '');
    }
}) 
}), 

document.querySelectorAll("#typesejour .typesejour").forEach(function (e) { 
    e.addEventListener("click", function () { 
    document.querySelectorAll("#typesejour .typesejour").forEach(function (e) { 
        e.classList.remove("selected") 
    }), 
    
    this.classList.add("selected") 
}) 
}), 


document.getElementById("f-p-salledebain").addEventListener("click", function () { applyFilters("salledebain") }), 

document.querySelectorAll("#salle-de-bain-ctn .salledebain").forEach(function (e) { 
    e.addEventListener("click", function () { 
        document.querySelectorAll("#salle-de-bain-ctn .salledebain").forEach(function (e) { 
        e.classList.remove("selected") 
    }), 
    this.classList.add("selected") }) 
}), 

document.getElementById("f-p-critere").addEventListener("click", function () { 
    applyFilters("typeplan");
    applyFilters("typesejour");
    applyFilters("superficie");
    applyFilters("equipements");
})), 

document.getElementById("search-btn").addEventListener("click", function () { 
    applySearchFilter() 
}), 
    
document.getElementById("search").addEventListener("keypress", function (e) { 13 === e.keyCode && (
    applySearchFilter(), 
e.preventDefault()) 
});

document.getElementById("f-p-reset").addEventListener("click", function () {
    // Get the current URL and its parameters
    let url = new URL(window.location.href);
    
    // Get the value of the 'search' parameter, if it exists
    let searchParam = url.searchParams.get('search');
    
    // Remove all parameters
    url.search = "";  // This clears all the URL parameters
    
    // If 'search' parameter exists, add it back
    if (searchParam) {
        url.searchParams.set('search', searchParam);
    }

    // Reload the page with only the 'search' parameter in the URL
    window.location.href = url.toString();
});



document.getElementById("filtre-reset").addEventListener("click", function () {
    // Get the current URL and its parameters
    let url = new URL(window.location.href);
    
    // Get the value of the 'search' parameter, if it exists
    let searchParam = url.searchParams.get('search');
    
    // Remove all parameters
    url.search = "";  // This clears all the URL parameters
    
    // If 'search' parameter exists, add it back
    if (searchParam) {
        url.searchParams.set('search', searchParam);
    }

    // Reload the page with only the 'search' parameter in the URL
    window.location.href = url.toString();
});


document.getElementById('sort-options').addEventListener('change', function() {
    let selectedSort = this.value;
    let currentUrl = window.location.href;
    let newUrl = new URL(currentUrl);
    
    // Update the 'sort' parameter in the URL
    newUrl.searchParams.set('sort', selectedSort);
    
    // Redirect to the new URL with the selected sort
    window.location.href = newUrl;
});
