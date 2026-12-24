<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Services - ArtNest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color: #FAF4EE;">

    <!-- Navbar Header -->
    <nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #5C3D2E;">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.jsp">🎨 ArtNest</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="index.jsp">Home</a>
                <a class="nav-link" href="products.jsp">Products</a>
                <a class="nav-link active" href="services.jsp">Services</a>
                <a class="nav-link" href="cart.jsp">View Cart</a>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <h2 class="text-center my-4 fw-bold text-dark">🎨 On-Site Wall & Switchboard Services</h2>
        <p class="text-center text-muted mb-4">Customized wall murals and switchboard art painted on-site at your home by our professional artists.</p>

        <div class="row g-4">
            <!-- 1. Sunflower Wall Mural -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/sunflower.jpg" class="card-img-top" alt="Sunflower Wall Mural" style="height: 250px; object-fit: contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Sunflower Wall Mural</h5>
                        <p class="card-text text-muted small">Vibrant bright yellow sunflower wall art decor.</p>
                        <h5 class="text-success mt-auto">Rs. 599 / sq.ft</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Sunflower Wall Mural', 599)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 2. Pink Lotus Wall Mural -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/lotus.jpg" class="card-img-top" alt="Pink Lotus Wall Mural" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Pink Lotus Wall Mural</h5>
                        <p class="card-text text-muted small">Elegant pink lotus blooming wall painting.</p>
                        <h5 class="text-success mt-auto">Rs. 649 / sq.ft</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Pink Lotus Wall Mural', 649)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 3. Panda Wall Painting -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/panda_wall.jpg" class="card-img-top" alt="Panda Bamboo Wall Art" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Panda Bamboo Wall Art</h5>
                        <p class="card-text text-muted small">Cute pandas climbing bamboo stems decor.</p>
                        <h5 class="text-success mt-auto">Rs. 449 / sq.ft</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Panda Bamboo Wall Art', 449)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 4. Hanging Vines Wall Painting -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/vines_wall.jpg" class="card-img-top" alt="Hanging Vines Wall Painting" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Hanging Vines Wall Painting</h5>
                        <p class="card-text text-muted small">Aesthetic green trailing leaves wall painting.</p>
                        <h5 class="text-success mt-auto">Rs. 549 / sq.ft</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Hanging Vines Wall Painting', 549)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 5. Cherry Blossom Wall Art -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/cherry_blossom.jpg" class="card-img-top" alt="Cherry Blossom Wall Art" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Cherry Blossom Wall Art</h5>
                        <p class="card-text text-muted small">Aesthetic pink cherry blossom tree branch decor.</p>
                        <h5 class="text-success mt-auto">Rs. 399 / sq.ft</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Cherry Blossom Wall Art', 399)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 6. Blue Floral Switchboard Art -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/blue_switch.jpg" class="card-img-top" alt="Floral Switchboard Art" style="height: 250px; object-fit: contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Floral Switchboard Art</h5>
                        <p class="card-text text-muted small">Handpainted blue flowers around switchboard.</p>
                        <h5 class="text-success mt-auto">Rs. 299</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Floral Switchboard Art', 299)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 7. Tree Switchboard Art -->
            <div class="col-md-3">
                <div class="card h-100 shadow-sm">
                    <img src="images/tree.jpg" class="card-img-top" alt="Tree Switchboard Art" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Tree Switchboard Art</h5>
                        <p class="card-text text-muted small">Tree with hanging birdhouses near switchboard.</p>
                        <h5 class="text-success mt-auto">Rs. 399</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Tree Switchboard Art', 399)">Book Service</button>
                    </div>
                </div>
            </div>

            <!-- 8. Panda Switchboard Art -->
            <div class="col-md-3">
                <div class="card h-100  shadow-sm">
                    <img src="images/panda_art.jpeg" class="card-img-top" alt="Panda Switchboard Art" style="height: 250px; object-fit:  contain;">
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="card-title">Panda Switchboard Art</h5>
                        <p class="card-text text-muted small">Cute pandas with bamboo around switchboard.</p>
                        <h5 class="text-success mt-auto">Rs. 449</h5>
                        <button class="btn btn-success mt-2" onclick="addToCart('Service: Panda Switchboard Art', 449)">Book Service</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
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