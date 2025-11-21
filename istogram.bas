' ISTOGRAM.BAS per QB/QB64
' by Marco da Venezia, 1987-2008

DECLARE SUB Menu ()
DECLARE SUB ControlloFile ()
DECLARE SUB Lettura ()
DECLARE SUB Inserimento ()
DECLARE SUB Generatore ()

CONST MaxBar = 50 ' massimo numero di barre
CONST Colonne = 50 ' colonne per il 100%
CONST fileDAT = "IS-VAL.DAT"
CONST fileBAR = "IS-BAR.TXT"
CONST Continua = "Premi Enter per continuare"

DIM SHARED Valore(1 TO MaxBar), v, newFile AS INTEGER

Menu

SUB ControlloFile
    CLOSE
    OPEN fileDAT FOR APPEND AS #1 ' lo crea se non esiste
    IF LOF(1) = 0 THEN
        CLOSE
        IF newFile = 0 THEN
            PRINT "Il file "; fileDAT; " Š vuoto"
            PRINT Continua;
            k$ = INPUT$(1)
        END IF
    ELSE
        ' se non vuoto, per la scrittura viene rinominato
        CLOSE
        IF newFile = -1 THEN
            mm$ = LEFT$(DATE$, 2)
            gg$ = MID$(DATE$, 4, 2)
            aa$ = RIGHT$(DATE$, 2)
            ss$ = RIGHT$(STR$(INT(TIMER)), 3)
            new$ = aa$ + mm$ + gg$ + "." + ss$
            newFileDAT$ = "ID" + new$
            NAME fileDAT AS newFileDAT$
            PRINT "File "; fileDAT; " rinominato in "; newFileDAT$
            OPEN fileBAR FOR APPEND AS #1: CLOSE
            newFileBAR$ = "IB" + new$
            PRINT "File "; fileBAR; " rinominato in "; newFileBAR$
        END IF
    END IF
END SUB

SUB Generatore
  
    ' Collaudo per valori casuali non interi
   
    newFile = -1
    ControlloFile
    newFile = 0

    RANDOMIZE TIMER

    INPUT "Quanti valori generare (2ö50)? "; q
    IF q < 2 OR q > 50 THEN q = 2: PRINT "Valori:"; q
    INPUT "Il pi— piccolo? "; p
    IF p < 0 THEN p = 0
    PRINT "Min:"; p
    INPUT "Il pi— grande? "; g
    IF g = 0 THEN g = 1
    PRINT "Max:"; g
    IF g < p THEN SWAP g, p
   
    OPEN fileDAT FOR OUTPUT AS #1
    FOR i = 1 TO q
        v = (g - p) * RND + p
        PRINT #1, v
    NEXT
    CLOSE

    Lettura

END SUB

SUB Inserimento

    newFile = -1
    ControlloFile
    newFile = 0

    PRINT "Inserisci fino a 50 valori e -1 per terminare:"
    OPEN fileDAT FOR OUTPUT AS #1
    NumVal = 0
    DO WHILE MaxBar > NumVal
        NumVal = NumVal + 1
        PRINT USING "##ø valore"; NumVal;
        INPUT v
        IF v < 0 THEN EXIT DO
        PRINT #1, v
    LOOP
    CLOSE

    Lettura

END SUB

SUB Lettura
   
    ControlloFile
   
    OPEN fileDAT FOR INPUT AS #1
    NumBar = 0
    DO WHILE NOT EOF(1) AND NumBar < MaxBar
        NumBar = NumBar + 1
        INPUT #1, v
        IF v < 0 THEN v = 0
        Valore(NumBar) = v
    LOOP
    CLOSE
   
    IF NumBar = 0 THEN EXIT SUB

    ' --- Adatta dimensione verticale schermo
    IF NumBar > 25 THEN righe = 50 ELSE righe = 25
    WIDTH 80, righe

    ' --- Stampa il grafico a video e su file
    MaxVal = 0
    FOR i = 1 TO NumBar ' trova il massimo
       IF Valore(i) > MaxVal THEN MaxVal = Valore(i)
    NEXT
    IF MaxVal <= 0 THEN ' invalida per evitare divisioni per zero
        PRINT "Il file "; fileDAT; " non Š valido"
        PRINT Continua;
        k$ = INPUT$(1)
        EXIT SUB
    END IF
  
    CLS
    OPEN fileBAR FOR OUTPUT AS #1
    FOR i = 1 TO NumBar
       
        Lunghezza = INT((Valore(i) * Colonne) / MaxVal) ' scala colonne in proporzione
        x100 = (Valore(i) * 100) / MaxVal ' percentuale rispetto al massimo
        IF x100 - INT(x100) > .5 THEN mezzo$ = CHR$(221) ELSE mezzo$ = ""
       
        ' alterna colori e caratteri barra
        IF i MOD 2 = 0 THEN
            colore = 1 ' blu
            CarFile$ = CHR$(176) ' per file
        ELSE
            colore = 4 ' rosso
            CarFile$ = CHR$(177) ' per file
        END IF
       
        COLOR colore, 7
        LOCATE i, 1, 0
        PRINT USING "##"; i;
        PRINT Valore(i);
        PRINT USING "###.###% "; TAB(20); x100;
        COLOR , 0
        barra$ = STRING$(Lunghezza, CHR$(219)) + mezzo$
        PRINT barra$;  ' no a capo riga evita scorrimento dalla 24
       
        PRINT #1, USING "##"; i;
        PRINT #1, Valore(i);
        PRINT #1, USING "###.###% "; TAB(20); x100;
        barraFile$ = STRING$(Lunghezza, CarFile$) + mezzo$
        PRINT #1, barraFile$
       
    NEXT

    FOR i = 30 TO 30 + LEN(Continua)
        ' memorizza i caratteri nell'ultima riga
        c$ = c$ + CHR$(SCREEN(righe, i))
    NEXT
    DO
        ' alterna i caratteri memorizzati e il messaggio di Continua
        IF c = colore THEN
            c = 15: s$ = Continua
        ELSE
            c = colore: s$ = c$
        END IF
        COLOR c, 0: LOCATE righe, 30, 0: PRINT s$;
        t = TIMER: WHILE TIMER - t < .5: WEND
    LOOP WHILE INKEY$ = ""

END SUB

SUB Menu
    DO
        WIDTH 80, 25
        COLOR 7, 0
        CLS
        PRINT "Generatore di istogrammi ASCII"
        PRINT STRING$(30, "-")
        PRINT "1 = Leggi i valori nel file "; fileDAT; " scritto con il presente programma"
        PRINT "    oppure con un editor di testo, e crea il grafico nel file "; fileBAR
        PRINT "2 = Inserisci i nuovi valori e crea il grafico"
        PRINT "3 = Genera valori casuali e crea il grafico"
        PRINT "ESC = Esci"
        LOCATE 8, 1, 1: PRINT "Scelta? ";
        k$ = INPUT$(1)
        PRINT k$
        IF k$ = "1" THEN Lettura
        IF k$ = "2" THEN Inserimento
        IF k$ = "3" THEN Generatore
        IF k$ = CHR$(27) THEN CLS : END
    LOOP
END SUB

