
// ==========================================
// TECHSTORE DZ - PRODUCTS
// ==========================================

// Adresse du backend
const BASE_URL = "http://localhost/ecommerce";

// Chemins des images
const ROOT = new URL("../", document.currentScript.src).href;
const DEFAULT_IMAGE = `${ROOT}images/default-product.svg`;

// Images des produits
const PRODUCT_IMAGES = {
  1: "01-smartphone-a.png",
  2: "02-pc-portable-b.png",
  3: "03-souris-sans-fil.png",
  4: "04-casque-audio-bluetooth.png",
  5: "05-hp-laptop-15.png",
  6: "06-lenovo-ideapad-3.avif",
  7: "07-dell-latitude-5420.png",
  8: "08-clavier-gaming-rgb.png",
  9: "09-souris-logitech-g102.png",
  10: "10-ram-kingston-8gb.png",
  11: "11-ssd-samsung-1tb.png",
  12: "12-routeur-tp-link.png",
  13: "13-imprimante-hp-deskjet.png",
  14: "14-casque-gaming-logitech.png",
  15: "15-asus-vivobook-15.png",
  16: "16-hp-pavilion-14.png",
  17: "17-acer-aspire-5.png",
  18: "18-lenovo-thinkpad-e14.png",
  19: "19-samsung-galaxy-a55.png",
  20: "20-xiaomi-redmi-note-13.png",
  21: "21-iphone-13.png",
  22: "22-logitech-k120.png",
  23: "23-logitech-m185.png",
  24: "24-razer-deathadder-essential.png",
  25: "25-ecran-samsung-24-pouces.png",
  26: "26-webcam-logitech-c270.png",
  27: "27-intel-core-i5-12400f.png",
  28: "28-carte-graphique-gtx-1660.png",
  29: "29-ram-corsair-16gb.png",
  30: "30-carte-mere-asus-b550.png",
  31: "31-kingston-ssd-480gb.png",
  32: "32-disque-dur-seagate-2tb.png",
  33: "33-tp-link-archer-c6.png",
  34: "34-support-pc-portable.png",
  35: "35-samsung-galaxy-a55.png"
};

const $ = (id) => document.getElementById(id);

let allProducts = [];
let categoryNames = {};

// ==========================================
// API
// ==========================================

async function getJSON(path) {
  const response = await fetch(`${BASE_URL}${path}`);

  if (!response.ok) {
    throw new Error(`Erreur HTTP ${response.status}`);
  }

  const data = await response.json();

  if (data && data.success === false) {
    throw new Error(data.message || "Erreur du serveur");
  }

  return data;
}

function toList(data) {
  if (Array.isArray(data)) return data;

  const list = Object.values(data || {}).find(Array.isArray);

  if (!list) {
    throw new Error("Format de réponse inattendu");
  }

  return list;
}

function toProduct(data) {
  if (data && data.nom !== undefined) return data;

  return Object.values(data || {}).find(
    (v) => v && v.nom !== undefined
  );
}

// ==========================================
// AFFICHAGE
// ==========================================

function element(tag, className, text) {
  const node = document.createElement(tag);

  if (className) {
    node.className = className;
  }

  if (text !== undefined) {
    node.textContent = text;
  }

  return node;
}

// ==========================================
// IMAGES
// ==========================================

function productImage(product) {
  const img = element("img");

  img.alt = product.nom || "Produit TechStore DZ";

  // 1. Image locale
  const localImage = PRODUCT_IMAGES[product.id]
    ? `${ROOT}images/products/${PRODUCT_IMAGES[product.id]}`
    : null;

  // 2. Image Backend
  const backendImage = product.image
    ? new URL(
        String(product.image).replace(/^\/+/, ""),
        `${BASE_URL}/`
      ).href
    : null;

  // 3. Default Image
  const images = [
    localImage,
    backendImage,
    DEFAULT_IMAGE
  ].filter(Boolean);

  let imageIndex = 0;

  img.onerror = () => {
    imageIndex++;

    if (imageIndex < images.length) {
      img.src = images[imageIndex];
    }
  };

  img.src = images[imageIndex];

  return img;
}

// ==========================================
// PRIX ET STOCK
// ==========================================

const formatPrice = (price) =>
  `${Number(price).toLocaleString("fr-DZ")} DA`;

const stockText = (stock) =>
  Number(stock) > 0
    ? `En stock : ${stock}`
    : "Rupture de stock";

// ==========================================
// MESSAGES
// ==========================================

function showStatus(message, isError = false) {
  $("status").textContent = message;
  $("status").classList.toggle("error", isError);
  $("status").hidden = !message;
  $("retry").hidden = !isError;
}

// ==========================================
// CARTE PRODUIT
// ==========================================

function createCard(product) {
  const card = element("article", "card");
  const body = element("div", "card-body");

  const link = element("a", "btn", "Voir les détails");

  link.href =
    `${ROOT}pages/product-details.html?id=${encodeURIComponent(product.id)}`;

  body.append(
    element("h3", "", product.nom)
  );

  const category = categoryNames[product.categorie_id];

  if (category) {
    body.append(element("small", "", category));
  }

  body.append(
    element("p", "price", formatPrice(product.prix)),
    element("p", "", stockText(product.stock)),
    link
  );

  card.append(productImage(product), body);

  return card;
}

// ==========================================
// RECHERCHE - FILTRE - TRI
// ==========================================

const normalize = (text) =>
  String(text || "")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

function applyFilters() {
  const query = normalize($("search").value.trim());
  const category = $("category").value;
  const sort = $("sort").value;

  const result = allProducts.filter((p) =>
    normalize(`${p.nom} ${p.description || ""}`).includes(query) &&
    (!category || String(p.categorie_id) === category)
  );

  const sorters = {
    recent: (a, b) =>
      String(b.date_ajout || "").localeCompare(
        String(a.date_ajout || "")
      ),

    "price-asc": (a, b) =>
      Number(a.prix) - Number(b.prix),

    "price-desc": (a, b) =>
      Number(b.prix) - Number(a.prix),

    name: (a, b) =>
      a.nom.localeCompare(b.nom, "fr")
  };

  result.sort(sorters[sort]);

  $("products").replaceChildren(
    ...result.map(createCard)
  );

  showStatus(
    result.length
      ? ""
      : "Aucun produit trouvé. Modifiez la recherche ou la catégorie."
  );
}

// ==========================================
// CATEGORIES
// ==========================================

async function loadCategories() {
  try {
    const categories = toList(
      await getJSON("/categories/list.php")
    );

    $("category").length = 1;

    categories.forEach((c) => {
      categoryNames[c.id] = c.nom;
      $("category").add(new Option(c.nom, c.id));
    });

  } catch (error) {
    console.error("Catégories :", error);
  }
}

// ==========================================
// CATALOGUE
// ==========================================

async function loadCatalogue() {
  showStatus("Chargement des produits…");

  try {
    const [data] = await Promise.all([
      getJSON("/products/list.php"),
      loadCategories()
    ]);

    allProducts = toList(data);

    applyFilters();

  } catch (error) {
    console.error(error);

    showStatus(
      `Impossible de charger les produits (${error.message}). Vérifiez que le serveur est démarré.`,
      true
    );
  }
}

// ==========================================
// DETAILS PRODUIT - GAMING DESIGN
// ==========================================

async function loadDetails() {
  const id = new URLSearchParams(location.search).get("id");

  // Vérification ID
  if (!/^\d+$/.test(id || "")) {
    showStatus(
      "Produit introuvable : retournez au catalogue et choisissez un produit.",
      true
    );

    $("retry").hidden = true;
    return;
  }

  showStatus("Chargement du produit…");

  try {
    // Récupération du produit depuis API
    const product = toProduct(
      await getJSON(`/products/details.php?id=${id}`)
    );

    if (!product) {
      throw new Error("Produit introuvable");
    }

    // ======================================
    // 1. PRODUCT IMAGE
    // ======================================

    const visual = element("div", "product-visual");

    visual.append(
      productImage(product)
    );

    // ======================================
    // 2. PRODUCT INFORMATION
    // ======================================

    const info = element("div", "product-main");

    info.append(
      element(
        "span",
        "product-kicker",
        "TECHSTORE / PRODUCT"
      ),

      element(
        "h2",
        "product-name",
        product.nom
      ),

      element(
        "p",
        "product-subtitle",
        "Discover your next gear"
      )
    );

    // ======================================
    // 3. OVERVIEW SECTION
    // ======================================

    const overview = element(
      "section",
      "detail-section"
    );

    overview.append(
      element(
        "span",
        "section-number",
        "01 / OVERVIEW"
      ),

      element(
        "h3",
        "",
        "Product overview"
      ),

      element(
        "p",
        "price",
        formatPrice(product.prix)
      )
    );

    // ======================================
    // 4. DESCRIPTION SECTION
    // ======================================

    const description = element(
      "section",
      "detail-section"
    );

    description.append(
      element(
        "span",
        "section-number",
        "02 / DESCRIPTION"
      ),

      element(
        "h3",
        "",
        "About this product"
      ),

      element(
        "p",
        "detail-description",
        product.description || "Aucune description disponible."
      )
    );

    // ======================================
    // 5. AVAILABILITY SECTION
    // ======================================

    const available = Number(product.stock) > 0;

    const availability = element(
      "section",
      "detail-section"
    );

    availability.append(
      element(
        "span",
        "section-number",
        "03 / AVAILABILITY"
      ),

      element(
        "h3",
        "",
        "Product availability"
      ),

      element(
        "p",
        available
          ? "stock-available"
          : "stock-unavailable",
        available
          ? "● AVAILABLE"
          : "● OUT OF STOCK"
      ),

      element(
        "p",
        "stock-detail",
        stockText(product.stock)
      )
    );

    // ======================================
    // 6. FINAL LAYOUT
    // ======================================

    const hero = element(
      "div",
      "details-hero"
    );

    hero.append(
      visual,
      info
    );

    const sections = element(
      "div",
      "details-sections"
    );

    sections.append(
      overview,
      description,
      availability
    );

    // Affichage final
    $("details").replaceChildren(
      hero,
      sections
    );

    // Mise à jour du titre
    document.title = `${product.nom} — TechStore DZ`;

    showStatus("");

  } catch (error) {
    console.error(error);

    showStatus(
      `Impossible d’afficher ce produit (${error.message}).`,
      true
    );
  }
}

// ==========================================
// DEMARRAGE
// ==========================================

if ($("products")) {

  // Catalogue
  $("search").addEventListener(
    "input",
    applyFilters
  );

  $("category").addEventListener(
    "change",
    applyFilters
  );

  $("sort").addEventListener(
    "change",
    applyFilters
  );

  $("retry").addEventListener(
    "click",
    loadCatalogue
  );

  loadCatalogue();

} else {

  // Product details
  $("retry").addEventListener(
    "click",
    loadDetails
  );

  loadDetails();

}
