# Testovací zadání – Epptec

Autor: Iurii Govorov  
Pozice: Vývojář webových aplikací s přesahem do analýzy

---

## Struktura projektu
/
├── Data model/
│   ├── schema.sql       # DDL: vytvoření tabulek
│   ├── dotazy.sql      # DML: řešení úkolů 5 a 6
│   └── data model.png   # Vizuální schéma databáze
│
└── Algoritmus/
└── index.js         #Algoritmus v Node.js

---

## Část 1 – Datový model (PostgreSQL)

Relační databáze pro bankovní entity. Dialekt: **PostgreSQL**.

**`schema.sql`**  
DDL skripty pro 5 tabulek včetně číselníku typů transakcí.  
- Finanční částky používají `DECIMAL(15, 2)` — přesnost bez zaokrouhlovacích chyb  
- Tabulka `balance` má unikátní klíč na `(účet, datum)` — max. jeden snímek za den

**`dotazy.sql`**  
Řešení úkolů 5 a 6.  
- K získání posledního záznamu k ultimu měsíce využívám CTE + window funkci `ROW_NUMBER()`

**`ER_Diagram.png`**  
Exportováno z [dbdiagram.io](https://dbdiagram.io).

---

## Část 2 – Algoritmus (Node.js)

Filtrační algoritmus nad polem bankovních transakcí.

**Klíčová rozhodnutí:**
- Filtrování přes `Array.filter()` — původní data zůstávají nedotčena (bez side-effects)
- Validace vstupů + `try/catch` na volající straně — jasné chybové hlášky, aplikace nespadne
- Pravidla v samostatném objektu — přidání nového pravidla = jeden řádek kódu

### Spuštění
```terminal
cd Algoritmus
node index.js
```

> Vyžaduje [Node.js](https://nodejs.org) nainstalovaný na vašem počítači.