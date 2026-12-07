# Full-Stack Library Management System

A full-stack library management application built with Java, Spring Boot, React, TypeScript, and MySQL. The platform enables users to browse books, manage loans, submit reviews, communicate with library administrators, and pay overdue fees.

The project demonstrates RESTful API development, relational database design, role-based access control, transaction management, and third-party service integration.

## Tech Stack

| Layer | Technologies |
|---|---|
| Frontend | React 18, TypeScript, React Router |
| Backend | Java 17, Spring Boot 3.2, Spring Data JPA |
| Database | MySQL, Hibernate |
| Authentication | Auth0, OAuth 2.0, JWT, Spring Security |
| Payment | Stripe API |
| Build Tools | Maven, npm |
| Version Control | Git, GitHub |

## Key Features

### Book Catalog

- Browse and search books with pagination.
- View book details, availability, ratings, and user reviews.
- Track available book copies as users check out and return books.

### Loan Management

- Check out, return, and renew books.
- Track active loans, due dates, and borrowing history.
- Validate book availability and prevent duplicate checkouts.
- Calculate overdue fees and manage outstanding balances.
- Use transactional service methods to maintain consistency across inventory, loan, and history records.

### Authentication and Authorization

- Integrate Auth0 for user authentication.
- Use JWT-based authentication for protected REST endpoints.
- Implement role-based access control for regular users and administrators.
- Validate administrator permissions on restricted management operations.

### Review and Rating System

- Allow authenticated users to submit book ratings and written reviews.
- Prevent duplicate reviews through backend validation and frontend controls.
- Display existing reviews and book ratings.

### Library Administration

- Add and remove books from the catalog.
- Manage book quantities and inventory availability.
- Review and respond to user-submitted messages.
- Provide separate management functionality for administrators.

### Payment Integration

- Integrate Stripe for overdue fee payments.
- Create payment intents through backend APIs.
- Provide a frontend payment interface and outstanding balance management.

## System Architecture

The application follows a layered architecture with a clear separation of frontend presentation, backend business logic, and data persistence.

**React / TypeScript Frontend**

↓

**RESTful API / Spring Security**

↓

**Controller Layer**

↓

**Service Layer**

↓

**Repository Layer — Spring Data JPA**

↓

**MySQL Database**

External integrations:

- Auth0 — authentication and authorization.
- Stripe — payment processing.

## Engineering Highlights

- **Layered Architecture:** Separates controllers, business services, repositories, entities, and request/response models to improve maintainability.
- **RESTful API Design:** Supports book management, loan operations, reviews, messaging, administration, and payments.
- **Transaction Management:** Uses Spring's transactional service methods to coordinate related database operations.
- **Business Logic Validation:** Enforces book availability, borrowing rules, duplicate review prevention, and administrator permissions.
- **Relational Data Modeling:** Organizes application data into book, checkout, history, review, message, and payment entities.
- **Reusable Frontend Components:** Implements modular React components for book search, pagination, reviews, loan management, and administration.

## Project Structure

- `backend/spring-boot-library/`
  - `config/` — application and security configuration
  - `controller/` — REST API endpoints
  - `service/` — business logic
  - `dao/` — data access repositories
  - `entity/` — database entities
  - `requestmodels/` — API request models
  - `responsemodels/` — API response models
  - `utils/` — shared utilities

- `frontend/react-library/`
  - `src/layouts/` — application pages and UI components
  - `src/models/` — TypeScript data models
  - `src/Auth/` — authentication components
  - `src/lib/` — API and authentication configuration

## Getting Started

### Prerequisites

- Java 17
- Maven or Maven Wrapper
- Node.js and npm
- MySQL
- Auth0 account and API configuration
- Stripe test-mode credentials

### Backend Setup

Navigate to the backend directory:

`cd backend/spring-boot-library`

Configure the MySQL connection, database schema, Auth0 settings, Stripe credentials, and local HTTPS configuration.

Start the Spring Boot application:

`mvn spring-boot:run`

### Frontend Setup

Navigate to the frontend directory:

`cd frontend/react-library`

Install dependencies:

`npm install`

Start the development server on Windows:

`npm start`

The application is configured for local HTTPS development, with the frontend running on port 3000 and the backend on port 8443.

Local certificates, authentication settings, and database configuration must be prepared before running the application.

## Future Improvements

- Expand automated unit and integration testing.
- Introduce centralized exception handling and structured error responses.
- Improve concurrency control for inventory and loan operations.
- Strengthen payment verification and authorization.
- Add CI/CD pipelines and automated deployment workflows.

## Author

**Piao Hou**

Computer Science — Kennesaw State University

- GitHub: https://github.com/phou8913
- LinkedIn: https://www.linkedin.com/in/piaohou/
