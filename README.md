# EV ChargeMate

A universal EV charging station booking platform for the **Australian market** (Sydney demo data included) — one RFID card works at any station on the network, bookings are OTP-verified, and slots lock automatically for other users the moment they're reserved.

**Stack:** Python (Django) · HTMX · MySQL (via WAMP) · Google Geocoding API

---

## 1. What's included

| Module | What it does |
|---|---|
| **accounts** | Custom 3-role user model (Super Admin / EV User / Station Owner), email OTP (SMS-ready via Twilio), universal RFID card issuance, card lock + rate limiting |
| **stations** | Station listing by **address only** (no manual lat/lng), Google Geocoding done server-side, nearby search by real distance |
| **bookings** | 1-hour advance booking rule, 10-minute grace period, 10% no-show penalty, concurrency-safe slot locking so a booked slot disappears from other users instantly |
| **payments** | RFID tap-to-pay deducts directly from the card's wallet balance — one unified flow, no separate "choose payment method" step. Blocked automatically if the card is locked or the wallet balance is insufficient |
| **core** | Landing page + role-specific dashboards, station approval workflow |

---

## 2. Prerequisites

- **Python 3.10+**
- **WAMP Server** (Windows) — running Apache is optional; you only need its **MySQL** service and phpMyAdmin for this project. [Download WAMP](https://www.wampserver.com/en/) if you don't have it.
- A Google Cloud account if you want live address verification / maps (optional — the app works without it, see §5).

---

## 3. Setup — from zero to running

### 3.1 Get the code and create a virtual environment

```bash
cd evchargemate
python -m venv venv
venv\Scripts\activate          # Windows
# source venv/bin/activate     # macOS/Linux, if you ever deploy off Windows
```

### 3.2 Install dependencies

```bash
pip install -r requirements.txt
```

If `mysqlclient` fails to install on Windows (it sometimes needs Visual C++ Build Tools), **don't worry** — just make sure `PyMySQL` installed successfully (it's in `requirements.txt` too). `manage.py` automatically detects if `mysqlclient` is missing and swaps in PyMySQL instead. No code changes needed either way.

### 3.3 Start WAMP and create the database

1. Launch WAMP Server, wait for the tray icon to go green (all services running).
2. Open **phpMyAdmin** (click the WAMP tray icon → phpMyAdmin, or visit `http://localhost/phpmyadmin`).
3. Create a new database named exactly `evchargemate` (or whatever you set `DB_NAME` to — see §3.4). Use collation `utf8mb4_general_ci`.

That's it — no tables to create by hand, Django's migrations do that next (§3.5). If you just want to **inspect the schema visually** (for an ERD/flowchart assignment) without running the app, see §3.3a below instead.

### 3.3a (Optional) Import the ready-made `.sql` file to view tables/PK/FK in phpMyAdmin

Two SQL files are included for this purpose — you don't need to run the Django app at all to use them:

| File | Contents |
|---|---|
| `evchargemate_full_dump.sql` | Full schema **+ demo data** (4 users, 6 stations, 6 bookings) — good for seeing realistic rows alongside the structure |
| `evchargemate_schema_only.sql` | Structure only, no data — cleaner for screenshots when building an ER diagram |

**To import either one:**
1. Open phpMyAdmin (`http://localhost/phpmyadmin`).
2. Click **Import** in the top menu.
3. Choose the `.sql` file, leave format as "SQL", click **Go**.
4. It creates the `evchargemate` database itself (via `CREATE DATABASE`) — you don't need to pre-create it for this method.

Once imported, click into any table (e.g. `bookings_booking`) → **Structure** tab to see every column, its data type, and — critically — the **Primary** and **Index** labels next to key columns. Click **Relation View** (bottom of the Structure tab) or use phpMyAdmin's built-in **Designer** tool (Database → Designer) to see the foreign key lines drawn between tables automatically — this is the fastest way to screenshot an ERD straight from the real schema.

Table-to-table foreign keys you'll see:
```
accounts_otp.user_id            → accounts_user.id
accounts_rfidcard.owner_id      → accounts_user.id
accounts_ratelimitlog.user_id   → accounts_user.id
stations_chargingstation.owner_id → accounts_user.id
stations_chargingslot.station_id  → stations_chargingstation.id
bookings_booking.user_id        → accounts_user.id
bookings_booking.station_id     → stations_chargingstation.id
bookings_booking.slot_id        → stations_chargingslot.id
payments_transaction.booking_id → bookings_booking.id
payments_transaction.user_id    → accounts_user.id
payments_wallettopup.card_id    → accounts_rfidcard.id
```

### 3.4 Point Django at MySQL

The project defaults to **SQLite** so it runs out of the box with zero setup. To switch to your WAMP MySQL database, set these environment variables before running any `manage.py` command (or create a `.env` file — see the note at the bottom of this section):

| Variable | Default | Set it to |
|---|---|---|
| `USE_MYSQL` | `False` | `True` |
| `DB_NAME` | `evchargemate` | your DB name from step 3.3 |
| `DB_USER` | `root` | your MySQL username (WAMP default is `root`) |
| `DB_PASSWORD` | *(empty)* | your MySQL password (WAMP default is blank) |
| `DB_HOST` | `127.0.0.1` | leave as-is unless MySQL runs elsewhere |
| `DB_PORT` | `3306` | leave as-is unless you changed WAMP's MySQL port |

**On Windows (PowerShell), for the current session:**
```powershell
$env:USE_MYSQL="True"
$env:DB_NAME="evchargemate"
$env:DB_USER="root"
$env:DB_PASSWORD=""
```

**Or permanently:** Search "Environment Variables" in the Start menu → Environment Variables → New, under "User variables", and add each one. Restart your terminal afterward.

> **Using a `.env` file instead:** copy `.env.example` to `.env` and fill in your values. This project doesn't bundle a dotenv loader by default (to keep dependencies minimal) — if you'd rather not set system environment variables, run `pip install python-dotenv` and add these two lines to the very top of `manage.py` and `evchargemate/wsgi.py`:
> ```python
> from dotenv import load_dotenv
> load_dotenv()
> ```

### 3.5 Run migrations and create your data

```bash
python manage.py migrate
python manage.py seed_demo_data
```

`seed_demo_data` creates:
- A super admin, a station owner, and **two EV users** — see printed credentials in the terminal after it runs
- **6 real Sydney charging stations** (Circular Quay, Bondi Junction, Parramatta, Chatswood, Newtown, Manly) with realistic AUD/kWh pricing
- **6 bookings covering every workflow stage** — completed, in-progress, upcoming/confirmed, cancelled, and a no-show with the 10% penalty already applied — so every dashboard has real data to show immediately

Re-running it is safe; it skips anything that already exists.

If you'd rather start from a totally blank slate and create your own super admin instead:
```bash
python manage.py createsuperuser
```

### 3.6 Run the server

```bash
python manage.py runserver
```

Visit `http://127.0.0.1:8000/`. Log in with any of the seeded accounts (printed by `seed_demo_data`, also listed in §7 below).

---

## 4. OTP delivery

By default, OTPs print straight to the terminal running `runserver` (the Django **console email backend**) — this is the fastest way to test without setting up real email. Look for a block like:

```
Subject: EV ChargeMate - Your Registration OTP
...
Your one-time passcode for Registration is: 468135
```

### To send real emails
Set these environment variables (Gmail example — use an [App Password](https://myaccount.google.com/apppasswords), not your normal password):
```
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_HOST_USER=your-address@gmail.com
EMAIL_HOST_PASSWORD=your-16-char-app-password
```

### To also send real SMS (optional)
The Twilio adapter is already wired up in `accounts/otp.py` — it activates automatically once these three variables are all set:
```
TWILIO_ACCOUNT_SID=...
TWILIO_AUTH_TOKEN=...
TWILIO_FROM_NUMBER=+1...
```
Then `pip install twilio` (it's commented out in `requirements.txt` — uncomment it). Without these, the app just skips SMS and keeps using email — nothing breaks.

---

## 4a. RFID wallet payments

Payment is a single, unified flow: **tapping the RFID card deducts directly from that card's wallet balance.** There's no separate "choose your payment method" screen — the card *is* the wallet.

- Every EV user's card starts at **A$0.00**. Top up from the **My Card** page (A$5–A$500 per top-up).
- At checkout, the wallet balance is shown up front. If it's insufficient, the **Tap to Pay** button is disabled and a "Top up wallet" link appears instead.
- Tapping (clicking "Tap to Pay") calls the same endpoint a real RFID reader would hit, deducts the booking total from `RFIDCard.wallet_balance`, and marks the transaction `SUCCESS`. Re-tapping an already-paid booking is a no-op — it won't double-charge.
- If the card is **locked** (5 failed attempts — see the fraud rules below), tapping is blocked entirely regardless of balance.
- Demo accounts start pre-loaded: `ev_demo` has **A$80.00**, `ev_demo2` has **A$25.00** (set in `seed_demo_data`).

---

## 5. Google Maps (address verification + embedded maps)

The platform is designed to **never show raw coordinates** to users — everyone always searches and enters plain addresses. Google Maps is used only in the background to:
- Convert a station's address into coordinates once, when it's created (`stations/geocoding.py`)
- Rank "nearby" search results by real distance
- Show an embedded map + autocomplete suggestions while typing an address

### Getting a free API key
1. Go to [Google Cloud Console](https://console.cloud.google.com/google/maps-apis).
2. Create a project (or use an existing one) and enable billing — Google requires a card on file, but gives **$200/month free credit**, which comfortably covers a project like this.
3. Enable these APIs: **Geocoding API**, **Places API**, **Maps JavaScript API**, **Maps Embed API**.
4. Create an API key under **Credentials**, then restrict it (Application restrictions → HTTP referrers, or leave unrestricted while developing locally).
5. Set the environment variable:
   ```
   GOOGLE_MAPS_API_KEY=your-key-here
   ```

### Running without a key
Everything still works:
- Station addresses save fine, just without verified coordinates.
- "Nearby" search falls back to matching by **city name** instead of true distance.
- No autocomplete suggestions or embedded map appear on the address fields.

This is intentional — you can build and demo the entire booking/RFID/payment flow before ever touching Google Cloud.

---

## 6. The no-show / penalty background job

Bookings that pass their 10-minute grace period without an RFID arrival tap need to be auto-cancelled and charged the 10% penalty. This isn't automatic in a dev server — you need to schedule the management command:

```bash
python manage.py check_expired_bookings
```

**On Windows, via Task Scheduler:**
1. Open Task Scheduler → Create Task.
2. Trigger: Daily, repeat every **1 minute** indefinitely.
3. Action: Start a program →
   - Program: `path\to\venv\Scripts\python.exe`
   - Arguments: `manage.py check_expired_bookings`
   - Start in: `path\to\evchargemate` (the folder with `manage.py`)

You can also just run it manually any time to see it work — it'll report how many bookings it auto-cancelled.

---

## 7. Demo accounts (from `seed_demo_data`)

| Role | Username | Password | Notes |
|---|---|---|---|
| Super Admin | `admin` | `Admin@12345` | Approve/reject stations, view platform-wide stats |
| Station Owner | `owner_demo` | `Owner@12345` | Owns all 6 seeded Sydney stations |
| EV User | `ev_demo` | `EvUser@12345` | Has a completed, in-progress, upcoming, and no-show booking |
| EV User | `ev_demo2` | `EvUser@12345` | Has an upcoming booking + a cancelled one |

All logins still require OTP — check your terminal (console backend) for the code after entering the password.

---

## 8. Project structure

```
evchargemate/
├── accounts/       # users, roles, RFID cards, OTP, fraud/rate-limiting
├── stations/       # station listings, geocoding, nearby search
├── bookings/       # booking engine, no-show job, slot locking
├── payments/       # QR "tap to pay" simulation
├── core/           # landing page, dashboards, seed_demo_data command
├── templates/      # all HTML, including the shared base.html shell
├── static/css/     # design system (base.css)
├── static/js/      # HTMX page-transition animation (app.js)
├── requirements.txt
├── .env.example
└── manage.py       # includes the mysqlclient → PyMySQL fallback shim
```

---

## 9. Before deploying anywhere real

This project is set up for local development and coursework demos. Before putting it on a public server:
- Replace `SECRET_KEY` in `evchargemate/settings.py` with a real secret (generate one, don't commit it).
- Set `DEBUG = False` and configure `ALLOWED_HOSTS`.
- Move `SECRET_KEY`, DB credentials, and API keys out of source control entirely (env vars or a secrets manager).
- Serve static files properly (`collectstatic` + a real web server, not `runserver`).
- Use a real WSGI/ASGI server (gunicorn, waitress, etc.) instead of the Django dev server.
