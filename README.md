# VELTRIX

## نصب نسخهٔ آزمایشی

فرمان زیر را در SSH روی VPS مجهز به Debian یا Ubuntu اجرا کنید. بستهٔ آماده بر اساس معماری AMD64 یا ARM64 انتخاب می‌شود. حساب GitHub، کد فعال‌سازی یا دریافت سورس برای نصب لازم نیست.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/shantiashariati1389-bot/VELTRIX-Distribution/main/install.sh)
```

برای بررسی اسکریپت پیش از اجرا، ابتدا [اسکریپت نصب](https://raw.githubusercontent.com/shantiashariati1389-bot/VELTRIX-Distribution/main/install.sh) را دانلود و مطالعه کنید. اجرای دوبارهٔ فرمان روی نصب موجود، مسیر به‌روزرسانی را اجرا می‌کند. پس از نصب، مدیریت از طریق `sudo veltrix` انجام می‌شود.

[راهنمای فارسی](docs/install-fa.md) · [English guide](docs/install-en.md) · [نسخهٔ آزمایشی و بسته‌ها](https://github.com/shantiashariati1389-bot/VELTRIX-Distribution/releases/tag/v3.12.0-preview.1)

این انتشار برای آزمون است. نصب، اجرای مجدد، تعمیر و حذف نسخهٔ AMD64 در Ubuntu و Debian مجازی با یک گیگابایت رم و یک پردازنده آزموده شدند. بستهٔ ARM64 ساخته و صحت ساختارش بررسی شد. آزمون VPS واقعی، صدور گواهی عمومی، قطع خودکار OpenVPN در سقف مصرف و انتقال خودکار حساب فعال هنگام قطعی هنوز کامل نشده‌اند.

همین فرمان عمومی از GitHub بدون ورود در Ubuntu مجازی اجرا شد. نصب و ورود مدیر در همان محیط تأیید شدند. [ضبط کوتاه کنسول آزمون](docs/media/VELTRIX-public-install-recording.mp4) · [زیرنویس فارسی ضبط](docs/media/public-install-console.fa.srt) · [تصویر پایان نصب](docs/media/public-install-console.png) · [متن آموزش فارسی ۳۰ فصلی](docs/tutorial-fa.md)

## Source and notices

The corresponding VELTRIX source snapshot and SHA-256 checksums are available with the preview release. VELTRIX is distributed under [GPLv3](LICENSE). The bundle includes a separately licensed Xray executable and its license notice. [Xray-core source at the bundled revision](https://github.com/XTLS/Xray-core/tree/676eaf66f8f0)
