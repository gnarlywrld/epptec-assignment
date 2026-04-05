-- 1. Tabulka Klient (Základní informace o klientovi)
CREATE TABLE klient (
    id_klient SERIAL PRIMARY KEY,
    jmeno VARCHAR(50) NOT NULL,
    prijmeni VARCHAR(50) NOT NULL
);

-- 2. Tabulka Účet (Jeden klient může mít více účtů)
CREATE TABLE ucet (
    id_ucet SERIAL PRIMARY KEY,
    id_klient INT NOT NULL,
    cislo_uctu VARCHAR(50) UNIQUE NOT NULL,
    mena VARCHAR(3) DEFAULT 'CZK' NOT NULL,
    CONSTRAINT fk_klient FOREIGN KEY (id_klient) REFERENCES klient (id_klient) ON DELETE CASCADE
);

-- 3. Číselník typů transakcí (Slovník pro typy plateb)
CREATE TABLE ciselnik_typ_transakce (
    id_typ_transakce SERIAL PRIMARY KEY,
    kod VARCHAR(20) UNIQUE NOT NULL, -- např. 'CARD_PAYMENT', 'BANK_TRANSFER'
    popis VARCHAR(100) NOT NULL      -- např. 'Platba kartou', 'Bankovní převod'
);

-- 4. Tabulka Transakce (Všechny pohyby na účtech)
CREATE TABLE transakce (
    id_transakce SERIAL PRIMARY KEY,
    id_ucet INT NOT NULL,
    id_typ_transakce INT NOT NULL,
    castka DECIMAL(15, 2) NOT NULL,
    datum_transakce TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ucet_transakce FOREIGN KEY (id_ucet) REFERENCES ucet (id_ucet) ON DELETE CASCADE,
    CONSTRAINT fk_typ_transakce FOREIGN KEY (id_typ_transakce) REFERENCES ciselnik_typ_transakce (id_typ_transakce)
);

-- 5. Tabulka Balance (Denní snímky stavu pohledávky/účtu)
CREATE TABLE balance (
    id_balance SERIAL PRIMARY KEY,
    id_ucet INT NOT NULL,
    datum_snimku DATE NOT NULL,
    jistina DECIMAL(15, 2) DEFAULT 0.00 NOT NULL,
    urok DECIMAL(15, 2) DEFAULT 0.00 NOT NULL,
    poplatky DECIMAL(15, 2) DEFAULT 0.00 NOT NULL,
    CONSTRAINT fk_ucet_balance FOREIGN KEY (id_ucet) REFERENCES ucet (id_ucet) ON DELETE CASCADE,
    CONSTRAINT uq_ucet_datum UNIQUE (id_ucet, datum_snimku)
);