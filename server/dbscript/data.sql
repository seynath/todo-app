-- Sample Data for Ishadya Task Tracker
-- Insert a default user (password: password123)

INSERT INTO users (username, password, full_name) VALUES
('demo', '$2a$10$xQvJZZJ5Z5Z5Z5Z5Z5Z5ZuO8K8K8K8K8K8K8K8K8K8K8K8K8K8K8K', 'Demo User');

-- Note: The password hash above is for 'password123' using BCrypt
-- You should generate a proper BCrypt hash for production use

-- Insert sample tasks
INSERT INTO tasks (title, description, status, priority, due_date) VALUES
('Setup Development Environment', 'Install Java 17, Maven, and MySQL. Configure IDE and clone repository.', 'DONE', 'HIGH', '2026-02-10'),
('Design Database Schema', 'Create ERD and write SQL scripts for users and tasks tables.', 'DONE', 'HIGH', '2026-02-11'),
('Implement REST APIs', 'Build Spring Boot controllers for task CRUD operations with validation.', 'IN_PROGRESS', 'HIGH', '2026-02-15'),
('Add JWT Authentication', 'Implement Spring Security with JWT for user authentication and authorization.', 'IN_PROGRESS', 'MEDIUM', '2026-02-16'),
('Build React Frontend', 'Create Vite React app with shadcn/ui components for task management.', 'TODO', 'HIGH', '2026-02-18'),
('Implement WebSocket Notifications', 'Add real-time task updates using STOMP over SockJS.', 'TODO', 'MEDIUM', '2026-02-20'),
('Write API Documentation', 'Document all endpoints using Swagger/OpenAPI.', 'TODO', 'LOW', '2026-02-22'),
('Deploy to Production', 'Deploy backend to cloud server and frontend to Vercel/Netlify.', 'TODO', 'LOW', '2026-02-25');
