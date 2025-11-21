# ISTAGRAM.BAS (1987–2008)

**Autore:** Marco  
**Ambiente:** Microsoft QuickBASIC / QB64  
**Modalità video:** SCREEN 0 (testo puro)  
**Output:** Grafico ASCII + file `.DAT` e `.TXT`

---

## 🧩 Descrizione

**ISTAGRAM.BAS** è un programma per la generazione di istogrammi in modalità testo, sviluppato nel **1987** e mantenuto fino al **2008**, anno in cui apparve **QB64**.  

Pur nell’era di Excel e Works, già dotati di grafici a colori e interfacce grafiche evolute, IS-BAR conserva un fascino e una logica tipicamente **retro-computing**:  
usa solo testo ASCII, permettendo la visualizzazione di dati numerici anche in ambienti privi di grafica, come terminali DOS, sessioni Telnet o chat testuali moderne.

---

## 🖼️ Anteprima

![Esempio di grafico ASCII generato da IS-BAR]([screenshot.PNG](https://github.com/marco67ve/ISTOGRAM/blob/main/screenshot.png))

---

## ⚙️ Funzionamento

Il programma richiede una serie di **valori numerici** in input e produce due file:

1. `IS-BAR.DAT` → contiene i valori puri, formattati in modo compatibile con Works, Excel o Calc;  
2. `IS-BAR.TXT` → include **sia i dati che il grafico ASCII**.

Le colonne 4–19 del `.TXT` riproducono i valori presenti nel `.DAT`, rendendo il secondo file opzionale ma utile per importazioni dirette in fogli di calcolo.

🔗 **[Apri il grafico d’esempio → IS-BAR.TXT](IS-BAR.TXT)**

---

## 💡 Dettagli interessanti

- Il programma lavora in **SCREEN 0** (testo 80×25 o 80×50).  
- Il messaggio lampeggiante finale (“PREMERE UN TASTO...”) non usa `COLOR 31`, che avrebbe cancellato parte dell’ultima barra dell’istogramma:  
  il lampeggio è invece simulato in modo “non distruttivo”, sovrascrivendo temporaneamente il testo senza alterare il disegno sottostante.  
- Nessuna attesa muta: anche le pause del programma sono **animate o segnalate**, rendendo l’esperienza più viva e interattiva.

---

## 📦 File generati

| File | Contenuto | Utilità |
|------|------------|---------|
| `IS-BAR.DAT` | Dati numerici puri | Importabile da Works / Excel / Calc |
| `IS-BAR.TXT` | Grafico ASCII + tabella dati | Visualizzazione testuale autonoma |

---

## 🕰️ Curiosità storica

Nel 2008, con l’arrivo di **QB64**, IS-BAR fu eseguito su hardware moderno (Pentium 4), capace di gestire set di dati molto più ampi rispetto ai limiti del DOS.  
Nonostante ciò, il codice originale si dimostrò ancora **pienamente compatibile e stabile**, a testimonianza della solidità logica delle sue routine.

---

## 🧠 Significato tecnico e didattico

IS-BAR è una dimostrazione elegante di **visualizzazione dati in ambiente testuale**, realizzata senza alcuna libreria grafica, solo con caratteri ASCII.  
Un perfetto esempio di **programmazione didattica e funzionale**, utile per comprendere la costruzione di grafici proporzionali, formattazione dinamica del testo e gestione file in BASIC.

---

## 📂 File inclusi nel repository

- `ISTOGRAM.BAS` – codice sorgente QB/QB64  
- `IS-BAR.DAT` – file dati numerici  
- `IS-BAR.TXT` – esempio di grafico ASCII  
- `screenshot.PNG` – anteprima visiva del risultato  
- `README.md` – documento descrittivo (questo file)

---

## 📜 Licenza

Software storico pubblicato a fini **didattici e documentali**.  
Libero per studio, restauro e uso non commerciale, con citazione dell’autore.
