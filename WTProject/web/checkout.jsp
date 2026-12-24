<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ArtNest - Checkout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #fff8f0; }
        .navbar { background: #704214; }
        .navbar-brand { color: white; font-weight: bold; }
        .checkout-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px #ddd;
        }
        h2 { color: #704214; }
    </style>
</head>
<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">ArtNest</a>
        <a href="cart.jsp" class="btn btn-warning">Back to Cart</a>
    </div>
</nav>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-7 checkout-box">
            <h2 class="text-center mb-4">Checkout</h2>

            <h5>Order Summary</h5>
            <ul id="orderItems" class="list-group mb-3"></ul>
            <h5 class="text-end mb-4">
                Total: ₹<span id="orderTotal">0</span>
            </h5>

            
            <form id="checkoutForm" action="CheckoutServlet" method="POST">
                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" id="customerName" name="customerName" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Mobile Number</label>
                    <input type="tel" id="mobile" name="mobile" class="form-control" pattern="[0-9]{10}" maxlength="10" required>
                    <small class="text-muted">Enter 10 digit mobile number.</small>
                </div>

                <div class="mb-3">
                    <label class="form-label">Delivery Address</label>
                    <textarea id="address" name="address" class="form-control" rows="3" required></textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Payment Method</label>
                    <select id="payment" name="payment" class="form-select" required>
                        <option value="">Select Payment Method</option>
                        <option value="Cash on Delivery">Cash on Delivery</option>
                        <option value="UPI (Demo)">UPI (Demo)</option>
                    </select>
                </div>

   
                <input type="hidden" id="totalAmountInput" name="totalAmount" value="0">

                <button type="submit" class="btn btn-success w-100">
                    Place Order
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    let cart = JSON.parse(localStorage.getItem("artNestCart")) || [];
    let total = 0;

    function showOrder() {
        const list = document.getElementById("orderItems");
        list.innerHTML = "";
        total = 0;

        cart.forEach(function(item) {
            total += Number(item.price);

            const li = document.createElement("li");
            li.className = "list-group-item d-flex justify-content-between";
            li.textContent = item.name + " - ₹" + item.price;
            list.appendChild(li);
        });

        document.getElementById("orderTotal").textContent = total;
        document.getElementById("totalAmountInput").value = total;
    }

    showOrder();

    document.getElementById("checkoutForm").addEventListener("submit", function(event) {
        if (cart.length === 0) {
            alert("Your cart is empty! Please add products first.");
            event.preventDefault();
            return;
        }
        localStorage.removeItem("artNestCart");
    });
</script>

</body>
</html>