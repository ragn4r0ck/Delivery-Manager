<?php
$pdo = new PDO('mysql:host=localhost;dbname=delivery_service;charset=utf8mb4', 'root', '');

$couriers = $pdo->query('SELECT * FROM couriers')->fetchAll();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $stmt = $pdo->prepare('INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES (?, ?, ?, ?, ?, ?)');
    $stmt->execute([
        $_POST['order_reference'],
        $_POST['description'],
        $_POST['amount'],
        $_POST['status'],
        $_POST['delivery_date'],
        $_POST['courier_id']
    ]);

    $message = 'Livraison enregistrée avec succès.';
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter une livraison</title>
</head>
<body>
    <h1>Ajouter une livraison</h1>

    <?php if (isset($message)) echo $message; ?>

    <form method="post">
        <label>Référence de la commande</label><br>
        <input type="text" name="order_reference" required><br><br>

        <label>Description de la commande</label><br>
        <textarea name="description" required></textarea><br><br>

        <label>Montant (DH)</label><br>
        <input type="number" name="amount" min="0.01" step="0.01" required><br><br>

        <label>Date de livraison</label><br>
        <input type="date" name="delivery_date" required><br><br>

        <label>Statut</label><br>
        <select name="status">
            <option value="pending">En attente</option>
            <option value="delivered">Effectuée</option>
        </select><br><br>

        <label>Livreur</label><br>
        <select name="courier_id" required>
            <?php foreach ($couriers as $courier) { ?>
                <option value="<?php echo $courier['id']; ?>"><?php echo htmlspecialchars($courier['name']); ?></option>
            <?php } ?>
        </select><br><br>

        <button type="submit">Enregistrer</button>
    </form>
</body>
</html>
