<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - ArtNest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color: #FAF4EE;">

    <!-- Navbar Header -->
    <nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #5C3D2E;">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.jsp">🎨 ArtNest</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="index.jsp">Home</a>
                <a class="nav-link active" href="products.jsp">Products</a>
                <a class="nav-link" href="services.jsp">Services</a>
                <a class="nav-link" href="cart.jsp">View Cart</a>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <h2 class="text-center my-4 fw-bold text-dark">🛍️ Handcrafted Art Products</h2>
        <p class="text-center text-muted mb-4">Decorative bottles and handmade paintings delivered to your doorstep.</p>

        <div class="row g-4">
            <!-- 1. Glass Flower Bottle Art -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    
                    <img src="images/glass_flowerbottle.jpg" class="card-img-top" alt="Glass Flower Bottle" style="height: 250px; object-fit: contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Floral Glass Bottle Art</h5>
                        <p class="card-text text-muted small">Handpainted floral design on glass bottle planter.</p>
                        <h5 class="mt-auto">Rs. 349</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Floral Glass Bottle Art', 349)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 2. Bottle 1 (Handmade Flower Bottle) -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/bottle1.jpeg" class="card-img-top" alt="Handmade Flower Bottle" style="height: 250px; object-fit: contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Handmade Flower Bottle</h5>
                        <p class="card-text text-muted small">Handpainted bottle art with green vines.</p>
                        <h5 class="mt-auto">Rs. 349</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Handmade Flower Bottle', 349)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 3. Bottle 2 (Terracotta Floral Bottle) -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/bottle2.jpg" class="card-img-top" alt="Terracotta Floral Bottle" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Terracotta Floral Bottle</h5>
                        <p class="card-text text-muted small">Traditional flowers on terracotta bottle.</p>
                        <h5 class="mt-auto">Rs. 299</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Terracotta Floral Bottle', 299)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 4. Warli Bottle Decor -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/warli_bottle.jpg" class="card-img-top" alt="Warli Art Bottle Decor" style="height: 250px; object-fit: contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Warli Art Bottle Decor</h5>
                        <p class="card-text text-muted small">Classic Warli traditional figure painting.</p>
                        <h5 class="mt-auto">Rs. 399</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Warli Art Bottle Decor', 399)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 5. Lord Ganesha Painting -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/ganesha.jpg" class="card-img-top" alt="Lord Ganesha Painting" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Lord Ganesha Painting</h5>
                        <p class="card-text text-muted small">Vibrant acrylic Ganesha painting with Trishul detail.</p>
                        <h5 class="mt-auto">Rs. 699</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Lord Ganesha Painting', 699)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 6. Drawing 1 (Artistic Tree Canvas) -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/drawing2(1).jpeg" class="card-img-top" alt="Artistic Tree Canvas Painting" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Artistic Tree Canvas</h5>
                        <p class="card-text text-muted small">Acrylic dot-tree painting on blue canvas background.</p>
                        <h5 class="mt-auto">Rs. 499</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Artistic Tree Canvas', 499)">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- 7. Drawing 2 (Aesthetic Sunflower Art) -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/drawing1 (2).jpeg" class="card-img-top" alt="Aesthetic Sunflower Art" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Aesthetic Sunflower Art</h5>
                        <p class="card-text text-muted small">Aesthetic handpainted sunflower artwork decor.</p>
                        <h5 class="mt-auto">Rs. 249</h5>
                        <button class="btn btn-primary mt-2" onclick="addToCart('Aesthetic Sunflower Art', 249)">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- ================= JAVASCRIPT ================= -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    let cart = JSON.parse(localStorage.getItem("artNestCart")) || [];
    
    function addToCart(name, price) {
        cart.push({name: name, price: price});
        localStorage.setItem("artNestCart", JSON.stringify(cart));
        alert(name + " added to cart!");
    }
</script>
</body>
</html>