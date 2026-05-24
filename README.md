# Valorex Platform

منصة Valorex — متجر عملاء فاخر + بوابة تاجر SaaS منفصلة.

## قاعدة البيانات المحلية (SQLite)

```bash
npm install
npm run db:setup
```

الملف: `prisma/dev.db` — لا حاجة لخادم خارجي.

إذا حدّثت المخطط: `npm run db:reset`

للانتقال لـ **PostgreSQL/Supabase**: غيّر `provider` في `prisma/schema.prisma` إلى `postgresql` وحدّث `DATABASE_URL`.

## التشغيل

```bash
npm run dev
```

- **المتجر (عملاء):** http://localhost:3000  
- **التاجر:** http://localhost:3000/admin/login  

## كوبونات تجريبية

| الكود | الخصم |
|--------|--------|
| VAL20 | 20% |
| VALOREX15 | 15% |

## الحسابات

| الدور | البريد | كلمة المرور |
|--------|--------|-------------|
| مدير | admin@store.local | Admin123! |
| عميل | customer@demo.com | Customer123! |

## API

- `POST /api/coupons/validate` — التحقق من الكوبون
- `GET|POST /api/admin/coupons` — إدارة الكوبونات
- `GET /api/admin/analytics` — إحصائيات التاجر
- `POST /api/checkout` — شراء مع `couponCode` اختياري

## فصل البوابات

- **العملاء:** تصميم ذهبي/سينمائي + `CheckoutDrawer` + Apple Pay / مدى
- **التاجر:** `/admin` — ثيم SaaS داكن (indigo) منعزل عن المتجر
