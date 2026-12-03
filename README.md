# CHMSU BSIS Learning Hub

A Django learning management system for the BSIS program. It connects student records, academic terms, classes, professor assignments, enrollment, lessons, activities, submissions, feedback, and progress in one database.

## User roles

- **Admin:** Registers students and professors; manages academic terms, subjects, sections, classes, professor assignments, and enrollment. Admin access is limited to academic administration and official records.
- **Professor:** Manages lessons and activities and reviews submissions for assigned classes.
- **Student:** Views enrolled classes and published learning materials, completes activities, submits requirements, and views personal progress and feedback.

Professors and students can access only their assigned or enrolled classes. Admin does not access lesson content, activities, submitted files, submission status, feedback, or student progress.

## Academic setup

Before creating a class, Admin must create and activate an academic term. A class connects one subject, section, and academic term. Semester comes from the term. Professor assignment and student enrollment are managed within the class. Back-subject or prerequisite exceptions require an Admin approval note. Previous term records are retained.

## Sign-in status

- Admin signs in with an administrator username and password.
- In local development, the demonstration portals accept a registered student's 8-digit Student ID or a professor's Employee ID.
- Student ID and Employee ID-only sign-in are for fictional local demonstration records only. They are disabled when `DEBUG` is off and are not safe for real student or faculty data. Add secure password or PIN authentication before deployment with real records.

Accounts are created by Admin; students and professors do not self-register.

## Run locally on Windows

Open a terminal in the project folder containing `manage.py`. Install dependencies and prepare the local database once:

```powershell
python -m venv .venv
& .\.venv\Scripts\python.exe -m pip install -r requirements.txt
& .\.venv\Scripts\python.exe manage.py migrate
```

Start the local site:

```powershell
& .\.venv\Scripts\python.exe manage.py runserver 127.0.0.1:8000
```

Open **http://127.0.0.1:8000/** on the same computer. The local site is available only while the Django server is running. GitHub stores the source code; it does not host or run this Django application.

## Private configuration

Keep `.env`, `db.sqlite3`, uploaded files, and `.venv` out of GitHub. Never commit passwords, secret keys, or real student data. A public deployment requires secure password-based sign-in, production settings, and hosted persistent database and file storage.
