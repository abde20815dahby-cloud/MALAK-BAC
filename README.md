# 🎓 MALAK BAC — أستاذ الذكاء الاصطناعي للباكالوريا المغربية (2025–2026)

مرحباً **ملاك**! هنا مجموعين جميع ملفات الـ **`.md`** المصممة خصيصاً وفق **الأطر المرجعية الرسمية للبكالوريا المغربية (MENPS / CNEEO)** وبعرض **مناسب 100% لشاشة التيليفون**.

---

## 🔥 الجديد — وضع «الجواب الصافي BIOF فقط» للفرض الثاني الدورة الأولى (DS2 S1)

ملف مخصص للـ **2BAC PC — الفرض الثاني الدورة الأولى**: كيعطيك **التحرير الصافي 20/20 BIOF فقط** بلا شرح معمّق وبلا قواعد زائدة وبلا دروس الدورة الثانية (ممنوع L'Hôpital و $\ln/\exp$ و RLC إلا إلى كانو فالتمرين):
- فتح الملف: [`2BAC_PC_DS2_S1_BIOF.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_PC_DS2_S1_BIOF.md)
- نسخ سريع مباشر (Raw): [`2BAC_PC_DS2_S1_BIOF.md (Raw)`](https://raw.githubusercontent.com/abde20815dahby-cloud/MALAK-BAC/main/2BAC_PC_DS2_S1_BIOF.md)
- *(إلى بغيتي شرح لشي سؤال واحد فقط، كتبي `EXPLIQUER` أو `EXPLIQUER Q2` وكيرجع أوتوماتيكياً للجواب الصافي فالتمرين الجاي!)*

---

## ⭐ الملفات الرئيسية للسنة كاملة (شعبة 2BAC علوم فيزيائية PC)

1. **الملف الكامل للسنة (مع `/detail` و `/coach`):**
   - فتح الملف: [`2BAC_PC_BIOF.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_PC_BIOF.md)
   - نسخ سريع مباشر (Raw): [`2BAC_PC_BIOF.md (Raw)`](https://raw.githubusercontent.com/abde20815dahby-cloud/MALAK-BAC/main/2BAC_PC_BIOF.md)
2. **النسخة الخفيفة (لـ Custom Instructions فـ ChatGPT المجاني فالتيليفون):**
   - فتح الملف: [`PROF_BAC_MAROC_LITE.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/PROF_BAC_MAROC_LITE.md)
   - نسخ سريع مباشر (Raw): [`PROF_BAC_MAROC_LITE.md (Raw)`](https://raw.githubusercontent.com/abde20815dahby-cloud/MALAK-BAC/main/PROF_BAC_MAROC_LITE.md)

---

## 📱 كيفاش تخدمي بيه فالتيليفون فـ 3 خطوات

1. للفرض الثاني الدورة الأولى، نسخي **`2BAC_PC_DS2_S1_BIOF.md`** (أو **`2BAC_PC_BIOF.md`** للسنة كاملة) وحطيه فأول رسالة فـ **ChatGPT / Gemini / Claude / DeepSeek**.
2. صيفطي ليه أي **صورة تمرين** أو كتبي **`EX` + التمرين** ← كيعطيك **التحرير الصافي BIOF 20/20** جاهز للورقة.
3. فالملف الكامل `2BAC_PC_BIOF.md` تقدر تستعملي أيضاً `/detail` (شرح كل سطر بالقاعدة) أو `/coach` (خطوة بخطوة).

---

## 📚 باقي الشعب المغربية (1BAC & 2BAC)

- **الشامل لجميع الشعب:** [`PROF_BAC_MAROC_UNIVERSAL.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/PROF_BAC_MAROC_UNIVERSAL.md)
- **2BAC علوم الحياة والأرض (SVT):** [`2BAC_SVT_BIOF.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_SVT_BIOF.md)
- **2BAC علوم رياضية (SM-A / SM-B):** [`2BAC_SM_BIOF.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_SM_BIOF.md)
- **2BAC علوم وتكنولوجيات (STE / STM):** [`2BAC_STE_STM.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_STE_STM.md)
- **2BAC علوم اقتصادية وتدبير (SE / SGC):** [`2BAC_ECO_SGC.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_ECO_SGC.md)
- **2BAC آداب وعلوم إنسانية:** [`2BAC_LETTRES_SH.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_LETTRES_SH.md)
- **1BAC الامتحان الجهوي:** [`1BAC_REGIONAL.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/1BAC_REGIONAL.md)

---

## 🛠️ البنية التقنية
- `src/00_pure_biof_core.md` + `src/devoirs/2bac_pc_ds2_s1.md` — محرك التحرير الصافي القابل للتوسع (`DS2 → DS3 → National`).
- `src/` — الوحدات المصدرية المقسمة لباقي الشعب.
- `adapters/learnharness/` — محول اختياري لبرنامج LearnHarness على PC.
- `evals/` — بروتوكول التحقق على الامتحانات الوطنية الرسمية (CNEEO).
- `scripts/build_dist.ps1` — سكريبت التجميع التلقائي وفحص سقف الحروف و UTF-8.
