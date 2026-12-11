insert into public.services (slug,category,title,description,active) values
('international-exams','education','{"ar":"الاختبارات الدولية","fr":"Examens internationaux","en":"International exams","ru":"Международные экзамены"}','{"ar":"التحضير لاختبارات IELTS وTCF وDELF وGoethe."}',true),
('study-abroad','study','{"ar":"الدراسة بالخارج","fr":"Études à l’étranger","en":"Study abroad","ru":"Обучение за рубежом"}','{"ar":"مرافقة التسجيل الجامعي ومراجعة ملفات القبول."}',true),
('visa-support','travel','{"ar":"مرافقة ملفات التأشيرة","fr":"Accompagnement visa","en":"Visa file support","ru":"Помощь с визовыми документами"}','{"ar":"مراجعة وتنظيم الوثائق دون ضمان قرار التأشيرة."}',true),
('languages','education','{"ar":"دورات اللغات أونلاين","fr":"Cours de langues en ligne","en":"Online language courses","ru":"Онлайн-курсы языков"}','{"ar":"دورات لغات مباشرة وعن بعد حسب البرنامج."}',true),
('technical-training','training','{"ar":"التكوين التقني","fr":"Formation technique","en":"Technical training","ru":"Техническое обучение"}','{"ar":"تكوين Word وExcel وAutoCAD وMATLAB والبرمجة."}',true),
('digital-services','services','{"ar":"الخدمات الإدارية والرقمية","fr":"Services administratifs","en":"Digital services","ru":"Цифровые услуги"}','{"ar":"CV والترجمة ورسائل التحفيز ومراجعة الوثائق."}',true)
on conflict (slug) do nothing;
