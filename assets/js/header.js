document.addEventListener('DOMContentLoaded', function() {
    const selectedCountry = document.querySelector('.selected-country');
    const dropdownContent = document.querySelector('.dropdown-ctr-content');
    const dropdownOptions = document.querySelectorAll('.dropdown-poption');

    const countryMap = {
        'mr': 'Mauritanie',
        'sn': 'Sénégal',
        'cd': 'Congo',
        'ml': 'Mali',
        'ne': 'Niger',
        'ci': "Côte d'Ivoire",
        'cm': 'Cameroun'
    };    

    function setCookie(name, value, days) {
        let expires = "";
        if (days) {
            const date = new Date();
            date.setTime(date.getTime() + (days*24*60*60*1000));
            expires = "; expires=" + date.toUTCString();
        }
        document.cookie = name + "=" + (value || "")  + expires + "; path=/";
    }

    function getCookie(name) {
        const nameEQ = name + "=";
        const ca = document.cookie.split(';');
        for(let i=0;i < ca.length;i++) {
            let c = ca[i];
            while (c.charAt(0)==' ') c = c.substring(1,c.length);
            if (c.indexOf(nameEQ) == 0) return c.substring(nameEQ.length,c.length);
        }
        return null;
    }

    function handleCountrySelection(flag, name) {

        setCookie('selected_country', flag, 30);

        fetch('/api/set_country.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ country: flag })
        })
        .then(response => response.json())
        .then(data => {
            console.log('Country set in session:', data);
        })
        .catch((error) => {
            console.error('Error:', error);
        });
    }

    selectedCountry.addEventListener('click', (e) => {
        e.stopPropagation(); 
        dropdownContent.style.display = dropdownContent.style.display === 'block' ? 'none' : 'block';
    });

    dropdownOptions.forEach(option => {
        option.addEventListener('click', () => {
            const selectedFlag = option.dataset.flag;
            const selectedName = option.dataset.name;
            handleCountrySelection(selectedFlag, selectedName);
            dropdownContent.style.display = 'none';
            location.reload();
        });
    });

    document.addEventListener('click', (event) => {
        if (!event.target.closest('.country-select')) {
            dropdownContent.style.display = 'none';
        }
    });

    const savedCountry = getCookie('selected_country');
    if (savedCountry) {

        const countryName = countryMap[savedCountry] || 'Pays';
        selectedCountry.innerHTML = `<img class="h-ctr-flag" src="/assets/web-img/flag/${savedCountry}.svg" alt="Drapeau de ${countryName}" />`;

        fetch('/api/check_session_country.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ country: savedCountry })
        })
        .then(response => response.json())
        .then(data => {
            if (!data.sessionSet) {
                handleCountrySelection(savedCountry, countryMap[savedCountry]);
                location.reload();
            }
        })
        .catch((error) => {
            console.error('Error checking session:', error);
        });
    }

    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.has('pays')) {
        const pays = urlParams.get('pays');
        
        if (countryMap.hasOwnProperty(pays)) {
            urlParams.delete('pays');  

            handleCountrySelection(pays, countryMap[pays]);

            const newUrl = window.location.pathname + '?' + urlParams.toString();
            window.history.replaceState(null, '', newUrl);
            location.reload();
        } else urlParams.delete('pays');  
    }
});

document.addEventListener('DOMContentLoaded', function() {
    function toggleDropdown(event) {
        const icon = event.target;
        const dropdown = icon.closest('.dropdown');
        const dropdownContent = dropdown.querySelector('.dropdown-content');

        dropdownContent.classList.toggle('active');
        
        document.addEventListener('click', function(event) {
            if (!dropdown.contains(event.target) && !icon.contains(event.target)) {
                dropdownContent.classList.remove('active');
            }
        }, { once: true });
    }

    document.querySelectorAll('.icn-drp').forEach(function(icon) {
        icon.addEventListener('click', function(event) {
            event.stopPropagation(); 
            toggleDropdown(event);
        });
    });

    document.addEventListener('click', function() {
        document.querySelectorAll('.dropdown-content').forEach(function(dropdownContent) {
            dropdownContent.classList.remove('active');
        });
    });
});

const menuToggle=document.querySelector(".menu-toggle"),menu=document.querySelector(".menu");menuToggle.addEventListener("click",(function(){menu.style.display="none"===menu.style.display||""===menu.style.display?"block":"none"}))
