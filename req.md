# 📱 Flutter Frontend Requirements Document

## 1. **Overview**

The Flutter app is the **frontend** for the **Decentralized Health Record System with AI-Powered Preventive Healthcare**.  
It provides mobile-friendly interfaces for both **patients** and **doctors**, ensuring:

- **Secure login & onboarding**
- **Patient ownership** of records with blockchain-based consent
- **AI-powered preventive healthcare visualization**
- **Doctor–patient interaction (chat, consultation requests, feedback)**

---

## 2. **Core Functionalities**

### 2.1 Authentication & User Management

- Patient registration/login (email, phone, or ID).
- Doctor registration/login (with specialization info).
- Role-based onboarding (choose “Patient” or “Doctor”).
- JWT token storage in secure local storage.
- Profile management (update details, change password, upload profile picture).

### 2.2 Patient Module

- **Dashboard**:
  - View AI-generated health risk predictions (diabetes, heart disease, hypertension, etc.)
  - Display preventive tips (daily health suggestions).
- **Medical Data Entry**:
  - Input lifestyle data: weight, height, blood pressure, sugar, smoking, alcohol, exercise, sleep.
  - Upload medical records (encrypted → IPFS).
- **Consultation**:
  - Request consultation with doctor.
  - View consultation history (status: pending, accepted, rejected).
- **Doctor Feedback**:
  - View doctor’s suggestions & diagnosis.
- **Chat with Doctor**:
  - Real-time secure chat with doctor.
  - Notifications for new messages & feedback.

### 2.3 Doctor Module

- **Dashboard**:
  - View list of patient requests.
  - Access patient medical records (if consent granted via blockchain).
- **Consultation Handling**:
  - Accept/reject consultation requests.
  - View patient’s AI-generated predictions & lifestyle data.
- **Feedback & Suggestions**:
  - Add diagnosis, prescriptions, preventive tips.
  - Send feedback to patient.
- **Chat with Patient**:
  - Secure real-time chat.
  - Notifications for new consultation requests & chat messages.

### 2.4 AI/ML Integration

- Consume FastAPI endpoints:
  - Show risk predictions (visualized as **charts/graphs/gauges**).
  - Display comparative model results (e.g., Random Forest vs Logistic Regression).
  - Show lifestyle improvement tips from AI.

### 2.5 Blockchain & IPFS Integration

- Interact with blockchain via backend (no direct chain access from Flutter).
- Patients can grant/revoke doctor consent (trigger backend → blockchain smart contract).
- Upload/download encrypted records via backend API (stored in IPFS).

---

## 3. **UI/UX Requirements**

- **Theme**: Clean, healthcare-friendly (white/blue/green color palette).
- **Navigation**:
  - Bottom navigation bar (Dashboard, Records, Chat, Profile).
  - Role-based navigation (Patient vs Doctor).
- **Data Visualization**:
  - Risk predictions shown as **pie charts, line graphs, or health meters**.
  - Preventive suggestions shown in **cards**.
- **Chat UI**:
  - Modern messaging interface (similar to WhatsApp/Telegram).
  - Supports text, emojis, attachments (PDF medical reports).

---

## 4. **Technology Stack**

- **Framework**: Flutter (Dart)
- **State Management**: Riverpod / Bloc / Provider (choose one for maintainability)
- **Networking**: Dio / http (REST API calls to FastAPI backend)
- **Real-time Chat**: WebSockets (Flutter + FastAPI)
- **Storage**:
  - Secure Storage (for JWT tokens, user info)
  - Local DB (Hive/Isar for caching records & messages)
- **Notifications**: Firebase Cloud Messaging (push notifications for chats & doctor feedback)
- **Charts/Graphs**: fl_chart / syncfusion_flutter_charts

---

## 5. **API Integrations**

- **Auth APIs**: `/auth/register`, `/auth/login`
- **Patient APIs**: `/patient/data`, `/patient/predictions`, `/patient/upload-record`, `/patient/request-consultation`, `/patient/chat/{doctor_id}`, `/patient/feedback/{id}`
- **Doctor APIs**: `/doctor/requests`, `/doctor/accept-request`, `/doctor/patient/{id}`, `/doctor/feedback`, `/doctor/chat/{patient_id}`
- **Chat API**: `/chat/{room_id}` (WebSocket)
- **AI API**: `/ai/predict`, `/ai/tips/{id}`

---

## 6. **Security**

- Store JWT securely in Flutter secure storage.
- All API calls over HTTPS.
- Encrypted medical files before upload.
- Chat messages stored encrypted locally.

---

## 7. **Deployment**

- Android (Play Store-ready).
- iOS (App Store-ready).
- Use **Flutter flavors** for dev/test/prod builds.

---

## 8. **Future Scope**

- Video consultation (WebRTC integration).
- Wearable device data sync (Google Fit, Apple Health).
- AI-powered chatbot for instant health Q&A.
- Multilingual UI support.
