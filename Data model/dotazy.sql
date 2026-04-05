-- Pomocná struktura (CTE) pro získání zůstatků na konci měsíce pro každý účet.
-- Tuto logiku znovupoužijeme v obou dotazech.

WITH EndOfMonthBalances AS (
    SELECT 
        id_ucet,
        jistina,
        (jistina + urok + poplatky) AS celkova_pohledavka,
        datum_snimku,
        ROW_NUMBER() OVER (
            PARTITION BY id_ucet, DATE_TRUNC('month', datum_snimku) 
            ORDER BY datum_snimku DESC
        ) as rn
    FROM balance
)

-- 5. Vybrat klienty, kde suma jistin účtů na konci měsíce je > c (např. 10 000)
SELECT 
    k.id_klient,
    k.jmeno,
    k.prijmeni,
    SUM(b.jistina) AS suma_jistin
FROM klient k
JOIN ucet u ON k.id_klient = u.id_klient
JOIN EndOfMonthBalances b ON u.id_ucet = b.id_ucet AND b.rn = 1
GROUP BY 
    k.id_klient, 
    k.jmeno, 
    k.prijmeni
HAVING 
    SUM(b.jistina) > 10000; -- "10000" je naše proměnná "c" ze zadání

-- 6. Zobrazit 10 klientů s maximální celkovou výší pohledávky k ultimu měsíce
SELECT 
    k.id_klient,
    k.jmeno,
    k.prijmeni,
    SUM(b.celkova_pohledavka) AS maximalni_pohledavka_klienta
FROM klient k
JOIN ucet u ON k.id_klient = u.id_klient
JOIN EndOfMonthBalances b ON u.id_ucet = b.id_ucet AND b.rn = 1
GROUP BY 
    k.id_klient, 
    k.jmeno, 
    k.prijmeni
ORDER BY 
    maximalni_pohledavka_klienta DESC
LIMIT 10;