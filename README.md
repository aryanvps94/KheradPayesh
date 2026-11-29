# KheradPayesh
KheradPayesh is an open-source technical SEO crawler for Windows with a Persian and English interface. Crawl up to 10,000 URLs per scan, detect broken links and indexing issues, get remediation guidance in Persian, and share audit results through an optional self-hosted reporting panel.
# KheradPayesh 3 | خردپایش ۳

KheradPayesh is a technical SEO crawler for Windows with a bilingual Persian and English desktop interface, a local SQLite audit history, and an optional self-hosted reporting panel. Its focus is Persian-language remediation guidance and sharing selected audit results from a panel you control. For teams comparing it with tools such as Screaming Frog, the practical distinction is this Persian-first workflow, from crawl findings to a shared report with explanations in Persian.

خردپایش ابزار ممیزی فنی سئو برای ویندوز است. رابط فارسی و انگلیسی، تاریخچهٔ محلی SQLite و پنل گزارش اختیاری روی هاست خودتان دارد. مزیت آن برای تیم‌هایی که ابزارهایی مثل Screaming Frog را بررسی می‌کنند، گردش کار فارسی از مشاهدهٔ خطا و راهنمای رفع تا اشتراک گزارش منتخب در پنل خودمیزبان است.

[English](#features) · [فارسی](#راهنمای-فارسی)

## Features

- Crawl up to 10,000 URLs per run with configurable concurrency (up to 16), depth and scope filters, text-file seeds, sitemap discovery, robots.txt checks and backoff on HTTP 429/503.
- Inspect HTTP errors, broken links and their sources, redirects, titles, descriptions, headings, canonical links, noindex, hreflang and sitemap coverage. Review findings with remediation guidance in the desktop app and panel.
- Pause or resume during the current session, keep audit history in SQLite, track remediation tasks and compare findings with a previous scan. Scheduled scans run while the app is open. Export findings to CSV, full reports to JSON and observed link graphs to GraphML.
- Optional audit tools include Playwright rendering and screenshots, basic accessibility checks, CSS/XPath/regex extraction and selected integrations with Search Console (including URL Inspection), GA4, PageSpeed, Chrome UX Report and Moz. Each external service requires its own access and credentials.
- Send a summary or detailed report to the optional PHP panel using a short-lived token, or export files for manual upload. The summary contains the site hostname and counts. A detailed report can include URLs, metadata and evidence.

The regular crawl analyzes fetched HTML and caps page responses at 1 MB. JavaScript rendering is a separate audit action. Local indexability is an estimate, while Google index status comes from Search Console. Orphan-page detection depends on sitemap coverage and links observed during the crawl.

## Run the Windows desktop app

1. Install [Python for Windows](https://www.python.org/downloads/windows/) with Tcl/Tk. Python 3.12 is the recommended starting point. The launcher requires Python 3.11 or later.
2. Extract the full source archive or clone the repository. Run `Run-KheradPayesh.cmd` from the project root. The first run downloads the desktop dependency into a local virtual environment.
3. Enter a project name and a site URL you are authorized to crawl, such as `https://www.example.com/`, set a page limit and start the crawl.
4. For browser rendering and advanced extraction, run `desktop/Install-Advanced.cmd` after the first launch. For a standalone build, install Python 3.12 and run `desktop/build-windows.cmd` on Windows and keep the entire generated `desktop/dist/KheradPayesh/` directory together.

## Install the optional reporting panel

Requirements include PHP 8.1+ with PDO MySQL, PHP sessions, MySQL or MariaDB, and HTTPS. Enable PHP zlib for compressed reports.

1. Create a dedicated database and user. In DirectAdmin, open that database in phpMyAdmin and import `panel/schema.sql`. The file contains table definitions.
2. Copy `panel/config.example.php` to a private file named `config.php`. Replace the sample database name, user and password with your own connection details. The default example host is `localhost`.
3. Generate a fresh setup key and paste it into `setup_key` in the private file. You can optionally set `setup_ip` to your public IP as seen by the server.

   ```powershell
   py -3 -c "import secrets; print(secrets.token_hex(32))"
   ```

4. Find the HTTPS site's Document Root in DirectAdmin. Upload `index.php`, `style.css`, `preferences.js`, `owl.webp`, `seo-guides.json`, `.htaccess` and the private `config.php` from or alongside `panel/`. Keep the SQL, ZIP and example config outside the web root. On systems that do not apply the supplied Apache/LiteSpeed rules, have the host deny HTTP access to config files, SQL files and `seo-guides.json` explicitly. Verify that requests for these files are blocked before setup.
5. Open the panel at your own HTTPS address, for example `https://crawler.example.com/`. Create the owner with an email, a password of at least 12 characters, and your setup key. Clear `setup_key` immediately afterward.
6. From the desktop app, select **Send to panel**, select summary or detail, and choose direct upload or local export. For direct upload, enter the panel’s HTTPS directory URL and then the 15-minute token from that panel. For manual upload, select the same mode on the panel and upload the saved JSON or JSON.gz files individually.

Direct upload accepts up to 2 MB on the wire and up to 14 MB after decompression. Manual detailed export splits oversized reports into numbered files. If the host blocks API requests, upload the exported files through the panel in your browser.

For an existing install, back up the configuration, database and application files. Update the runtime panel files listed in step 4 while retaining your existing private config and database. The schema is unchanged. An existing owner signs in normally. For an installation still awaiting its first owner, replace any old setup key with a fresh one before proceeding. On Windows, local scan history remains in `%LOCALAPPDATA%\KheradPayesh\reports.sqlite3`.

## Repository and contributions

| Path | Purpose |
| --- | --- |
| `desktop/` | Windows interface, crawler, audit tools, tests and build scripts |
| `panel/` | PHP report viewer, example configuration, UI assets and SQL schema |
| [Desktop guide](desktop/kheradpayesh-guide.html) | Full Persian guide, also available from the app |

From `desktop/`, run `python -m unittest discover -v`. Bug reports and pull requests are welcome. Include your OS, app version and reproduction steps using public sample data. Keep credentials, login state and client reports private. See [LICENSE](LICENSE) for the MIT license covering the project code. Third-party dependencies retain their own licenses.

## راهنمای فارسی

### امکانات

- خزش تا ۱۰٬۰۰۰ URL در هر اجرا، حداکثر ۱۶ درخواست هم‌زمان، کاهش نرخ در پاسخ‌های ۴۲۹ و ۵۰۳، بررسی robots.txt، خواندن sitemap و فایل TXT نشانی‌ها و محدود کردن دامنه و عمق خزش.
- بررسی خطاهای HTTP، لینک‌های خراب و صفحهٔ مبدأ، ریدایرکت‌ها، عنوان، توضیحات، تیترها، canonical، noindex و hreflang. برای یافته‌ها راهنمای رفع فارسی در دسترس است.
- توقف و ادامه در همان جلسه، تاریخچهٔ SQLite، وظایف رفع، مقایسه با اسکن قبلی، زمان‌بندی در زمان باز بودن برنامه و خروجی JSON، CSV و GraphML.
- رندر و اسکرین‌شات با Playwright، بررسی پایهٔ دسترس‌پذیری و استخراج با CSS، XPath یا Regex در بخش ابزارهای ممیزی. ابزارهای Search Console، GA4، PageSpeed، Chrome UX Report و Moz به دسترسی و اعتبارنامهٔ سرویس مربوط نیاز دارند.
- پنل فارسی و انگلیسی برای مشاهدهٔ خلاصه یا گزارش تفصیلی، ارسال با توکن موقت یا بارگذاری دستی. خلاصه شامل نام میزبان و شمارنده‌هاست. گزارش تفصیلی می‌تواند نشانی‌ها، فراداده و شواهد را شامل شود.

خزش عادی HTML دریافتی را با سقف ۱ مگابایت برای هر پاسخ صفحه بررسی می‌کند. رندر جاوااسکریپت در ابزار جداگانه انجام می‌شود. وضعیت ایندکس‌پذیریِ محلی یک برآورد است و وضعیت ایندکس گوگل از Search Console می‌آید. شناسایی صفحهٔ یتیم به پوشش sitemap و لینک‌های مشاهده‌شده وابسته است.

### اجرای دسکتاپ در ویندوز

1. [پایتون ویندوز](https://www.python.org/downloads/windows/) را با Tcl/Tk نصب کنید. Python 3.12 نسخهٔ پیشنهادی است و اسکریپت اجرا به 3.11 یا جدیدتر نیاز دارد.
2. کل ZIP را استخراج کنید و از ریشهٔ پروژه `Run-KheradPayesh.cmd` را اجرا کنید. اجرای نخست وابستگی دسکتاپ را در محیط مجازی محلی نصب می‌کند.
3. نام پروژه و نشانی سایتی را که مجاز به خزش آن هستید، مانند `https://www.example.com/`، وارد کنید. سقف صفحات را تعیین و اسکن را شروع کنید.
4. برای رندر و استخراج پیشرفته، پس از اجرای اول `desktop/Install-Advanced.cmd` را باز کنید. برای ساخت فایل اجرایی، Python 3.12 را نصب کنید و روی ویندوز `desktop/build-windows.cmd` را اجرا و کل پوشهٔ `desktop/dist/KheradPayesh/` را کنار هم نگه دارید.

### نصب پنل روی DirectAdmin

1. HTTPS را فعال کنید. پنل به PHP 8.1 یا جدیدتر، نشست PHP، PDO MySQL و MySQL یا MariaDB نیاز دارد. برای گزارش فشرده zlib را فعال کنید.
2. دیتابیس و کاربر اختصاصی بسازید. `panel/schema.sql` را در همان دیتابیس در phpMyAdmin وارد کنید.
3. از `panel/config.example.php` یک فایل خصوصی به نام `config.php` بسازید. نام کامل دیتابیس، نام کاربر، رمز و هاست دیتابیس را وارد کنید. با فرمان زیر کلید نصب بسازید و در `setup_key` بگذارید. مقدار اختیاری `setup_ip` نصب را به IP مشخص محدود می‌کند.

   ```powershell
   py -3 -c "import secrets; print(secrets.token_hex(32))"
   ```

4. در Document Root، فایل‌های `index.php`، `style.css`، `preferences.js`، `owl.webp`، `seo-guides.json`، `.htaccess` و `config.php` خصوصی را بگذارید. ZIP، SQL و فایل نمونه بیرون مسیر عمومی بمانند. اگر سرور `.htaccess` را اعمال نمی‌کند، از میزبان بخواهید دسترسی HTTP به فایل‌های کانفیگ، SQL و `seo-guides.json` را صریحاً ببندد. پیش از نصب بررسی کنید که این فایل‌ها از وب در دسترس نیستند.
5. نشانی HTTPS پنل خودتان را باز کنید. `https://crawler.example.com/` یک نشانی نمونه است. با ایمیل، رمز حداقل ۱۲ کاراکتری و کلید نصب حساب مالک را بسازید و سپس مقدار `setup_key` را خالی کنید.
6. در دسکتاپ **ارسال به پنل** را بزنید و خلاصه یا تفصیلی را انتخاب کنید. برای ارسال مستقیم، نشانی پوشهٔ پنل با HTTPS و توکن ۱۵ دقیقه‌ای همان پنل را وارد کنید. برای بارگذاری دستی، خروجی JSON یا JSON.gz را ذخیره و هر بخش را با حالت متناظر در پنل بارگذاری کنید.

سقف ارسال مستقیم ۲ مگابایت در انتقال و ۱۴ مگابایت پس از باز کردن فشرده‌سازی است. گزارش تفصیلی بزرگ در خروجی دستی به بخش‌های شماره‌دار تقسیم می‌شود. اگر مسیر API در هاست مسدود است، از فرم پنل در مرورگر استفاده کنید.

برای ارتقا از نصب موجود، از فایل‌ها و دیتابیس نسخهٔ پشتیبان بگیرید، فایل‌های اجرایی پنل را به‌روزرسانی کنید و `config.php` و دیتابیس موجود را نگه دارید. ساختار جدول‌ها تغییر نکرده است. مالک فعلی از صفحهٔ ورود استفاده می‌کند. اگر هنوز مالک نساخته‌اید، پیش از ادامه کلید تازه تولید کنید. تاریخچهٔ محلی ویندوز در `%LOCALAPPDATA%\KheradPayesh\reports.sqlite3` باقی می‌ماند.

[راهنمای کامل فارسی](desktop/kheradpayesh-guide.html) جزئیات خزش، توکن‌ها، گزارش و عیب‌یابی را پوشش می‌دهد. برای مشارکت یا گزارش اشکال، نسخه، سیستم‌عامل و مراحل بازتولید با دادهٔ نمونه را بنویسید. کد پروژه تحت [مجوز MIT](LICENSE) است. وابستگی‌های شخص ثالث مجوزهای خودشان را دارند.
