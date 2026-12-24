
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ArtNest - My Cart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #fff8f2;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #7b3f35;
        }

        .navbar-brand {
            color: white;
            font-size: 26px;
            font-weight: bold;
        }

        .cart-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px #ddd;
        }

        .btn-art {
            background: #7b3f35;
            color: white;
        }

        .btn-art:hover {
            background: #5c2d26;
            color: white;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">🎨 ArtNest</a>
        <a href="index.jsp" class="btn btn-light">Continue Shopping</a>
    </div>
</nav>

<div class="container my-5">
    <h2 class="text-center mb-4">🛒 My Shopping Cart</h2>

    <div class="cart-box">
        <div id="cartMessage" class="text-center">
            Your cart is empty.
        </div>

        <ul id="cartItems" class="list-group my-3"></ul>

        <h4 class="text-end">
            Total: ₹<span id="cartTotal">0</span>
        </h4>

        <div class="text-end mt-3">
            <button class="btn btn-danger" onclick="clearCart()">
                Clear Cart
            </button>
            <a href="checkout.jsp" class="btn btn-success">
    Proceed to Checkout
</a>
        </div>
    </div>
</div>

<script>
    let cart = JSON.parse(localStorage.getItem("artNestCart")) || [];

    function displayCart() {
        const list = document.getElementById("cartItems");
        const message = document.getElementById("cartMessage");
        let total = 0;

        list.innerHTML = "";

        if (cart.length === 0) {
            message.innerText = "Your cart is empty.";
        } else {
            message.innerText = "";

            cart.forEach(function(item) {
                const li = document.createElement("li");
                li.className =
                    "list-group-item d-flex justify-content-between";

                li.innerText = item.name + " - ₹" + item.price;
                list.appendChild(li);

                total += Number(item.price);
            });
        }

        document.getElementById("cartTotal").innerText = total;
    }

    function clearCart() {
        cart = [];
        localStorage.removeItem("artNestCart");
        displayCart();
    }

    function checkout() {
        if (cart.length === 0) {
            alert("Please add products to your cart first!");
        } else {
            alert("Checkout page will be added next!");
        }
    }

    displayCart();
</script>

</body>
</html>
