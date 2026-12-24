<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>ArtNest - Login</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">

    <div class="card shadow p-4" style="width: 350px; border-radius: 12px;">
        <h3 class="text-center mb-3" style="color: #6f42c1;">ArtNest Login</h3>
        
        <!-- Login Form -->
        <form action="loginServlet" method="post">
            <div class="mb-3">
                <label class="form-label">email</label>
                <input type="text" name="email" class="form-control" required placeholder="Enter email">
            </div>
            
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required placeholder="Enter password">
            </div>
            
            <button type="submit" class="btn text-white w-100" style="background-color: #6f42c1;">Login</button>
        </form>
    </div>

</body>
</html>