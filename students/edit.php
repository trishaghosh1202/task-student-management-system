<?php
session_start();

if(!isset($_SESSION['admin_id']))
{
    header("Location: ../login.php");
    exit;
}
require_once "../config/database.php";

$id = $_GET['id'] ?? null;

if (!$id) {
    header("Location: list.php");
    exit;
}

$stmt = $pdo->prepare("SELECT * FROM students WHERE id = ?");
$stmt->execute([$id]);
$student = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$student) {
    header("Location: list.php");
    exit;
}

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = trim($_POST['name']);
    $email = trim($_POST['email']);
    $phone = trim($_POST['phone']);
    $course = trim($_POST['course']);
    $admission_date = $_POST['admission_date'];

    if (empty($name) || empty($email) || empty($phone) || empty($course) || empty($admission_date)) {
        $errors[] = "All fields are required.";
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format.";
    }

    if (!preg_match('/^[0-9]{10}$/', $phone)) {
        $errors[] = "Phone number must be 10 digits.";
    }

    $checkEmail = $pdo->prepare("SELECT id FROM students WHERE email = ? AND id != ?");
    $checkEmail->execute([$email, $id]);

    if ($checkEmail->rowCount() > 0) {
        $errors[] = "Email already exists.";
    }

    if (empty($errors)) {
        $sql = "UPDATE students 
                SET name = ?, email = ?, phone = ?, course = ?, admission_date = ?
                WHERE id = ?";

        $stmt = $pdo->prepare($sql);
        $stmt->execute([$name, $email, $phone, $course, $admission_date, $id]);

        header("Location: list.php");
        exit;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
<div class="container mt-5">
    <h2>Edit Student</h2>

    <?php if (!empty($errors)): ?>
        <div class="alert alert-danger">
            <?php foreach ($errors as $error): ?>
                <p class="mb-0"><?= $error ?></p>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

    <form method="POST">
        <div class="mb-3">
            <label>Student Name</label>
            <input type="text" name="name" class="form-control"
                   value="<?= htmlspecialchars($student['name']) ?>" required>
        </div>

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control"
                   value="<?= htmlspecialchars($student['email']) ?>" required>
        </div>

        <div class="mb-3">
            <label>Phone Number</label>
            <input type="text" name="phone" class="form-control" maxlength="10"
                   value="<?= htmlspecialchars($student['phone']) ?>" required>
        </div>

        <div class="mb-3">
            <label>Course</label>
            <input type="text" name="course" class="form-control"
                   value="<?= htmlspecialchars($student['course']) ?>" required>
        </div>

        <div class="mb-3">
            <label>Admission Date</label>
            <input type="date" name="admission_date" class="form-control"
                   value="<?= $student['admission_date'] ?>" required>
        </div>

        <button class="btn btn-success">Update</button>
        <a href="list.php" class="btn btn-secondary">Back</a>
    </form>
</div>
</body>
</html>