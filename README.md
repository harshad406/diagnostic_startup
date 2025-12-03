🧪 Diagnostic Lab Management System  
 Flutter (Frontend) + Flask (Backend) + PostgreSQL + Supabase

A complete SaaS solution for managing diagnostic labs.  
Supports Patients, Tests, Bookings, Reports (PDF upload), Analytics, JWT Authentication, and Premium UI.

Features

Authentication
- JWT-based login  
- Auto token expiry handling  
- Secure API communication

Patients Module
- Add, edit, delete patients  
- View patient details  
- Search & filter

Tests Module
- Manage diagnostic tests  
- Pricing  
- Required sample quantity  
- CRUD operations

 Bookings Module
- Create booking (Patient + Test + Date)  
- Update booking status (Pending / Completed)  
- Automatic linking to reports

 Reports Module
- Upload PDF reports  
- Supabase cloud storage integration  
- View report online  
- Link report to booking

 Dashboard & Analytics
- Total patients, tests, bookings  
- Graphs using FL Chart  
- Modern UI + animations

 Premium UI (Flutter Web)
- Collapsible sidebar  
- Glassmorphism cards  
- Smooth transitions  
- Dark theme  
- Responsive layout (upcoming)

 Tech Stack

Frontend
- Flutter 3.x (Web + Mobile)
- fl_chart
- file_picker
- url_launcher
- google_fonts

Backend
- Python Flask
- Flask-JWT-Extended
- PostgreSQL
- SQLAlchemy (models)
- Supabase Storage (PDF upload)
- Gunicorn (Production server)

Deployment
- Backend: Railway  
- Frontend: Netlify (Flutter web)  
- Storage: Supabase  


## 📦 Project Structure

