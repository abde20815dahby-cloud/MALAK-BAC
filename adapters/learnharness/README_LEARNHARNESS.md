# Adaptateur Optionnel : LearnHarness (`amosblomqvist/learnharness`)

> **Verdict du Conseil LLM** : LearnHarness (application desktop Electron/Next.js, BYOK API keys) **n'est PAS nécessaire** pour la majorité des élèves du Bac marocain (qui révisent sur téléphone ou ChatGPT/Gemini/Claude gratuits). En revanche, pour les **utilisateurs PC / laptop** (notamment 2BAC SM, PC, CPGE ou professeurs de soutien *swaye3*) qui possèdent une clé API ou Claude Code CLI et veulent profiter du **recadrage automatique de figures dans les PDFs d'Examens Nationaux** + du **Knowledge Graph persistant**, voici comment brancher notre pack directement dans LearnHarness.

## 1. Activer les surcharges de prompts (`data/prompts/`)
LearnHarness lit les surcharges dans `%APPDATA%\LearnHarness\data\prompts\` (Windows) ou `~/Library/Application Support/LearnHarness/data/prompts/` (macOS) :
1. Copie les 3 fichiers du dossier `data_prompts/` vers le dossier `data/prompts/` de LearnHarness :
   - `system-prompt.md` → `<LH_DATA_DIR>/prompts/system-prompt.md`
   - `shared/10-voice.md` → `<LH_DATA_DIR>/prompts/shared/10-voice.md`
   - `shared/15-accuracy.md` → `<LH_DATA_DIR>/prompts/shared/15-accuracy.md`
2. Ouvre **LearnHarness → Settings → Agent → Prompts** et active le toggle (`true`) pour chacun des 3 segments (`system-prompt.md`, `shared/10-voice.md`, `shared/15-accuracy.md`).
   *(Note d'architecture vérifiée dans `src/agent/prompts/README.md` : la présence du fichier seule ne suffit pas, le switch dans Settings doit être activé.)*

## 2. Importer ton programme de filière dans le Knowledge Graph
1. Dans LearnHarness, clique sur **Import Notes** (`POST /api/graph/import`).
2. Importe ton fichier compilé depuis `dist/` (ex. `dist/2BAC_PC_BIOF.md` ou `dist/2BAC_SM_BIOF.md`).
3. Joignez ensuite directement vos PDFs d'**Examens Nationaux** (ex. ceux du dépôt GitHub `yassinebrave0-coder/bac-nationaux-maroc`) avec le trombone pour que LearnHarness recadre automatiquement les courbes/circuits et vous entraîne en mode `Practice`.
