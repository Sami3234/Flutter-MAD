# 🏥 My Medical History — Personal Health Record & Doctor Visit Organizer

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)
[![Design System](https://img.shields.io/badge/Design%20System-Clinical%20Clarity-0284C7?style=for-the-badge)](#design-system--uiux)

A modern, production-grade personal healthcare organizer and medical history tracker designed for Flutter mobile applications. **My Medical History** empowers patients and families to log doctor consultations, track prescriptions, organize diagnostic test reports, manage clinic locations, and securely sync records to personal cloud storage (Google Drive).

---

## 📌 Key Highlights

- **User ➔ Doctor ➔ Unlimited Visits Hierarchy**: Doctors are stored as reusable profiles. Multiple consultations attach seamlessly to the same physician without repetitive data entry.
- **Timeline-Driven Medical History**: Chronological audit trail of all diagnoses, vitals, prescriptions, and lab tests.
- **Medication & Dosage Tracker**: Clear instructions for dosage, frequencies, courses, and meal timings.
- **Diagnostic Vault**: Centralized storage for lab results, X-Rays, MRI scans, and official signed prescriptions (PDF & Image support).
- **Client-Side Encrypted Google Drive Sync**: Private backups with AES-256 encryption. Health records remain strictly with the user.

---

## 📱 App Screens & Interface Gallery

> *Note: Place your screenshot images inside the `/screenshots` folder or replace the image path placeholders below.*

| 01. Splash & Onboarding | 02. Home Dashboard | 03. Doctors Directory |
| :---: | :---: | :---: |
| <img width="229" alt="LOGIN" src="https://github.com/user-attachments/assets/b296d6f2-2652-4630-872c-95fd2d1adb61" />| <img width="222" alt="home" src="https://github.com/user-attachments/assets/019b6696-ac0c-4118-bbce-b11d554df912" />| <img width="223" alt="doctor" src="https://github.com/user-attachments/assets/a87b2dbc-3954-4797-8ecf-f33da67e835b" />|
| *Welcome screen, privacy reassurance & Google Sign-In* | *Quick stats, upcoming follow-ups & recent activity* | *Searchable directory with specialty filters* |

| 04. Doctor Profile & Visits | 05. Medical History Timeline | 06. Add Medical Visit Flow |
| :---: | :---: | :---: |
| <img width="227" alt="PROFILE" src="https://github.com/user-attachments/assets/40a4dcb0-d895-4c34-96b1-86d41ae17473" />| <img width="229" alt="REPORT" src="https://github.com/user-attachments/assets/e6ab0cef-8288-4ffb-b367-395d98e79731" />| <img width="225" alt="report" src="https://github.com/user-attachments/assets/0d9a2314-bd5f-4bfe-8eb3-8226b2799721" />|
| *Hospital map, contact info & chronological visit logs* | *Audit trail with diagnosis tags & quick export* | *Multi-step stepper (Doctor, Place, Vitals, Rx)* |

| 07. Visit & Clinical Details | 08. Medical Reports Vault | 09. Settings & Cloud Sync |
| :---: | :---: | :---: |
| <img width="227" alt="PROFILE" src="https://github.com/user-attachments/assets/5e456d0e-843c-4880-b424-10351fc24caa" />| <img width="229" alt="REPORT" src="https://github.com/user-attachments/assets/8d095fa2-a4d5-47c0-9e34-f3a30119753c" />| <img width="231" alt="SETTING" src="https://github.com/user-attachments/assets/195c10eb-4534-4e74-a36d-358f1f5f6c34" />|
| *Prescriptions, attachments, doctor notes & advice* | *Document organizer (X-Ray, Blood, MRI, Ultrasound)* | *Google Drive sync, biometrics & data export* |

---

## 🎨 Design System & UI/UX

The design follows the **Clinical Clarity** design specification tailored specifically for mobile touch devices:

- **Primary Healthcare Color**: Sapphire Blue (`#0284C7`)
- **Status Accents**: Emerald Health (`#0D9488` / `#10B981`), Amber Attention, Rose Alert
- **Background & Surfaces**: Clinical Slate White (`#F8FAFC` / `#EFF4FF`)
- **Typography**: Plus Jakarta Sans (Clean, legible hierarchy for all age groups)
- **Ergonomics**: 
  - Standard 48px+ touch targets
  - Persistent 5-tab bottom navigation (`Home`, `Doctors`, `History`, `Reports`, `Settings`)
  - Stack navigation with clear back and dismiss actions for modal flows

---

## 🏗️ Information Architecture & Data Model

```text
User Profile (Patient)
 └── Doctors Directory
      ├── Doctor Information (Name, Specialty, Hospital, Contact, Map)
      └── Medical Visits (1-to-many relationship)
           ├── Consultation Meta (Date, Time, Reason, Symptoms)
           ├── Clinical Diagnosis & ICD-10 Code
           ├── Prescribed Medicines (Name, Dosage, Frequency, Duration, Meal Instructions)
           ├── Lab Tests & Diagnostic Orders (CBC, Radiology, Panels)
           ├── Official Prescription Paper (Signed scans, PDF)
           ├── Clinical Advice & Notes
           └── Scheduled Follow-up Reminders
🛠️ Tech Stack & Architecture (Suggested for Flutter)
Framework: Flutter (Dart 3.x)
State Management: flutter_bloc / riverpod
Local Persistence: Hive / Isar / sqflite (Offline-first architecture)
Cloud Synchronization: Google Drive REST API (googleapis, google_sign_in)
Security & Privacy: flutter_secure_storage, local_auth (Biometrics / Face ID / Fingerprint)
File Handling: file_picker, image_picker, open_filex, pdf
🚀 Getting Started
Prerequisites
Flutter SDK (v3.19.0 or higher)
Android Studio / Xcode
A configured Google Cloud Project for Google Sign-In & Drive AppData scope
Installation
Clone the repository:

git clone https://github.com/your-username/my-medical-history.git
cd my-medical-history
Install dependencies:

flutter pub get
Configure Environment:

Place your google-services.json inside android/app/
Place your GoogleService-Info.plist inside ios/Runner/
Run the application:

flutter run
🔒 Privacy & Security
Zero Third-Party Data Selling: Records are stored strictly on-device and in the user's personal Google Drive storage.
Biometric Lock: Protects confidential health records with fingerprint or Face ID.
Privacy Shield: Prevents medicine names and diagnoses from showing in lock-screen push notifications.
