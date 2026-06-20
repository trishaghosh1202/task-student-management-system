<?php
require_once "config/database.php";

$totalStudents = $pdo
    ->query("SELECT COUNT(*) FROM students")
    ->fetchColumn();

$totalCourses = $pdo
    ->query("SELECT COUNT(DISTINCT course) FROM students")
    ->fetchColumn();

$studentsThisMonth = $pdo
    ->query("
        SELECT COUNT(*)
        FROM students
        WHERE MONTH(created_at)=MONTH(CURDATE())
        AND YEAR(created_at)=YEAR(CURDATE())
    ")
    ->fetchColumn();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body>

<div class="container py-5">

    <div class="row mb-4">
        <div class="col-12">
            <h2 class="fw-bold">Dashboard</h2>
        </div>
    </div>

    <div class="row mb-4">
        <div class="col-auto">
            <a href="students/list.php" class="btn btn-primary">
                Manage Students
            </a>
        </div>

        <div class="col-auto">
            <a href="logout.php" class="btn btn-danger">
                Logout
            </a>
        </div>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center py-4">
                    <h5>Total Students</h5>
                    <h1 class="display-4"><?= $totalStudents ?></h1>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center py-4">
                    <h5>Total Courses</h5>
                    <h1 class="display-4"><?= $totalCourses ?></h1>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center py-4">
                    <h5>Students Added This Month</h5>
                    <h1 class="display-4"><?= $studentsThisMonth ?></h1>
                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>