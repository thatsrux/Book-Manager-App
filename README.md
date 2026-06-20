# Book Manager - Gruppo 6 📚

Book Manager è un'applicazione mobile per la gestione della propria collezione di libri e delle abitudini di lettura, sviluppata utilizzando il framework **Flutter**. L'app offre un'interfaccia intuitiva per tracciare i libri letti o da leggere, visualizzare statistiche dettagliate e gestire promemoria.

## 🛠️ Tecnologie e Librerie Utilizzate

Il progetto sfrutta le seguenti tecnologie e pacchetti:

* **[Flutter & Dart](https://flutter.dev/)**: Framework e linguaggio per lo sviluppo dell'applicazione mobile.
* **[sqflite](https://pub.dev/packages/sqflite)**: Motore di database locale basato su SQLite per il salvataggio persistente e offline dei dati dell'utente.
* **[fl_chart](https://pub.dev/packages/fl_chart)**: Libreria avanzata utilizzata per il rendering di grafici e statistiche interattive sul comportamento di lettura.
* **[flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) & [timezone](https://pub.dev/packages/timezone)**: Gestione delle notifiche push locali per la programmazione e l'invio di promemoria.
* **[image_picker](https://pub.dev/packages/image_picker)**: Integrazione per selezionare immagini o scattare foto dalla fotocamera del dispositivo (es. per le copertine dei libri).
* **[permission_handler](https://pub.dev/packages/permission_handler)**: Gestione sicura e centralizzata dei permessi di sistema (notifiche, storage, fotocamera).

## 📂 Architettura e Struttura del Progetto (`lib/`)

Il codice sorgente principale dell'applicazione è suddiviso logicamente:

* **`DataModel/`**: Definizioni delle strutture dati e modelli.
* **`Screens/`**: Le schermate che compongono l'interfaccia utente (UI).
* **`Services/`**: Classi di servizio per logica di business, accesso ai dati (DB) e integrazione con il sistema operativo.
* **`Graphs/`**: Widget personalizzati per la visualizzazione grafica dei dati.

### Script Node.js (`nodejs/`)
La repository include anche una directory `nodejs/` contenente alcuni script utility in JavaScript per lo studio e l'analisi testuale (come calcolo delle frequenze e generazione di istogrammi da file di testo).

---
*Progetto sviluppato dal Gruppo 6.*
