# Complete Healthcare Backend API Documentation

## Overview

This is a comprehensive FastAPI-based healthcare backend system with intelligent doctor recommendation, AI health predictions, real-time chat, and blockchain-based consent management. The system supports both patients and doctors with role-based access control.

## Base URL

```
http://localhost:8000
```

## Authentication

All authenticated endpoints require a Bearer token in the Authorization header:

```
Authorization: Bearer <your_jwt_token>
```

---

## 1. Authentication Endpoints

### POST /auth/register

Register a new user (patient or doctor)

**Request Body:**

```json
{
  "email": "user@example.com",
  "password": "securepassword",
  "full_name": "John Doe",
  "phone_number": "+1234567890",
  "role": "patient", // or "doctor"
  "date_of_birth": "1990-01-01",
  "gender": "male" // or "female"
}
```

**Response:**

```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": 1,
      "email": "user@example.com",
      "full_name": "John Doe",
      "role": "patient",
      "is_active": true,
      "is_verified": false
    },
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "token_type": "bearer"
  }
}
```

### POST /auth/login

Authenticate user and get access token

**Request Body:**

```json
{
  "email": "user@example.com",
  "password": "securepassword"
}
```

**Response:**

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "full_name": "John Doe",
    "role": "patient"
  }
}
```

### POST /auth/verify-doctor

Verify a doctor's credentials (admin only)

**Request Body:**

```json
{
  "doctor_id": 2,
  "medical_license": "MD123456",
  "specialization": "Cardiology"
}
```

**Response:**

```json
{
  "success": true,
  "message": "Doctor verified successfully"
}
```

---

## 2. Doctor Recommendation & Search Endpoints

### POST /doctors/recommend

Get AI-powered doctor recommendations based on patient data

**Headers:** `Authorization: Bearer <token>` (Patient role required)

**Request Body:**

```json
{
  "lifestyle_data": {
    "age": 35,
    "weight": 70.5,
    "height": 175.0,
    "exercise_frequency": "moderate",
    "smoking_status": "never",
    "alcohol_consumption": "occasional",
    "diet_type": "balanced",
    "sleep_hours": 7.5,
    "stress_level": "medium",
    "chronic_conditions": ["hypertension"],
    "current_medications": ["lisinopril"],
    "family_history": ["heart_disease"]
  }
}
```

**Response:**

```json
{
  "recommendations": [
    {
      "doctor": {
        "id": 5,
        "full_name": "Dr. Sarah Johnson",
        "email": "sarah.johnson@hospital.com",
        "specialization": "Cardiology",
        "years_of_experience": 12,
        "rating": 4.8,
        "location": "New York, NY",
        "consultation_fee": 150.0,
        "bio": "Specialized in preventive cardiology and heart disease management"
      },
      "match_score": 0.825,
      "match_reasons": [
        "Specializes in hypertension management",
        "High patient satisfaction rating",
        "Experience with similar cases"
      ],
      "estimated_wait_time": "2-3 days",
      "next_available_slot": "2024-01-15 14:00:00"
    }
  ]
}
```

### GET /doctors/search

Search doctors with filters

**Query Parameters:**

- `specialization` (string, optional): e.g., "cardiology"
- `location` (string, optional): e.g., "New York"
- `min_rating` (float, optional): e.g., 4.0
- `max_consultation_fee` (float, optional): e.g., 200.0
- `languages` (array, optional): e.g., ["english", "spanish"]
- `availability` (string, optional): "online", "offline", "both"

**Response:**

```json
{
  "doctors": [
    {
      "id": 5,
      "full_name": "Dr. Sarah Johnson",
      "specialization": "Cardiology",
      "rating": 4.8,
      "consultation_fee": 150.0,
      "location": "New York, NY",
      "availability": "both"
    }
  ],
  "total_count": 25,
  "page": 1,
  "per_page": 10
}
```

### GET /doctors/top-rated

Get top-rated doctors

**Query Parameters:**

- `limit` (int, optional, default=10): Number of doctors to return
- `specialization` (string, optional): Filter by specialization

**Response:**

```json
{
  "doctors": [
    {
      "id": 3,
      "full_name": "Dr. Michael Chen",
      "specialization": "Neurology",
      "rating": 4.9,
      "total_ratings": 156,
      "years_of_experience": 15
    }
  ]
}
```

### GET /doctors/by-condition

Get doctors who specialize in specific conditions

**Query Parameters:**

- `condition` (string, required): e.g., "diabetes", "hypertension"

**Response:**

```json
{
  "condition": "diabetes",
  "doctors": [
    {
      "id": 7,
      "full_name": "Dr. Lisa Rodriguez",
      "specialization": "Endocrinology",
      "rating": 4.7,
      "conditions_treated": ["diabetes", "thyroid_disorders", "metabolism"]
    }
  ]
}
```

### POST /doctors/rate

Rate a doctor after consultation

**Headers:** `Authorization: Bearer <token>` (Patient role required)

**Request Body:**

```json
{
  "doctor_id": 5,
  "consultation_id": 12,
  "rating": 5,
  "review": "Excellent doctor, very thorough and caring",
  "communication_rating": 5,
  "expertise_rating": 5,
  "timeliness_rating": 4
}
```

**Response:**

```json
{
  "success": true,
  "message": "Rating submitted successfully",
  "data": {
    "id": 23,
    "rating": 5,
    "review": "Excellent doctor, very thorough and caring"
  }
}
```

---

## 3. Patient Data & Health Management

### POST /patient/data

Submit patient health and lifestyle data

**Headers:** `Authorization: Bearer <token>` (Patient role required)

**Request Body:**

```json
{
  "lifestyle_data": {
    "age": 35,
    "weight": 70.5,
    "height": 175.0,
    "exercise_frequency": "moderate",
    "smoking_status": "never",
    "alcohol_consumption": "occasional",
    "diet_type": "balanced",
    "sleep_hours": 7.5,
    "stress_level": "medium",
    "chronic_conditions": ["hypertension"],
    "current_medications": ["lisinopril"],
    "family_history": ["heart_disease"],
    "blood_pressure_systolic": 130,
    "blood_pressure_diastolic": 85,
    "heart_rate": 72,
    "blood_glucose": 95.0,
    "cholesterol_total": 180.0,
    "bmi": 23.0
  },
  "medical_history": {
    "condition": "Hypertension",
    "diagnosis_date": "2023-01-15",
    "treatment": "Medication and lifestyle changes",
    "doctor_name": "Dr. Smith",
    "hospital": "General Hospital",
    "notes": "Blood pressure well controlled with medication"
  }
}
```

**Response:**

```json
{
  "success": true,
  "message": "Patient data submitted successfully",
  "data": {
    "lifestyle_data_id": 15,
    "medical_history_id": 8
  }
}
```

### GET /patient/predictions

Get AI health predictions based on patient data

**Headers:** `Authorization: Bearer <token>` (Patient role required)

**Response:**

```json
{
  "predictions": [
    {
      "id": 5,
      "risk_category": "cardiovascular",
      "risk_score": 0.65,
      "risk_level": "moderate",
      "description": "Moderate risk of cardiovascular events",
      "recommendations": [
        "Regular exercise 30 minutes daily",
        "Reduce sodium intake",
        "Monitor blood pressure weekly"
      ],
      "created_at": "2024-01-10T10:30:00"
    }
  ]
}
```

### POST /patient/consultation-request

Request consultation with a doctor

**Headers:** `Authorization: Bearer <token>` (Patient role required)

**Request Body:**

```json
{
  "doctor_id": 5,
  "subject": "Blood pressure concerns",
  "description": "Experiencing dizziness and elevated readings",
  "urgency": "normal"
}
```

**Response:**

```json
{
  "success": true,
  "message": "Consultation request sent successfully",
  "data": {
    "id": 12,
    "status": "pending",
    "doctor_id": 5,
    "subject": "Blood pressure concerns"
  }
}
```

---

## 4. AI Health Prediction Endpoints

### POST /ai/predict-health-risk

Get AI-powered health risk predictions

**Headers:** `Authorization: Bearer <token>`

**Request Body:**

```json
{
  "lifestyle_data": {
    "age": 45,
    "weight": 80.0,
    "height": 170.0,
    "exercise_frequency": "low",
    "smoking_status": "former",
    "alcohol_consumption": "moderate",
    "chronic_conditions": ["diabetes"],
    "family_history": ["heart_disease", "diabetes"]
  }
}
```

**Response:**

```json
{
  "predictions": [
    {
      "risk_category": "cardiovascular",
      "risk_score": 0.75,
      "risk_level": "high",
      "confidence": 0.87,
      "factors": [
        "Family history of heart disease",
        "Low exercise frequency",
        "Diabetes comorbidity"
      ],
      "recommendations": [
        "Increase physical activity to 150 minutes per week",
        "Monitor blood glucose levels daily",
        "Regular cardiovascular screening"
      ]
    },
    {
      "risk_category": "metabolic",
      "risk_score": 0.68,
      "risk_level": "moderate",
      "confidence": 0.82,
      "factors": ["Diabetes", "BMI above normal range"],
      "recommendations": [
        "Maintain healthy weight",
        "Follow diabetic diet plan"
      ]
    }
  ]
}
```

---

## 5. Chat & Communication

### WebSocket /ws/chat/{consultation_id}

Real-time chat between patient and doctor

**Connection:** `ws://localhost:8000/ws/chat/12?token=<jwt_token>`

**Message Format (Send):**

```json
{
  "message": "Hello doctor, I have some questions about my medication",
  "message_type": "text"
}
```

**Message Format (Receive):**

```json
{
  "id": 45,
  "sender_id": 1,
  "receiver_id": 5,
  "consultation_id": 12,
  "message": "Hello! I'm here to help. What questions do you have?",
  "message_type": "text",
  "is_encrypted": true,
  "created_at": "2024-01-10T14:30:00",
  "sender_name": "Dr. Sarah Johnson"
}
```

### POST /chat/send

Send a chat message

**Headers:** `Authorization: Bearer <token>`

**Request Body:**

```json
{
  "receiver_id": 5,
  "consultation_id": 12,
  "message": "Thank you for the consultation",
  "message_type": "text"
}
```

**Response:**

```json
{
  "success": true,
  "message": "Message sent successfully",
  "data": {
    "id": 46,
    "message": "Thank you for the consultation",
    "created_at": "2024-01-10T14:35:00"
  }
}
```

### GET /chat/history/{consultation_id}

Get chat history for a consultation

**Headers:** `Authorization: Bearer <token>`

**Response:**

```json
{
  "messages": [
    {
      "id": 45,
      "sender_id": 1,
      "receiver_id": 5,
      "message": "Hello doctor",
      "message_type": "text",
      "created_at": "2024-01-10T14:30:00",
      "sender_name": "John Doe"
    }
  ],
  "total_count": 15
}
```

---

## 6. Doctor-Specific Endpoints

### GET /doctor/requests

Get consultation requests (Doctor role required)

**Headers:** `Authorization: Bearer <token>` (Doctor role required)

**Response:**

```json
{
  "requests": [
    {
      "id": 12,
      "patient_id": 1,
      "subject": "Blood pressure concerns",
      "description": "Experiencing dizziness",
      "urgency": "normal",
      "status": "pending",
      "created_at": "2024-01-10T10:00:00",
      "patient_name": "John Doe"
    }
  ]
}
```

### POST /doctor/accept-request

Accept a consultation request

**Headers:** `Authorization: Bearer <token>` (Doctor role required)

**Request Body:**

```json
{
  "request_id": 12
}
```

**Response:**

```json
{
  "success": true,
  "message": "Consultation request accepted"
}
```

### POST /doctor/reject-request

Reject a consultation request

**Headers:** `Authorization: Bearer <token>` (Doctor role required)

**Request Body:**

```json
{
  "request_id": 12,
  "reason": "Schedule conflict"
}
```

**Response:**

```json
{
  "success": true,
  "message": "Consultation request rejected: Schedule conflict"
}
```

### GET /doctor/patient/{patient_id}

Get patient medical records (with consent)

**Headers:** `Authorization: Bearer <token>` (Doctor role required)

**Response:**

```json
{
  "patient_records": [
    {
      "id": 8,
      "condition": "Hypertension",
      "diagnosis_date": "2023-01-15",
      "treatment": "Medication and lifestyle changes",
      "notes": "Blood pressure well controlled"
    }
  ]
}
```

---

## 7. Error Responses

All endpoints may return error responses in the following format:

### 400 Bad Request

```json
{
  "success": false,
  "error": "Invalid request data",
  "detail": "Email format is invalid"
}
```

### 401 Unauthorized

```json
{
  "success": false,
  "error": "Authentication required",
  "detail": "Invalid or expired token"
}
```

### 403 Forbidden

```json
{
  "success": false,
  "error": "Insufficient permissions",
  "detail": "Doctor role required for this operation"
}
```

### 404 Not Found

```json
{
  "success": false,
  "error": "Resource not found",
  "detail": "Doctor with id 999 not found"
}
```

### 422 Validation Error

```json
{
  "success": false,
  "error": "Validation error",
  "detail": [
    {
      "loc": ["body", "email"],
      "msg": "field required",
      "type": "value_error.missing"
    }
  ]
}
```

### 500 Internal Server Error

```json
{
  "success": false,
  "error": "Internal server error",
  "detail": "An unexpected error occurred"
}
```

---

## 8. Data Models Reference

### User Model

```json
{
  "id": 1,
  "email": "user@example.com",
  "full_name": "John Doe",
  "phone_number": "+1234567890",
  "role": "patient",
  "date_of_birth": "1990-01-01",
  "gender": "male",
  "is_active": true,
  "is_verified": false,
  "created_at": "2024-01-01T00:00:00",
  "updated_at": "2024-01-01T00:00:00"
}
```

### Doctor Profile Model

```json
{
  "id": 5,
  "user_id": 5,
  "specialization": "Cardiology",
  "medical_license": "MD123456",
  "years_of_experience": 12,
  "rating": 4.8,
  "total_ratings": 124,
  "consultation_fee": 150.0,
  "bio": "Specialized in preventive cardiology",
  "location": "New York, NY",
  "languages": ["english", "spanish"],
  "availability": "both"
}
```

### Medical History Model

```json
{
  "id": 8,
  "patient_id": 1,
  "condition": "Hypertension",
  "diagnosis_date": "2023-01-15",
  "treatment": "Medication and lifestyle changes",
  "doctor_name": "Dr. Smith",
  "hospital": "General Hospital",
  "notes": "Blood pressure well controlled",
  "is_chronic": true,
  "severity": "moderate"
}
```

### Lifestyle Data Model

```json
{
  "id": 15,
  "patient_id": 1,
  "age": 35,
  "weight": 70.5,
  "height": 175.0,
  "exercise_frequency": "moderate",
  "smoking_status": "never",
  "alcohol_consumption": "occasional",
  "diet_type": "balanced",
  "sleep_hours": 7.5,
  "stress_level": "medium",
  "chronic_conditions": ["hypertension"],
  "current_medications": ["lisinopril"],
  "family_history": ["heart_disease"],
  "blood_pressure_systolic": 130,
  "blood_pressure_diastolic": 85,
  "heart_rate": 72,
  "bmi": 23.0
}
```

---

## 9. Authentication Flow

### For Patients:

1. **Register**: POST `/auth/register` with role="patient"
2. **Login**: POST `/auth/login` to get access token
3. **Submit Data**: POST `/patient/data` with lifestyle and medical data
4. **Get Recommendations**: POST `/doctors/recommend` for AI-powered suggestions
5. **Request Consultation**: POST `/patient/consultation-request`
6. **Chat**: Connect to WebSocket for real-time communication

### For Doctors:

1. **Register**: POST `/auth/register` with role="doctor"
2. **Get Verified**: Admin calls POST `/auth/verify-doctor`
3. **Login**: POST `/auth/login` to get access token
4. **View Requests**: GET `/doctor/requests` to see patient consultations
5. **Accept/Reject**: POST `/doctor/accept-request` or `/doctor/reject-request`
6. **Access Records**: GET `/doctor/patient/{id}` (with consent)
7. **Chat**: Connect to WebSocket for patient communication

---

## 10. AI & Machine Learning Features

### Health Risk Prediction

- Cardiovascular risk assessment
- Metabolic disorder prediction
- Mental health screening
- Chronic disease progression modeling

### Doctor Recommendation Algorithm

- Symptom-specialization matching
- Patient history analysis
- Doctor rating and experience weighting
- Geographic and availability optimization

### Intelligent Matching

- Real-time recommendation updates
- Multi-factor scoring system
- Personalized risk profiling
- Preventive care suggestions

---

## 11. Security Features

### Authentication & Authorization

- JWT token-based authentication
- Role-based access control (RBAC)
- Token expiration and refresh
- Secure password hashing

### Data Protection

- End-to-end message encryption
- Medical data anonymization
- HIPAA compliance measures
- Blockchain consent logging

### Privacy Controls

- Patient consent management
- Data access auditing
- Secure file handling
- Privacy-first design

---

## 12. Integration Guidelines for Flutter

### HTTP Client Setup

```dart
import 'package:dio/dio.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8000';
  late Dio dio;

  ApiService() {
    dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ));

    // Add token interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Add auth token to headers
        final token = getStoredToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
  }
}
```

### WebSocket Connection

```dart
import 'package:web_socket_channel/web_socket_channel.dart';

WebSocketChannel connectToChat(String consultationId, String token) {
  return WebSocketChannel.connect(
    Uri.parse('ws://localhost:8000/ws/chat/$consultationId?token=$token'),
  );
}
```

### Error Handling

```dart
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException('Connection timeout');
      case DioExceptionType.badResponse:
        return ApiException(
          error.response?.data['error'] ?? 'Server error',
          error.response?.statusCode,
        );
      default:
        return ApiException('Network error');
    }
  }
}
```

This comprehensive API documentation provides all the necessary information to build a Flutter app that integrates with the healthcare backend. The system offers powerful AI-driven features, real-time communication, and robust security measures for healthcare applications.
