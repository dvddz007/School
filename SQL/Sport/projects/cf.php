<!DOCTYPE html>
<?php
    include "include.php";
    include "../config.php";

    $db = new mysqli($CONFIG["db_host"], $CONFIG["db_user"], $CONFIG["db_pswd"], $CONFIG["db_name"]);
    // connect_errno restituisce 0 se non si sono verificati errori.
    if ($db->connect_errno === 0) {
        // La "->" funge da accesso a un metodo di un oggetto.
        // Funziona come il punto in python: obj.metodo()
        echo "Connessione avvenuta con successo." . "<br>";
    } else {
        die("Errore: " . $db->connect_errno);
    }
?>
<html lang="it">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Calcolatore di codice fiscale</title>
        <link rel="stylesheet" href="../css/cf-style.css">
    </head>
    <body>
        <div id="container">
            <div class="sezione nome">
                <?php
                    echo "Nome: " . ucfirst(strtolower($_POST["nome"]));
                ?>
            </div>
            <div class="sezione cognome">
                <?php
                    echo "Cognome: ";
                    echo stampaCognome($_POST["cognome"]);
                ?>
            </div>
            <div class="sezione data">
                <?php
                    echo "Data di nascità: " . $_POST["dtn"];
                ?>
            </div>
            <div class="sezione sesso">
                <?php
                    echo "Genere: " . strtoupper($_POST["gender"]);
                ?>
            </div>
            <div class="sezione comune">
                <?php
                    echo "Comune di nascità: ";
                    echo cercaNome($db);
                ?>
            </div>
            <?php
                // se tutti i parametri POST sono stati passati e non sono vuoti:
                if (validaPOST($_POST["nome"], $_POST["cognome"], $_POST["dtn"], $_POST["gender"], $_POST["cdn"])) {
                    $cf = calcolaCF($_POST["nome"], $_POST["cognome"], $_POST["dtn"], $_POST["cdn"], $_POST["gender"]);
                    echo "<div class='sezione cf'>" . $cf . "</div>";
                } else {
                    echo "<div class='sezione'>" . "Uno o più valori inseriti non sono validi o sono mancanti." . "</div>";
                }
            ?>
        </div>
    </body>
</html>
