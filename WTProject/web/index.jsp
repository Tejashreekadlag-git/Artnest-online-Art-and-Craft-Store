<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Jar user login nasel kela, tar tyala direct login.jsp var pathva
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>ArtNest - Online Art & Craft Store</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #fff8f3;
        }

        .navbar-custom {
            background-color: #6b4f4f;
        }

        .navbar-custom .navbar-brand,
        .navbar-custom .nav-link {
            color: white !important;
            text-decoration: none !important;
        }

        .navbar-custom .nav-link:hover {
            color: #ffd9c7 !important;
        }

        .hero {
            padding: 80px 20px;
            text-align: center;
            background-color: #ffe8dc;
        }

        .hero h1 {
            font-size: 48px;
            color: #6b4f4f;
            font-weight: bold;
        }

        .hero p {
            font-size: 20px;
            color: #555;
        }

        .shop-btn {
            background-color: #d28b72;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
        }

        .shop-btn:hover {
            background-color: #6b4f4f;
            color: white;
        }

        .section-title {
            color: #6b4f4f;
            font-weight: bold;
        }

        .card {
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
        }

        .card img {
    height: 220px;
    object-fit: contain;
    background-color: #f8f9fa;
    padding: 10px;
}

        .about {
            background-color: white;
            padding: 50px 20px;
        }

        footer {
            background-color: #6b4f4f;
            color: white;
            text-align: center;
            padding: 20px;
        }
        .btn-purple {
    background-color: purple!important;
    color: white !important;
    border-color: #6f42c1 !important;
}

.btn-purple:hover {
    background-color: #59339d !important; /* Hover केल्यावर डार्क जांभळा */
}
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">ArtNest</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="products.jsp">Product</a></li>
                <li class="nav-item"><a class="nav-link" href="services.jsp">Services</a></li>
                <li class="nav-item"><a class="nav-link" href="cart.jsp">View Cart</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section / Welcome Banner -->
    <div class="container my-5 text-center">
        <div class="p-5 mb-4 bg-white rounded-3 shadow-sm border">
            <h1 class="display-5 fw-bold text-dark">Welcome to ArtNest 🎨</h1>
            <p class="col-md-8 fs-4 mx-auto text-muted mt-3">
                Discover handcrafted decorative bottles, unique canvas paintings, and book professional on-site wall and switchboard painting services for your home.
            </p>
            <div class="mt-4">
               
            <a href="products.jsp" class="btn text-white" style="background-color:purple;">Explore Products</a>

            <a href="services.jsp" class="btn text-white" style="background-color:purple; margin-left: 12px;">Book Services</a>
            </div>
        </div>
    </div>

<!-- ================= ABOUT ================= -->
<section class="about">
    <div class="container text-center">
        <h2 class="section-title">About ArtNest</h2>
        <p>ArtNest is an online art and craft store where customers can explore creative artwork, handmade crafts and beautiful home decoration items.</p>
    </div>
</section>

<!-- ================= FOOTER ================= -->
<footer>
    <p>© 2026 ArtNest - Online Art & Craft Store</p>
    <p>Made with ❤️ and Creativity</p>
</footer>

</body>
</html>