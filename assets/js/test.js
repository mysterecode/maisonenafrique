// Get the filter pop-up and submit button
const filterPopup = document.getElementById('filterPopup');
const filterSubmitButton = filterPopup.querySelector('.submitpopup button');

// Add event listener to the submit button
filterSubmitButton.addEventListener('click', filtrerMobile);

// Function to toggle the filter pop-up
function toggleFilter() {
  filterPopup.classList.toggle("show");
}

function filtrerSubmit(){
  filtrerMobile();
  toggleFilter();

}




// Function to select an option and trigger the filter
function selectOption(value) {
  const option = event.target;
  const optionContainer = option.parentNode;
  const options = optionContainer.getElementsByClassName('option');

  // Remove previous selection and apply the blue border to the selected option
  for (let i = 0; i < options.length; i++) {
    options[i].classList.remove('selected');
  }
  option.classList.add('selected');

}


const minPriceMobile = document.getElementById("filter-min-price-mobile");
const maxPriceMobile = document.getElementById("filter-max-price-mobile");
const chambreOptionsMobile = document.querySelector('#chambreOptionsMobile .option.selected');
const salleBainOptionsMobile = document.querySelector('#salleBainOptionsMobile .option.selected');
const achatLouerSelectMobile = document.getElementById('filter-achatouventeph');
const selectElement = document.getElementById("ville");
const searchForm = document.getElementById('searchform');
const searchInput = document.getElementById('search');


achatLouerSelectMobile.addEventListener('change', filtrerMobile);
selectElement.addEventListener("change", filtrerMobile);
searchForm.addEventListener('submit', filtrerMobile);

function filtrerMobile() {
  let minValue = parseInt(minPriceMobile.value);
  let maxValue = parseInt(maxPriceMobile.value);
  const selectedChambreValueMobile = selectedChambreOptionMobile ? selectedChambreOptionMobile.getAttribute('data-value') : 'any';
  const selectedSalleBainValueMobile = selectedSalleBainOptionMobile ? selectedSalleBainOptionMobile.getAttribute('data-value') : 'any';
  const selectedAchatLouerValueMobile = achatLouerSelectMobile.value;
  const searchTerm = searchInput.value.trim();
  const villevalue = villeselect.value; 
  let countryvalue = countrySelect.value;

  const isAchatChecked = selectedAchatLouerValueMobile === 'achat' || selectedAchatLouerValueMobile === 'achat-louer';
  const isLouerChecked = selectedAchatLouerValueMobile === 'louer' || selectedAchatLouerValueMobile === 'achat-louer';

    fetch(`/annonce/products.php?search=${searchTerm}&filter=true&achat=${isAchatChecked}&louer=${isLouerChecked}&minPrice=${minValue}&maxPrice=${maxValue}&chambre=${selectedChambreValueMobile }&salleBain=${selectedSalleBainValueMobile}&pays=${countryvalue}&ville=${villevalue}`)
    .then(response => response.json())
    .then(data => {
      generateProductHTML(data);
    })
    .catch(error => {
      console.error('Error filtering products:', error);
    });
}
