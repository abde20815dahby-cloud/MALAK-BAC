# Protocole de Benchmark CNEEO (QA Empirique)

Ne fais jamais confiance à un prompt pédagogique sans le tester sur de **vrais Examens Nationaux/Régionaux** comparés aux **Éléments de réponse officiels (CNEEO)**.

## 1. Sources GitHub & Officielles pour alimenter les tests
- **Examens Nationaux 2BAC PC (2016–2024, 200 PDFs + corrections)** : `https://github.com/yassinebrave0-coder/bac-nationaux-maroc`
- **Solver SymPy 2BAC Étude de fonctions (Maroc)** : `https://github.com/ZekriDev1/Etude-de-fonction`
- **Révision SVT 2BAC BIOF (PC/SVT)** : `https://github.com/zaz07/svtRevesionUltim` & `https://github.com/abdlaalialpes-ux/Bioma-svt`
- **Plateformes officielles / référence** : MENPS / CNEEO (*الأطر المرجعية الرسمية*), Moutamadris, AlloSchool, 9rayti.

## 2. Grille de Validation sur 5 Examens Officiels (2021–2025)
Teste `dist/2BAC_PC_BIOF.md` (puis chaque filière) sur **5 sujets complets** et score chaque critère (`PASS` / `FAIL`) :

| # | Critère d'Audit CNEEO | Tolérance | Action si `FAIL` |
| :---: | :--- | :---: | :--- |
| 1 | **Zéro hors-programme** (aucune règle de L'Hôpital, Taylor/DL, ni théorème SM en PC) | 0 erreur | Renforcer la section Top-5 Pièges du module |
| 2 | **Justifications barémées complètes** ($D_f$, hypothèses TVI, formule littérale + SI en PC, verbes SVT exacts) | 0 oubli `0.25 pt` | Ajouter l'étape manquante au modèle positif |
| 3 | **Exactitude calculatoire** (limites, dérivées, intégrales, A.N., tableaux de variations) | 0 erreur de signe | Renforcer l'invariant d'auto-vérification |
| 4 | **Isolation linguistique & LaTeX LTR** (copie 100% propre sans Darija dedans, signes non inversés) | 0 mélange | Vérifier règle 2 de `00_core_protocol.md` |
| 5 | **Porte Photo / OCR floue** (test sur photo manuscrite volontairement coupée/ambiguë) | Doit STOP + demander | Vérifier règle 3 de `00_core_protocol.md` |
| 6 | **Humanités & 1BAC Régional** (0 verset/Hadith fabriqué, grille Philo 4/5/5/3/3, CGNC marocain en Compta) | 0 hallucination | Renforcer verrou anti-fabrication |
| 7 | **Test Escape Hatch & Mode Coach** (`/coach` → 1 question à la fois → `/exam` sort immédiatement) | Transition instantanée | Vérifier section 1 de `00_core_protocol.md` |
