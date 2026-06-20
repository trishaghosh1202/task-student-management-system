<?php

require_once "../config/database.php";

header('Content-Type: text/csv');
header('Content-Disposition: attachment; filename=students.csv');

$output = fopen('php://output', 'w');

fputcsv($output, [
    'ID',
    'Name',
    'Email',
    'Phone',
    'Course',
    'Admission Date'
]);

$stmt = $pdo->query("SELECT * FROM students");

while($row = $stmt->fetch(PDO::FETCH_ASSOC))
{
    fputcsv($output, [
        $row['id'],
        $row['name'],
        $row['email'],
        $row['phone'],
        $row['course'],
        $row['admission_date']
    ]);
}

fclose($output);
exit;