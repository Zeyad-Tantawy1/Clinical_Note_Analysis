# 🩺 Clinical Note Analysis — Medical Forum with AI Note Analysis

![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Gemini](https://img.shields.io/badge/Google%20Gemini-API-4285F4?logo=google&logoColor=white)
![Chart.js](https://img.shields.io/badge/Chart.js-FF6384?logo=chartdotjs&logoColor=white)

A web platform for medical teams: members discuss cases in a forum, and an **AI analysis page** sends a clinical
note to Google Gemini and returns key insights, possible diagnoses and recommended follow-ups. Admins manage users
and follow activity on a dashboard. Built from scratch in PHP with a custom **MVC** framework.

## ✨ Features

* **AI clinical note analysis:** paste a note, get a structured analysis from Gemini (`nlpController`)
* **Discussion forum:** create, edit and delete topics, comment, search topics by title or description,
  reply counts kept up to date
* **Accounts:** sign up with strong-password rules, log in, edit profile, change password
* **Admin dashboard:** user management (add, edit, delete, roles `USER` / `ADMIN`), totals, topics per status
* **Analytics:** topics per day, charted with Chart.js
* **Security:** passwords stored with `password_hash()` (bcrypt), prepared statements for user input, API key and
  database credentials read from the environment

## 🧱 Architecture

```
public/index.php          front controller (.htaccess rewrites every URL to it)
app/core/                 App (router: /controller/method/params), Controller, View
app/controllers/          home, login, signup, forum, topic, addtopic, discussions, nlp, analytics, admin, ...
app/models/               User, Topic, Comment, UserManager, UserDataFetcher (mysqli)
app/views/                PHP templates + partials (header, footer)
app/config/connect_DB.php database singleton + settings from environment variables
schema.sql                tables: users, topics, comments
```

## 🚀 Run it (XAMPP / Apache + MySQL)

1. Copy the project to your web root as `htdocs/project` (the rewrite base in `public/.htaccess` is `/project/public/`;
   change it if you use another folder name).
2. Create the database:
   ```bash
   mysql -u root -p < schema.sql
   ```
3. Set the environment variables, for example in Apache's `httpd.conf` or a local, uncommitted `.htaccess`:
   ```apache
   SetEnv DB_HOST localhost
   SetEnv DB_USER root
   SetEnv DB_PASS ""
   SetEnv DB_NAME project
   SetEnv GOOGLE_API_KEY your-gemini-api-key
   SetEnv GEMINI_MODEL gemini-2.5-flash
   ```
   Get a Gemini key at [Google AI Studio](https://aistudio.google.com/apikey).
4. Open `http://localhost/project/public/`.

Accounts created before password hashing was added still log in: their plain password is replaced by a hash on
the first successful login.

> ⚠️ The AI output is for discussion and learning only, not medical advice.

## 🛠️ Tech

PHP 8 · MySQL (mysqli, prepared statements) · custom MVC · JavaScript · Chart.js · Google Gemini API · Apache mod_rewrite

---

Built by **Zeyad Tantawy** and team ·
[LinkedIn](https://www.linkedin.com/in/zeyad-tantawy-6a5859314/) · [GitHub](https://github.com/Zeyad-Tantawy1)
