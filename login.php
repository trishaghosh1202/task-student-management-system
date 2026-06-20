<?php

session_start();

require_once "config/database.php";

$error = "";

if($_SERVER['REQUEST_METHOD']=='POST')
{
    $username = $_POST['username'];
    $password = $_POST['password'];

    $stmt = $pdo->prepare(
        "SELECT * FROM admins WHERE username=?"
    );

    $stmt->execute([$username]);

    $admin = $stmt->fetch();

    if($admin && password_verify($password,$admin['password']))
    {
        $_SESSION['admin_id'] = $admin['id'];

        header("Location: dashboard.php");
        exit;
    }
    else
    {
        $error = "Invalid Login";
    }
}
?>

<!DOCTYPE html>
<html>
<head>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container col-md-4 col-sm-8">

<h2>Admin Login</h2>

<?php if($error): ?>
<div class="alert alert-danger">
    <?= $error ?>
</div>
<?php endif; ?>

<form method="POST">

<input type="text"
       name="username"
       class="form-control mb-3"
       placeholder="Username">

<input type="password"
       name="password"
       class="form-control mb-3"
       placeholder="Password">

<button class="btn btn-primary">
    Login
</button>

</form>

</div>

</body>
</html