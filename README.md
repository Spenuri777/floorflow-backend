# FloorFlow Server

**FloorFlow Server** is the backend application for a floor plan layout designer (floor plan creator). It is built using **Spring Boot**, utilizes **Spring Data JPA** to interact with a **MySQL** database, and provides user authentication as well as CRUD operations.

---

## Technologies Used

- **Language:** Java 17
- **Framework:** Spring Boot
- **Database:** MySQL

---

## API Endpoints

The server exposes two main controllers for authorization and project management. All endpoints communicate using JSON.

### 🔐 Authentication

- `POST /api/auth/register` - Register a new user account
- `POST /api/auth/login` - Authenticate an existing user

### 📐 Projects

- `GET /api/projects/user/{userId}` - Retrieve list of project summaries for a specific user
- `GET /api/projects/{id}` - Retrieve the full layout details of a specific project
- `POST /api/projects/user/{userId}` - Create a new, blank project for a user
- `PUT /api/projects/{id}` - Update the name and layout/data of a project
- `DELETE /api/projects/{id}` - Delete a project
