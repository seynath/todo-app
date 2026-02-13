# Mini Task Tracker - Full-Stack Application

A modern, full-featured task management application built with Spring Boot and React, featuring real-time updates, JWT authentication, and a beautiful UI.

## 🚀 Features

### Backend (Spring Boot)
- ✅ RESTful API with clean layered architecture (Controller → Service → Repository)
- ✅ JWT-based authentication and authorization
- ✅ MySQL database with JPA/Hibernate
- ✅ Real-time updates via WebSockets (STOMP over SockJS)
- ✅ Server-side caching with Spring Cache
- ✅ Pagination and filtering support
- ✅ Comprehensive validation with Bean Validation
- ✅ Global exception handling
- ✅ Swagger/OpenAPI documentation
- ✅ CORS configuration

### Frontend (React + Vite)
- ✅ Modern React 19 with TypeScript
- ✅ Tailwind CSS v4 + shadcn/ui components
- ✅ Redux Toolkit for state management
- ✅ React Router for navigation
- ✅ Real-time task updates via WebSocket
- ✅ Search, filter, and sort functionality
- ✅ Client-side validation
- ✅ Pagination with intuitive UI
- ✅ Loading states and error handling
- ✅ Toast notifications (Sonner)
- ✅ Responsive design

## 📋 Prerequisites

- **Java 21** (required for backend compilation)
- **Maven 3.6+**
- **Node.js 18+** and npm
- **MySQL 8.0+** (Aiven Cloud MySQL already configured)

## 🛠️ Setup Instructions

### 1. Clone the Repository

```bash
cd /Users/seynaththenura/Downloads/Projects/ishadya
```

### 2. Backend Setup

```bash
cd server

# Compile the backend (requires Java 21)
JAVA_HOME=$(/usr/libexec/java_home -v 21) mvn clean compile

# Run the application
JAVA_HOME=$(/usr/libexec/java_home -v 21) mvn spring-boot:run
```

The backend will start on `http://localhost:8080`

**Database Setup:**
- The application is pre-configured to connect to Aiven Cloud MySQL
- Database scripts are available in `server/dbscript/`
- See `server/dbscript/README.md` for detailed setup instructions

**API Documentation:**
- Swagger UI: `http://localhost:8080/swagger-ui.html`
- OpenAPI JSON: `http://localhost:8080/v3/api-docs`

### 3. Frontend Setup

```bash
cd client

# Install dependencies
npm install

# Run the development server
npm run dev
```

The frontend will start on `http://localhost:5173`

### 4. Default Credentials

```
Username: admin
Password: admin123
```

## 🏗️ Project Structure

```
ishadya/
├── server/                 # Spring Boot backend
│   ├── src/main/java/com/ishadya/tasktracker/
│   │   ├── config/        # Security, WebSocket, Swagger config
│   │   ├── controller/    # REST controllers
│   │   ├── dto/           # Request/Response DTOs
│   │   ├── exception/     # Exception handling
│   │   ├── model/         # JPA entities
│   │   ├── repository/    # Data repositories
│   │   ├── security/      # JWT utilities
│   │   └── service/       # Business logic
│   ├── src/main/resources/
│   │   └── application.properties
│   ├── dbscript/          # Database scripts
│   └── pom.xml
│
└── client/                # React frontend
    ├── src/
    │   ├── components/    # Reusable UI components
    │   ├── pages/         # Page components
    │   ├── services/      # API services
    │   ├── store/         # Redux store
    │   ├── types/         # TypeScript types
    │   ├── App.tsx
    │   └── main.tsx
    ├── package.json
    └── vite.config.ts
```

## 🔑 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login and get JWT token

### Tasks (Requires Authentication)
- `GET /api/tasks` - Get all tasks (with pagination, search, filter)
- `GET /api/tasks/{id}` - Get task by ID
- `POST /api/tasks` - Create new task
- `PUT /api/tasks/{id}` - Update task
- `DELETE /api/tasks/{id}` - Delete task

### WebSocket
- Connect to `/ws`
- Subscribe to `/topic/tasks` for real-time updates

## 🎨 Tech Stack

### Backend
- Spring Boot 3.4.3
- Java 17
- MySQL 8.0
- Spring Security + JWT
- Spring WebSocket
- Spring Cache
- Springdoc OpenAPI
- Lombok

### Frontend
- React 19
- TypeScript
- Vite
- Tailwind CSS v4
- shadcn/ui
- Redux Toolkit
- React Router DOM
- Axios
- STOMP/SockJS
- Sonner (notifications)

## 📝 Development Notes

- The backend requires **Java 21** for compilation due to Maven compiler compatibility
- Frontend uses Vite proxy to forward `/api` and `/ws` requests to the backend
- WebSocket connection is established automatically on the task list page
- Real-time updates are broadcasted to all connected clients
- JWT tokens are stored in localStorage and automatically attached to API requests

## 🧪 Testing

### Backend
```bash
cd server
JAVA_HOME=$(/usr/libexec/java_home -v 21) mvn test
```

### Frontend
```bash
cd client
npm run build  # Verify production build
```

## 📄 License

This project is created for educational purposes.

## 👤 Author

Seynath Thenura

---

**Happy Task Tracking! 🎯**
