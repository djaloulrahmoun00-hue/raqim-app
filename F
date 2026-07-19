<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>الرقيم - البحث في القرآن</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #0d47a1, #1a237e);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: white;
            border-radius: 20px;
            padding: 30px;
            max-width: 800px;
            width: 100%;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
        }
        .container::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #0d47a1, #f39c12, #0d47a1);
        }
        h1 {
            text-align: center;
            color: #0d47a1;
            font-size: 24px;
            margin-bottom: 5px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            font-size: 14px;
            margin-bottom: 20px;
        }

        /* ====== خانتا البحث ====== */
        .search-section {
            background: #f0f4ff;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 20px;
            border: 2px solid #d0dfff;
        }
        .search-section .search-title {
            font-weight: bold;
            color: #0d47a1;
            margin-bottom: 10px;
            font-size: 16px;
        }
        .search-row {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 10px;
        }
        .search-row:last-child {
            margin-bottom: 0;
        }
        .search-row input {
            flex: 3;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 12px;
            font-size: 18px;
            font-family: inherit;
            min-width: 150px;
            transition: border-color 0.3s;
        }
        .search-row input:focus {
            outline: none;
            border-color: #0d47a1;
        }
        .search-row button {
            flex: 1;
            padding: 12px 20px;
            background: #0d47a1;
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            min-width: 80px;
        }
        .search-row button:hover {
            background: #1a237e;
            transform: scale(1.02);
        }
        .search-row button.clear-search {
            background: #e74c3c;
        }
        .search-row button.clear-search:hover {
            background: #c0392b;
        }
        .search-row button.search-raqim {
            background: #27ae60;
        }
        .search-row button.search-raqim:hover {
            background: #1e8449;
        }
        .search-row .label {
            display: flex;
            align-items: center;
            color: #0d47a1;
            font-weight: bold;
            font-size: 14px;
            padding: 0 5px;
            min-width: 80px;
        }

        .search-results {
            margin-top: 10px;
            max-height: 350px;
            overflow-y: auto;
            background: white;
            border-radius: 12px;
            padding: 10px;
            border: 2px solid #e9ecef;
        }
        .search-results .result-item {
            padding: 10px 15px;
            border-bottom: 1px solid #e9ecef;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }
        .search-results .result-item:hover {
            background: #e3f2fd;
            border-radius: 8px;
        }
        .search-results .result-item .ayah-text {
            font-size: 18px;
            color: #1a237e;
            flex: 1;
        }
        .search-results .result-item .ayah-info {
            font-size: 14px;
            color: #666;
            margin-right: 10px;
        }
        .search-results .result-item .ayah-surah {
            color: #0d47a1;
            font-weight: bold;
        }
        .search-results .result-item .ayah-number {
            color: #f39c12;
        }
        .search-results .no-results {
            text-align: center;
            color: #666;
            padding: 20px;
        }
        .search-results .loading-text {
            text-align: center;
            color: #666;
            padding: 20px;
        }

        textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #ddd;
            border-radius: 12px;
            font-size: 20px;
            font-family: inherit;
            resize: vertical;
            min-height: 80px;
            transition: border-color 0.3s;
        }
        textarea:focus {
            outline: none;
            border-color: #0d47a1;
        }
        .button-group {
            display: flex;
            gap: 10px;
            margin: 15px 0;
            flex-wrap: wrap;
        }
        .button-group button {
            flex: 1;
            padding: 14px;
            background: #0d47a1;
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            min-width: 100px;
        }
        .button-group button:hover {
            background: #1a237e;
            transform: scale(1.02);
        }
        .button-group button.clear {
            background: #e74c3c;
        }
        .button-group button.clear:hover {
            background: #c0392b;
        }
        .result {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
            margin-top: 20px;
            border: 2px solid #e9ecef;
        }
        .step {
            padding: 12px;
            margin-bottom: 10px;
            background: white;
            border-radius: 10px;
            border-right: 4px solid #0d47a1;
        }
        .step .title {
            font-weight: bold;
            color: #0d47a1;
            font-size: 16px;
        }
        .step .content {
            margin-top: 5px;
            font-size: 15px;
            color: #333;
            line-height: 1.8;
        }
        .step .content .highlight {
            background: #ffeb3b;
            padding: 2px 8px;
            border-radius: 4px;
            font-weight: bold;
        }
        .char-detail {
            display: inline-block;
            background: #e9ecef;
            padding: 2px 8px;
            border-radius: 4px;
            margin: 2px;
            font-size: 14px;
        }
        .char-detail .char {
            font-weight: bold;
            color: #0d47a1;
        }
        .char-detail .value {
            color: #27ae60;
        }
        .error {
            color: #e74c3c;
            text-align: center;
            padding: 10px;
        }
        .surah-card {
            background: linear-gradient(135deg, #1a237e, #0d47a1);
            color: white;
            border-radius: 12px;
            padding: 15px 20px;
            margin-top: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            cursor: pointer;
            transition: all 0.3s;
        }
        .surah-card:hover {
            transform: scale(1.02);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }
        .surah-card .number {
            font-size: 32px;
            font-weight: bold;
            opacity: 0.9;
        }
        .surah-card .name {
            font-size: 24px;
            font-weight: bold;
        }
        .surah-card .label {
            font-size: 14px;
            opacity: 0.7;
        }
        .surah-card .click-hint {
            font-size: 12px;
            opacity: 0.5;
            margin-top: 5px;
            width: 100%;
            text-align: center;
        }
        .simplification-box {
            background: linear-gradient(135deg, #f39c12, #e67e22);
            color: white;
            border-radius: 12px;
            padding: 15px;
            text-align: center;
            margin: 10px 0;
        }
        .simplification-box .steps {
            font-size: 18px;
            margin: 5px 0;
        }
        .all-surahs {
            margin-top: 10px;
        }
        .owner {
            text-align: center;
            margin-top: 15px;
            padding: 12px;
            border-top: 2px solid #e9ecef;
            color: #666;
            font-size: 14px;
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            border-radius: 10px;
        }
        .owner .name {
            color: #0d47a1;
            font-weight: bold;
            font-size: 16px;
        }
        .owner .lock {
            color: #27ae60;
        }
        .watermark {
            position: fixed;
            bottom: 5px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 11px;
            color: rgba(255, 255, 255, 0.3);
            pointer-events: none;
            z-index: 999;
        }
        .surah-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            z-index: 1000;
            justify-content: center;
            align-items: center;
            padding: 20px;
            animation: fadeIn 0.3s ease;
        }
        .surah-modal.active {
            display: flex;
        }
        .surah-modal-content {
            background: white;
            border-radius: 20px;
            padding: 30px;
            max-width: 600px;
            width: 100%;
            max-height: 80vh;
            overflow-y: auto;
            position: relative;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
            animation: slideUp 0.3s ease;
        }
        .surah-modal-content .close-btn {
            position: sticky;
            top: 0;
            float: left;
            background: #e74c3c;
            color: white;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            font-size: 20px;
            cursor: pointer;
            transition: all 0.3s;
            z-index: 10;
        }
        .surah-modal-content .close-btn:hover {
            transform: scale(1.1);
            background: #c0392b;
        }
        .surah-modal-content .surah-title {
            font-size: 28px;
            font-weight: bold;
            color: #0d47a1;
            text-align: center;
            margin: 10px 0;
        }
        .surah-modal-content .surah-number {
            text-align: center;
            color: #666;
            font-size: 16px;
            margin-bottom: 15px;
        }
        .surah-modal-content .surah-text {
            font-size: 20px;
            line-height: 2;
            color: #1a237e;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 12px;
            border-right: 4px solid #f39c12;
        }
        .surah-modal-content .surah-text .ayah {
            display: block;
            margin-bottom: 10px;
            padding: 5px 10px;
            border-bottom: 1px dashed #e9ecef;
        }
        .surah-modal-content .surah-text .ayah:last-child {
            border-bottom: none;
        }
        .surah-modal-content .surah-text .ayah-number {
            color: #f39c12;
            font-weight: bold;
            margin-left: 5px;
        }
        .loading-text {
            text-align: center;
            padding: 20px;
            color: #666;
            font-size: 18px;
        }
        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }
        @keyframes slideUp {
            from {
                transform: translateY(50px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
        @media (max-width: 600px) {
            .container {
                padding: 15px;
            }
            h1 {
                font-size: 20px;
            }
            .search-row input {
                font-size: 16px;
            }
            .search-row button {
                font-size: 14px;
                padding: 10px 15px;
            }
            .search-row .label {
                font-size: 12px;
                min-width: 60px;
            }
            .search-results .result-item .ayah-text {
                font-size: 16px;
            }
            .surah-card .number {
                font-size: 24px;
            }
            .surah-card .name {
                font-size: 18px;
            }
            .surah-modal-content {
                padding: 20px;
            }
            .surah-modal-content .surah-text {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔢 الرقيم</h1>
        <p class="subtitle">ابحث عن كلمة أو رقم في القرآن الكريم</p>

        <!-- ====== خانتا البحث ====== -->
        <div class="search-section">
            <div class="search-title">🔎 ابحث في القرآن:</div>

            <!-- الخانة الأولى: البحث بالكلمة -->
            <div class="search-row">
                <span class="label">📝 كلمة:</span>
                <input type="text" id="searchWord" placeholder="مثال: الله، الصلاة، الرحمن..." />
                <button onclick="بحث_كلمة()">🔍 بحث</button>
                <button class="clear-search" onclick="مسح_البحث()">🗑️ مسح</button>
            </div>

            <!-- الخانة الثانية: البحث بالرقيم -->
            <div class="search-row">
                <span class="label">🔢 رقم:</span>
                <input type="number" id="searchNumber" placeholder="مثال: 1، 2، 3..." min="1" max="114" />
                <button class="search-raqim" onclick="بحث_بالرقم()">🔢 بحث</button>
                <button class="clear-search" onclick="مسح_البحث()">🗑️ مسح</button>
            </div>

            <div id="searchResult" class="search-results" style="display:none;"></div>
        </div>

        <p class="subtitle" style="margin-top:15px;">أو أدخل أي كلمة أو جملة لتحويلها لأرقام:</p>
        <textarea id="inputText" placeholder="مثال: بسم الله الرحمن الرحيم"></textarea>

        <div class="button-group">
            <button onclick="تحويل()">🔄 تحويل</button>
            <button class="clear" onclick="مسح()">🗑️ مسح</button>
        </div>

        <div id="result"></div>

        <div class="owner">
            🔒 <span class="lock">تطبيق محمي</span> |
            👤 المطور: <span class="name">حنيفا</span> |
            📅 2026
        </div>
    </div>

    <div class="watermark">© 2026 حنيفا - جميع الحقوق محفوظة</div>

    <div id="surahModal" class="surah-modal" onclick="if(event.target===this) اغلاق_النافذة()">
        <div class="surah-modal-content">
            <button class="close-btn" onclick="اغلاق_النافذة()">✕</button>
            <div id="surahModalBody">
                <div class="surah-title" id="surahTitle">الفاتحة</div>
                <div class="surah-number" id="surahNumber">الرقم: 1</div>
                <div class="surah-text" id="surahText">
                    <div class="loading-text">⏳ جاري تحميل السورة...</div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // ========== بيانات ثابتة ==========
        const سور_القرآن = [
            'الفاتحة', 'البقرة', 'آل عمران', 'النساء', 'المائدة',
            'الأنعام', 'الأعراف', 'الأنفال', 'التوبة', 'يونس',
            'هود', 'يوسف', 'الرعد', 'إبراهيم', 'الحجر',
            'النحل', 'الإسراء', 'الكهف', 'مريم', 'طه',
            'الأنبياء', 'الحج', 'المؤمنون', 'النور', 'الفرقان',
            'الشعراء', 'النمل', 'القصص', 'العنكبوت', 'الروم',
            'لقمان', 'السجدة', 'الأحزاب', 'سبأ', 'فاطر',
            'يس', 'الصافات', 'ص', 'الزمر', 'غافر',
            'فصلت', 'الشورى', 'الزخرف', 'الدخان', 'الجاثية',
            'الأحقاف', 'محمد', 'الفتح', 'الحجرات', 'ق',
            'الذاريات', 'الطور', 'النجم', 'القمر', 'الرحمن',
            'الواقعة', 'الحديد', 'المجادلة', 'الحشر', 'الممتحنة',
            'الصف', 'الجمعة', 'المنافقون', 'التغابن', 'الطلاق',
            'التحريم', 'الملك', 'القلم', 'الحاقة', 'المعارج',
            'نوح', 'الجن', 'المزمل', 'المدثر', 'القيامة',
            'الإنسان', 'المرسلات', 'النبأ', 'النازعات', 'عبس',
            'التكوير', 'الانفطار', 'المطففين', 'الانشقاق', 'البروج',
            'الطارق', 'الأعلى', 'الغاشية', 'الفجر', 'البلد',
            'الشمس', 'الليل', 'الضحى', 'الشرح', 'التين',
            'العلق', 'القدر', 'البينة', 'الزلزلة', 'العاديات',
            'القارعة', 'التكاثر', 'العصر', 'الهمزة', 'الفيل',
            'قريش', 'الماعون', 'الكوثر', 'الكافرون', 'النصر',
            'المسد', 'الإخلاص', 'الفلق', 'الناس'
        ];

        const قاموس = {
            'ا': 1,
            'ب': 2,
            'ت': 3,
            'ث': 4,
            'ج': 5,
            'ح': 6,
            'خ': 7,
            'د': 8,
            'ذ': 9,
            'ر': 10,
            'ز': 11,
            'س': 12,
            'ش': 13,
            'ص': 14,
            'ض': 15,
            'ط': 16,
            'ظ': 17,
            'ع': 18,
            'غ': 19,
            'ف': 20,
            'ق': 21,
            'ك': 22,
            'ل': 23,
            'م': 24,
            'ن': 25,
            'ه': 26,
            'و': 27,
            'ى': 28,
            'ء': 29,
            'ي': 28,
            'ة': 3
        };

        // ========== وظيفة إزالة التشكيل ==========
        function إزالة_التشكيل(نص) {
            return نص.replace(/[ًٌٍَُِّْۖۗۘۙۚۛۜ۞ۣ۟۠ۡۢۤۥۦ]/g, '');
        }

        // ========== عرض السورة ==========
        function عرض_السورة(رقم) {
            const اسم = سور_القرآن[رقم - 1];
            if (!اسم) {
                alert('⚠️ لا توجد سورة بهذا الرقم');
                return;
            }

            document.getElementById('surahTitle').textContent = اسم;
            document.getElementById('surahNumber').textContent = `الرقم: ${رقم} من 114`;
            document.getElementById('surahText').innerHTML =
                `<div class="loading-text">⏳ جاري تحميل سورة ${اسم}...</div>`;
            document.getElementById('surahModal').classList.add('active');
            document.body.style.overflow = 'hidden';

            fetch(`https://api.alquran.cloud/v1/surah/${رقم}/ar`)
                .then(response => {
                    if (!response.ok) throw new Error('فشل التحميل');
                    return response.json();
                })
                .then(data => {
                    const ايات = data.data.ayahs;
                    let html = '';
                    for (let اية of ايات) {
                        html +=
                            `<span class="ayah"><span class="ayah-number">(${اية.numberInSurah})</span> ${اية.text}</span>`;
                    }
                    document.getElementById('surahText').innerHTML = html;
                })
                .catch(error => {
                    document.getElementById('surahText').innerHTML = `
                            <div style="color:#e74c3c; text-align:center; padding:20px;">
                                ❌ حدث خطأ: ${error.message}<br><br>
                                <button onclick="عرض_السورة(${رقم})" style="padding:10px 20px; background:#0d47a1; color:white; border:none; border-radius:8px; cursor:pointer;">🔄 إعادة المحاولة</button>
                            </div>
                        `;
                });
        }

        function اغلاق_النافذة() {
            document.getElementById('surahModal').classList.remove('active');
            document.body.style.overflow = 'auto';
        }

        // ============================================================
        //                    الخانة الأولى: البحث بالكلمة
        // ============================================================
        let searchCache = {};
        let isSearching = false;
        let stopSearch = false;

        async function بحث_كلمة() {
            if (isSearching) return;

            const كلمة = document.getElementById('searchWord').value.trim();
            const resultDiv = document.getElementById('searchResult');

            if (!كلمة) {
                resultDiv.style.display = 'block';
                resultDiv.innerHTML = `<div class="no-results">⚠️ الرجاء إدخال كلمة للبحث!</div>`;
                return;
            }

            if (searchCache[كلمة]) {
                عرض_نتائج_البحث(searchCache[كلمة], كلمة);
                return;
            }

            isSearching = true;
            stopSearch = false;
            resultDiv.style.display = 'block';
            resultDiv.innerHTML = `<div class="loading-text">⏳ جاري البحث عن "${كلمة}" في أول 5 سور...</div>`;

            try {
                const النتائج = [];
                const maxSurahs = 5;
                const كلمة_بدون_تشكيل = إزالة_التشكيل(كلمة);

                for (let i = 1; i <= maxSurahs; i++) {
                    if (stopSearch) break;

                    try {
                        const response = await fetch(`https://api.alquran.cloud/v1/surah/${i}/ar`);
                        if (!response.ok) continue;
                        const data = await response.json();

                        for (let اية of data.data.ayahs) {
                            if (stopSearch) break;
                            const نص_اية = اية.text;
                            const نص_بدون_تشكيل = إزالة_التشكيل(نص_اية);

                            if (نص_بدون_تشكيل.includes(كلمة_بدون_تشكيل)) {
                                النتائج.push({
                                    surah: i,
                                    surahName: سور_القرآن[i - 1],
                                    numberInSurah: اية.numberInSurah,
                                    text: نص_اية
                                });
                            }
                        }
                    } catch (error) {
                        console.warn(`فشل تحميل السورة ${i}`);
                    }
                }

                if (النتائج.length === 0) {
                    resultDiv.innerHTML = `<div class="no-results">❌ لا توجد نتائج لكلمة "${كلمة}" في أول 5 سور</div>`;
                } else {
                    searchCache[كلمة] = النتائج;
                    عرض_نتائج_البحث(النتائج, كلمة);
                }

            } catch (error) {
                resultDiv.innerHTML = `<div class="no-results">❌ حدث خطأ: ${error.message}</div>`;
            }

            isSearching = false;
        }

        function عرض_نتائج_البحث(نتائج, كلمة) {
            const resultDiv = document.getElementById('searchResult');

            if (نتائج.length === 0) {
                resultDiv.innerHTML = `<div class="no-results">❌ لا توجد نتائج لكلمة "${كلمة}"</div>`;
                return;
            }

            let html = `<div style="font-weight:bold; color:#0d47a1; margin-bottom:10px;">
                    ✅ تم العثور على ${نتائج.length} نتيجة لكلمة "${كلمة}" (في أول 5 سور):
                </div>`;

            for (let item of نتائج) {
                const نص_مميز = item.text.replace(
                    new RegExp(كلمة, 'g'),
                    `<span style="background:#ffeb3b; padding:2px 4px; border-radius:4px;">${كلمة}</span>`
                );

                html += `
                        <div class="result-item" onclick="عرض_السورة(${item.surah})">
                            <span class="ayah-text">${نص_مميز}</span>
                            <span class="ayah-info">
                                <span class="ayah-surah">${item.surahName}</span>
                                <span class="ayah-number">(${item.numberInSurah})</span>
                            </span>
                        </div>
                    `;
            }

            resultDiv.innerHTML = html;
        }

        // ============================================================
        //                    الخانة الثانية: البحث بالرقم
        // ============================================================
        async function بحث_بالرقم() {
            const رقم = document.getElementById('searchNumber').value.trim();
            const resultDiv = document.getElementById('searchResult');

            if (!رقم) {
                resultDiv.style.display = 'block';
                resultDiv.innerHTML = `<div class="no-results">⚠️ الرجاء إدخال رقم!</div>`;
                return;
            }

            const رقم_صحيح = parseInt(رقم);
            if (isNaN(رقم_صحيح) || رقم_صحيح < 1 || رقم_صحيح > 114) {
                resultDiv.style.display = 'block';
                resultDiv.innerHTML = `<div class="no-results">⚠️ الرجاء إدخال رقم بين 1 و 114</div>`;
                return;
            }

            resultDiv.style.display = 'block';
            resultDiv.innerHTML = `<div class="loading-text">⏳ جاري البحث عن السورة رقم ${رقم_صحيح}...</div>`;

            try {
                const اسم_سورة = سور_القرآن[رقم_صحيح - 1];
                if (!اسم_سورة) {
                    resultDiv.innerHTML = `<div class="no-results">❌ لا توجد سورة بهذا الرقم</div>`;
                    return;
                }

                // عرض السورة مباشرة
                عرض_السورة(رقم_صحيح);

                // عرض معلومات في نتائج البحث
                resultDiv.innerHTML = `
                        <div style="font-weight:bold; color:#0d47a1; margin-bottom:10px;">
                            ✅ السورة رقم ${رقم_صحيح}: ${اسم_سورة}
                        </div>
                        <div class="result-item" onclick="عرض_السورة(${رقم_صحيح})">
                            <span class="ayah-text">📖 اضغط هنا لقراءة سورة ${اسم_سورة} كاملة</span>
                            <span class="ayah-info">
                                <span class="ayah-surah">${اسم_سورة}</span>
                                <span class="ayah-number">(${رقم_صحيح})</span>
                            </span>
                        </div>
                    `;

            } catch (error) {
                resultDiv.innerHTML = `<div class="no-results">❌ حدث خطأ: ${error.message}</div>`;
            }
        }

        // ============================================================
        //                    مسح البحث
        // ============================================================
        function مسح_البحث() {
            stopSearch = true;
            document.getElementById('searchWord').value = '';
            document.getElementById('searchNumber').value = '';
            const resultDiv = document.getElementById('searchResult');
            resultDiv.style.display = 'none';
            resultDiv.innerHTML = '';
        }

        // ============================================================
        //                    تحويل النص
        // ============================================================
        function بسط_الرقم_جميع_الخطوات(رقم) {
            let خطوات = [رقم];
            let الرقم_الحالي = رقم;
            while (الرقم_الحالي > 9) {
                let مجموع = 0;
                let نص = الرقم_الحالي.toString();
                for (let حرف of نص) {
                    مجموع += parseInt(حرف);
                }
                الرقم_الحالي = مجموع;
                خطوات.push(الرقم_الحالي);
            }
            return خطوات;
        }

        function تحويل() {
            const نص = document.getElementById('inputText').value.trim();
            const resultDiv = document.getElementById('result');

            if (!نص) {
                resultDiv.innerHTML = `<div class="error">⚠️ الرجاء إدخال نص!</div>`;
                return;
            }

            let html = `<div class="result">`;

            html += `
                    <div class="step">
                        <div class="title">📝 النص المدخل</div>
                        <div class="content" style="font-size:24px; font-weight:bold; color:#0d47a1;">
                            "${نص}"
                        </div>
                    </div>
                `;

            let عدد_الحروف = 0;
            let تفاصيل_الحروف = '';
            let المجموع_الكلي = 0;

            for (let حرف of نص) {
                if (حرف !== ' ') {
                    عدد_الحروف++;
                    let قيمة = قاموس[حرف] || '?';
                    تفاصيل_الحروف +=
                        `<span class="char-detail"><span class="char">${حرف}</span> = <span class="value">${قيمة}</span></span> `;
                    if (قيمة !== '?') {
                        المجموع_الكلي += قيمة;
                    }
                }
            }

            html += `
                    <div class="step">
                        <div class="title">📝 عدد الحروف</div>
                        <div class="content">عدد حروف "${نص}" = <span class="highlight">${عدد_الحروف}</span> حرفاً</div>
                    </div>
                    <div class="step">
                        <div class="title">🔢 القيم العددية لكل حرف</div>
                        <div class="content">${تفاصيل_الحروف}</div>
                    </div>
                    <div class="step">
                        <div class="title">➕ مجموع القيم العددية</div>
                        <div class="content">مجموع القيم = <span class="highlight">${المجموع_الكلي}</span></div>
                    </div>
                `;

            const خطوات_التبسيط = بسط_الرقم_جميع_الخطوات(المجموع_الكلي);

            html += `
                    <div class="simplification-box">
                        <div style="font-size:14px; opacity:0.9;">📉 خطوات التبسيط العددي</div>
                        <div class="steps">${خطوات_التبسيط.join(' → ')}</div>
                    </div>
                `;

            html += `<div class="all-surahs">`;
            html +=
                `<div style="font-weight:bold; color:#0d47a1; margin-bottom:10px;">📖 السور المقابلة (اضغط على اسم السورة لقراءتها):</div>`;

            let وجدت_سورة = false;
            for (let رقم of خطوات_التبسيط) {
                if (رقم >= 1 && رقم <= 114) {
                    وجدت_سورة = true;
                    html += `
                            <div class="surah-card" onclick="عرض_السورة(${رقم})">
                                <div>
                                    <span class="label">الرقم</span>
                                    <span class="number">${رقم}</span>
                                </div>
                                <div>
                                    <span class="label">السورة</span>
                                    <span class="name">${سور_القرآن[رقم-1]}</span>
                                </div>
                                <div class="click-hint">👆 اضغط لقراءة السورة كاملة</div>
                            </div>
                        `;
                }
            }

            if (!وجدت_سورة) {
                html += `
                        <div style="background: linear-gradient(135deg, #e74c3c, #c0392b); color:white; border-radius:12px; padding:15px; text-align:center;">
                            <div style="font-size:18px;">⚠️ لا توجد سورة مقابلة لأي من الأرقام (يجب أن تكون بين 1 و 114)</div>
                        </div>
                    `;
            }

            html += `</div></div>`;
            resultDiv.innerHTML = html;
        }

        function مسح() {
            document.getElementById('inputText').value = '';
            document.getElementById('result').
