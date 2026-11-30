# 🎓 MALAK BAC — أستاذ الذكاء الاصطناعي للباكالوريا المغربية (2025–2026)

مرحباً **ملاك**! هنا مجموعين جميع ملفات الـ **`.md`** المصممة خصيصاً وفق **الأطر المرجعية الرسمية للبكالوريا المغربية (MENPS / CNEEO)** وبعرض **مناسب 100% لشاشة التيليفون**.

---

## ⭐ الملفات الأهم ليك (شعبة 2BAC علوم فيزيائية PC)

1. **الملف الرئيسي (ChatGPT / Gemini / Claude / DeepSeek):**
   - فتح الملف: [`2BAC_PC_BIOF.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/2BAC_PC_BIOF.md)
   - نسخ سريع مباشر (Raw): [`2BAC_PC_BIOF.md (Raw)`](https://raw.githubusercontent.com/abde20815dahby-cloud/MALAK-BAC/main/2BAC_PC_BIOF.md)
2. **النسخة الخفيفة (لـ Custom Instructions فـ ChatGPT المجاني فالتيليفون):**
   - فتح الملف: [`PROF_BAC_MAROC_LITE.md`](https://github.com/abde20815dahby-cloud/MALAK-BAC/blob/main/PROF_BAC_MAROC_LITE.md)
   - نسخ سريع مباشر (Raw): [`PROF_BAC_MAROC_LITE.md (Raw)`](https://raw.githubusercontent.com/abde20815dahby-cloud/MALAK-BAC/main/PROF_BAC_MAROC_LITE.md)

---

## 📱 كيفاش تخدمي بيه فالتيليفون فـ 3 خطوات

1. دخلي لملف **`2BAC_PC_BIOF.md`** الفوق وكليكي على **Copy** (نسخ) أو حمّليه وصيفطيه لـ **ChatGPT / Gemini / Claude / DeepSeek** فأول رسالة.
2. صيفطي ليه أي **تمرين** أو **صورة امتحان وطني / فرض** (رياضيات، فيزياء-كيمياء، SVT PC، فلسفة، إنجليزية).
3. استعملي هاد الأوامر السريعة داخل المحادثة:
   - **مباشرة بلا أمر** ← تحرير نموذجي **20/20** + فخاخ CNEEO بالدارجة.
   - **`/detail`** أو *"شرح كل سطر مع القاعدة"* ← شرح عميق لكل سطر عمودياً مع القاعدة الرسمية ديالو.
   - **`/coach`** أو *"شرح ليا"* ← كيمشي معاك خطوة بخطوة بسؤال واحد كل مرة حتى تفهمي راسك.
   - **`/exam`** أو *"عطيني الحل"* ← كيعطيك الحل الكامل 20/20 فالبلاصة.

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
- `src/` — الوحدات المصدرية المقسمة (النواة، البيداغوجية المستوحاة من LearnHarness، الأطر المرجعية، والشعب).
- `adapters/learnharness/` — محول اختياري لبرنامج LearnHarness على PC.
- `evals/` — بروتوكول التحقق على الامتحانات الوطنية الرسمية (CNEEO).
- `scripts/build_dist.ps1` — سكريبت التجميع التلقائي وفحص سقف الحروف و UTF-8.
