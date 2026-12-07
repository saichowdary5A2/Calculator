<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ShopNest · Mobiles, Laptops & Clothes</title>
  <!-- Font Awesome for icons (optional, for style) -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    }

    body {
      background: #f5f7fb;
      padding: 2rem 1.5rem;
    }

    .container {
      max-width: 1400px;
      margin: 0 auto;
    }

    /* Header */
    .header {
      text-align: center;
      margin-bottom: 3rem;
    }

    .header h1 {
      font-size: 2.8rem;
      font-weight: 700;
      color: #1e2b3c;
      letter-spacing: -0.5px;
    }

    .header h1 i {
      color: #ff6b6b;
      margin: 0 0.5rem;
    }

    .header p {
      color: #4a5b6e;
      font-size: 1.2rem;
      margin-top: 0.5rem;
    }

    /* Section styling */
    .section {
      background: #ffffff;
      border-radius: 28px;
      padding: 1.8rem 2rem 2.2rem;
      margin-bottom: 3.5rem;
      box-shadow: 0 12px 30px rgba(0, 0, 0, 0.05);
      transition: all 0.2s ease;
    }

    .section-header {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 1.8rem;
      border-bottom: 2px solid #eef2f7;
      padding-bottom: 1rem;
    }

    .section-header h2 {
      font-size: 2rem;
      font-weight: 600;
      color: #1e2b3c;
    }

    .section-header i {
      font-size: 2rem;
      color: #ff6b6b;
      background: #fff0f0;
      padding: 8px 10px;
      border-radius: 16px;
    }

    /* Product grid */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(190px, 1fr));
      gap: 1.8rem;
    }

    /* Product card */
    .product-card {
      background: #fafbfd;
      border-radius: 22px;
      padding: 1.2rem 0.8rem 1.4rem;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
      border: 1px solid #e9eef3;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
    }

    .product-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 18px 28px -8px rgba(0, 20, 40, 0.15);
      border-color: #cddae9;
      background: #ffffff;
    }

    .product-img {
      width: 100%;
      height: 140px;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 1rem;
      background: #ffffff;
      border-radius: 18px;
      padding: 0.4rem;
    }

    .product-img img {
      max-width: 100%;
      max-height: 100%;
      object-fit: contain;
      border-radius: 12px;
      transition: transform 0.2s;
    }

    .product-card:hover .product-img img {
      transform: scale(1.02);
    }

    .product-name {
      font-weight: 600;
      font-size: 1rem;
      color: #1e2b3c;
      margin-bottom: 0.5rem;
      line-height: 1.35;
      min-height: 2.6rem;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .product-price {
      font-weight: 700;
      font-size: 1.2rem;
      color: #0f2b3c;
      background: #eef5ff;
      padding: 0.3rem 1rem;
      border-radius: 40px;
      display: inline-block;
      letter-spacing: 0.3px;
      margin-top: 0.4rem;
      border: 1px solid #d7e5f5;
    }

    .product-price::before {
      content: '₹ ';
      font-size: 1rem;
      font-weight: 500;
      color: #3d5a7a;
    }

    /* tiny badge for fun */
    .badge {
      font-size: 0.7rem;
      background: #ff6b6b10;
      color: #ff6b6b;
      padding: 4px 10px;
      border-radius: 50px;
      font-weight: 600;
      margin-top: 8px;
      letter-spacing: 0.3px;
      border: 1px solid #ffd9d9;
    }

    /* Responsive */
    @media (max-width: 700px) {
      body { padding: 1.2rem 0.8rem; }
      .section { padding: 1.2rem 1rem; }
      .section-header h2 { font-size: 1.6rem; }
      .product-grid { grid-template-columns: repeat(auto-fill, minmax(150px, 1fr)); gap: 1rem; }
      .product-img { height: 110px; }
      .product-name { font-size: 0.85rem; }
      .product-price { font-size: 1rem; padding: 0.2rem 0.8rem; }
    }

    @media (max-width: 450px) {
      .product-grid { grid-template-columns: 1fr 1fr; }
      .product-name { font-size: 0.8rem; min-height: 2.2rem; }
    }

    /* footer note */
    .footer-note {
      text-align: center;
      margin-top: 1.5rem;
      font-size: 0.9rem;
      color: #778b9c;
    }
  </style>
</head>
<body>
<div class="container">
  <!-- Header -->
  <div class="header">
    <h1><i class="fas fa-store"></i> ShopNest <i class="fas fa-tag"></i></h1>
    <p>Mobiles · Laptops · Clothes — all in INR</p>
  </div>

  <!-- ========== MOBILES SECTION ========== -->
  <div class="section" id="mobiles-section">
    <div class="section-header">
      <i class="fas fa-mobile-alt"></i>
      <h2>Mobiles</h2>
    </div>
    <div class="product-grid" id="mobiles-grid">
      <!-- 10 mobile products will be injected by JavaScript -->
    </div>
  </div>

  <!-- ========== LAPTOPS SECTION ========== -->
  <div class="section" id="laptops-section">
    <div class="section-header">
      <i class="fas fa-laptop"></i>
      <h2>Laptops</h2>
    </div>
    <div class="product-grid" id="laptops-grid">
      <!-- 10 laptop products injected via JS -->
    </div>
  </div>

  <!-- ========== CLOTHES SECTION ========== -->
  <div class="section" id="clothes-section">
    <div class="section-header">
      <i class="fas fa-tshirt"></i>
      <h2>Clothes</h2>
    </div>
    <div class="product-grid" id="clothes-grid">
      <!-- 10 clothing products injected via JS -->
    </div>
  </div>

  <div class="footer-note">
    <i class="fas fa-rupee-sign"></i> All prices are in Indian Rupees (INR)
  </div>
</div>

<script>
  (function() {
    // -----------------------------------------------------------------
    // 1. PRODUCT DATA – exactly 10 per category, with INR prices
    // -----------------------------------------------------------------

    // ----- MOBILES (10) -----
    const mobiles = [
      { name: "iPhone 15", price: 79900, img: "https://images.unsplash.com/photo-1696446701796-da61225697cc?w=200&h=200&fit=crop&auto=format" },
      { name: "Samsung Galaxy S24", price: 74999, img: "https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=200&h=200&fit=crop&auto=format" },
      { name: "OnePlus 12", price: 64999, img: "https://images.unsplash.com/photo-1678911820864-e2c567c655d7?w=200&h=200&fit=crop&auto=format" },
      { name: "Google Pixel 8", price: 59999, img: "https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=200&h=200&fit=crop&auto=format" },
      { name: "Redmi Note 13 Pro", price: 23999, img: "https://images.unsplash.com/photo-1595941069915-4ebc5197c14a?w=200&h=200&fit=crop&auto=format" },
      { name: "Realme 12 Pro+", price: 27999, img: "https://images.unsplash.com/photo-1580910051074-3eb694886505?w=200&h=200&fit=crop&auto=format" },
      { name: "Nothing Phone (2a)", price: 25999, img: "https://images.unsplash.com/photo-1659080742221-1d5e4e18c68e?w=200&h=200&fit=crop&auto=format" },
      { name: "Vivo V30 Pro", price: 41999, img: "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=200&h=200&fit=crop&auto=format" },
      { name: "Motorola Edge 50", price: 32999, img: "https://images.unsplash.com/photo-1589492477829-5e65395b66cc?w=200&h=200&fit=crop&auto=format" },
      { name: "iQOO Z9", price: 19999, img: "https://images.unsplash.com/photo-1601944179066-29786cb9d32a?w=200&h=200&fit=crop&auto=format" }
    ];

    // ----- LAPTOPS (10) -----
    const laptops = [
      { name: "MacBook Air M3", price: 114900, img: "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=200&h=200&fit=crop&auto=format" },
      { name: "Dell XPS 13", price: 129990, img: "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=200&h=200&fit=crop&auto=format" },
      { name: "HP Spectre x360", price: 139999, img: "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=200&h=200&fit=crop&auto=format" },
      { name: "Lenovo ThinkPad X1", price: 149900, img: "https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=200&h=200&fit=crop&auto=format" },
      { name: "Asus ROG Zephyrus", price: 165990, img: "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=200&h=200&fit=crop&auto=format" },
      { name: "Acer Aspire 5", price: 54990, img: "https://images.unsplash.com/photo-1588702547919-26089e690ecc?w=200&h=200&fit=crop&auto=format" },
      { name: "MSI Gaming GF63", price: 79990, img: "https://images.unsplash.com/photo-1629131726692-1accd0c53ce0?w=200&h=200&fit=crop&auto=format" },
      { name: "Microsoft Surface Laptop 5", price: 107999, img: "https://images.unsplash.com/photo-1587614382346-4ec70e388b28?w=200&h=200&fit=crop&auto=format" },
      { name: "Razer Blade 15", price: 199900, img: "https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=200&h=200&fit=crop&auto=format" },
      { name: "Samsung Galaxy Book3", price: 98990, img: "https://images.unsplash.com/photo-1588702547923-7093a6c3ba33?w=200&h=200&fit=crop&auto=format" }
    ];

    // ----- CLOTHES (10) -----
    const clothes = [
      { name: "Men's Cotton T-Shirt", price: 899, img: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=200&h=200&fit=crop&auto=format" },
      { name: "Women's Denim Jacket", price: 2499, img: "https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=200&h=200&fit=crop&auto=format" },
      { name: "Slim Fit Jeans", price: 1799, img: "https://images.unsplash.com/photo-1542272604-787c3835535d?w=200&h=200&fit=crop&auto=format" },
      { name: "Formal Shirt", price: 1499, img: "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=200&h=200&fit=crop&auto=format" },
      { name: "Summer Floral Dress", price: 1999, img: "https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=200&h=200&fit=crop&auto=format" },
      { name: "Hooded Sweatshirt", price: 1699, img: "https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=200&h=200&fit=crop&auto=format" },
      { name: "Chino Trousers", price: 1299, img: "https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=200&h=200&fit=crop&auto=format" },
      { name: "Sports Track Pants", price: 999, img: "https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=200&h=200&fit=crop&auto=format" },
      { name: "Women's Blazer", price: 2999, img: "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=200&h=200&fit=crop&auto=format" },
      { name: "Casual Sneakers (Unisex)", price: 2199, img: "https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=200&h=200&fit=crop&auto=format" }
    ];

    // -----------------------------------------------------------------
    // 2. RENDER FUNCTION
    // -----------------------------------------------------------------
    function renderProducts(category, containerId) {
      const grid = document.getElementById(containerId);
      if (!grid) return;

      // Clear any placeholder
      grid.innerHTML = '';

      category.forEach(product => {
        const card = document.createElement('div');
        card.className = 'product-card';

        // Image container
        const imgDiv = document.createElement('div');
        imgDiv.className = 'product-img';
        const img = document.createElement('img');
        img.src = product.img;
        img.alt = product.name;
        img.loading = 'lazy';   // lazy-load for performance
        img.onerror = function() {
          // Fallback if image fails (optional)
          this.src = 'https://via.placeholder.com/150?text=Image';
        };
        imgDiv.appendChild(img);

        // Name
        const nameDiv = document.createElement('div');
        nameDiv.className = 'product-name';
        nameDiv.textContent = product.name;

        // Price (INR formatting with commas)
        const priceDiv = document.createElement('div');
        priceDiv.className = 'product-price';
        // Format number with Indian comma style (e.g., 79,900)
        priceDiv.textContent = product.price.toLocaleString('en-IN');

        // Optional tiny badge (just for visual)
        const badge = document.createElement('div');
        badge.className = 'badge';
        badge.textContent = 'Free delivery';

        // Append all
        card.appendChild(imgDiv);
        card.appendChild(nameDiv);
        card.appendChild(priceDiv);
        card.appendChild(badge);

        grid.appendChild(card);
      });
    }

    // -----------------------------------------------------------------
    // 3. INITIALIZE ALL SECTIONS
    // -----------------------------------------------------------------
    renderProducts(mobiles, 'mobiles-grid');
    renderProducts(laptops, 'laptops-grid');
    renderProducts(clothes, 'clothes-grid');

  })();
</script>

<!-- Note: Images are sourced from Unsplash (free to use) with dynamic sizing.
     They are relevant to each category and load quickly. -->
</body>
</html>
