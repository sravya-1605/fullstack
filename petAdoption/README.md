# Pet Adoption Platform

A comprehensive pet adoption platform that connects people looking to adopt pets with owners or shelters offering them. The platform features pet browsing, adoption applications, background checks, and real-time communication between adopters and shelters.

## Features

### Frontend (React + Vite)
- **Pet Browsing**: Browse available pets with advanced filtering by type, breed, location
- **User Authentication**: Secure login/registration with JWT tokens
- **Adoption Applications**: Submit detailed adoption requests with personal information
- **Real-time Communication**: WebSocket-based messaging system
- **Responsive Design**: Mobile-friendly interface
- **Admin Dashboard**: Management interface for shelters and administrators

### Backend (Spring Boot + MySQL)
- **RESTful APIs**: Complete CRUD operations for pets, users, and adoption requests
- **JWT Authentication**: Secure token-based authentication
- **Database Management**: MySQL with JPA/Hibernate for data persistence
- **WebSocket Support**: Real-time messaging capabilities
- **Background Check System**: User verification and approval workflow
- **Role-based Access**: Different permissions for users, shelters, and admins

## Tech Stack

### Frontend
- React 19.1.1
- Vite 7.1.7
- React Router DOM 7.9.2
- Axios 1.6.0
- React Toastify 9.1.3
- SockJS & STOMP for WebSocket
- Lucide React for icons

### Backend
- Spring Boot 3.2.0
- Spring Security 6.x
- Spring Data JPA
- Spring WebSocket
- MySQL 8.0
- JWT (jjwt 0.11.5)
- Maven

## Prerequisites

- Node.js 16+ and npm
- Java 17+
- MySQL 8.0+
- Maven 3.6+

## Installation & Setup

### 1. Database Setup

1. Install MySQL 8.0+
2. Create a database named `pet_adoption`:
   ```sql
   CREATE DATABASE pet_adoption;
   ```
3. Update database credentials in `backend/src/main/resources/application.yml`:
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://localhost:3306/pet_adoption?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
       username: your_username
       password: your_password
   ```

### 2. Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies and run the application:
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```

   The backend will start on `http://localhost:8080`

### 3. Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd /Users/tadikondasaimanikanta/Downloads/petAdoption
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm run dev
   ```

   The frontend will start on `http://localhost:5173`

## Default Credentials

The application comes with pre-populated sample data:

### Admin User
- Username: `admin`
- Password: `admin123`
- Role: ADMIN

### Shelter User
- Username: `shelter1`
- Password: `shelter123`
- Role: SHELTER

### Regular User
- Username: `john_doe`
- Password: `user123`
- Role: USER

## API Endpoints

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `GET /api/auth/check-username` - Check username availability
- `GET /api/auth/check-email` - Check email availability

### Pets
- `GET /api/pets` - Get all pets
- `GET /api/pets/available` - Get available pets
- `GET /api/pets/search` - Search pets with filters
- `GET /api/pets/types` - Get pet types
- `GET /api/pets/breeds` - Get breeds by type
- `GET /api/pets/{id}` - Get pet by ID
- `POST /api/pets` - Create pet (Shelter/Admin only)
- `PUT /api/pets/{id}` - Update pet (Shelter/Admin only)
- `DELETE /api/pets/{id}` - Delete pet (Shelter/Admin only)

### Adoption Requests
- `GET /api/adoption-requests` - Get all requests (Admin only)
- `GET /api/adoption-requests/my-requests` - Get user's requests
- `GET /api/adoption-requests/shelter-requests` - Get shelter's requests
- `POST /api/adoption-requests` - Create adoption request
- `PUT /api/adoption-requests/{id}/approve` - Approve request (Shelter/Admin only)
- `PUT /api/adoption-requests/{id}/reject` - Reject request (Shelter/Admin only)
- `DELETE /api/adoption-requests/{id}` - Delete request

### WebSocket
- `/ws` - WebSocket endpoint for real-time communication
- `/topic/public` - Public chat messages
- `/topic/notifications` - Adoption notifications

## Database Schema

### Users Table
- User authentication and profile information
- Role-based access (USER, SHELTER, ADMIN)
- Background check status and notes

### Pets Table
- Pet information including breed, age, health status
- Shelter association
- Adoption status tracking

### Adoption Requests Table
- Adoption applications with detailed information
- Status tracking (PENDING, APPROVED, REJECTED)
- Review notes and timestamps

### Messages Table
- Real-time communication between users
- Adoption request context

## Features in Detail

### Pet Management
- **Pet Profiles**: Detailed pet information with photos, health records, and characteristics
- **Advanced Search**: Filter by type, breed, location, age, and health status
- **Shelter Management**: Shelters can add, edit, and manage their pet listings

### Adoption Process
- **Application System**: Comprehensive adoption request forms
- **Review Workflow**: Shelters can review and approve/reject applications
- **Background Checks**: User verification system with approval workflow
- **Status Tracking**: Real-time updates on application status

### Communication
- **Real-time Messaging**: WebSocket-based chat between adopters and shelters
- **Notifications**: Instant updates on adoption status changes
- **Context-aware**: Messages linked to specific adoption requests

### User Management
- **Role-based Access**: Different interfaces for users, shelters, and admins
- **Profile Management**: Complete user profiles with contact information
- **Background Verification**: Admin-managed user verification system

## Development

### Running Tests
```bash
# Backend tests
cd backend
mvn test

# Frontend tests
npm test
```

### Building for Production
```bash
# Backend
cd backend
mvn clean package

# Frontend
npm run build
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please open an issue in the repository or contact the development team.