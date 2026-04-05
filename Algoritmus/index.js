// 1. DATA
const transakce = [
  { id: 1, castka: 15000, typ: 'KARTA'    },
  { id: 2, castka: 450,   typ: 'PREVOD'   },
  { id: 3, castka: 8000,  typ: 'KARTA'    },
  { id: 4, castka: -500,  typ: 'POPLATEK' },
];

// 2. PRAVIDLA
const pravidla = {
  vetsiNezTisic: (polozka) => polozka.castka > 1000,
  jeKarta:       (polozka) => polozka.typ === 'KARTA',
};

// 3. HLAVNÍ ALGORITMUS
function aplikujPravidlo(seznam, pravidlo) {
  if (!Array.isArray(seznam)) {
    throw new TypeError("Očekáváme pole (array), ale dostali jsme: " + typeof seznam);
  }
  if (typeof pravidlo !== 'function') {
    throw new TypeError("Pravidlo musí být funkce, ale dostali jsme: " + typeof pravidlo);
  }

  return seznam.filter(pravidlo);
}

// 4. SPUŠTĚNÍ A TESTOVÁNÍ
console.log("--- Původní data ---");
console.table(transakce);

try {
  console.log("\n--- Test 1: Transakce s částkou > 1000 ---");
  console.table(aplikujPravidlo(transakce, pravidla.vetsiNezTisic));

  console.log("\n--- Test 2: Pouze platby kartou ---");
  console.table(aplikujPravidlo(transakce, pravidla.jeKarta));
} catch (chyba) {
  console.error("Chyba při aplikaci pravidla:", chyba.message);
}