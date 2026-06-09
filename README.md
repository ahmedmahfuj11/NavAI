# NavAI 🧭

NavAI is an interactive web application for navigating long AI chatbot
conversations. It will let users search, organize, and quickly return to
previous prompts within one conversation, reducing scrolling and improving
productivity with tools such as ChatGPT, Gemini, and Claude.

## Current Status 

NavAI is in active development. The initial full-stack foundation is available:

- Next.js frontend with an initial login interface
- Spring Boot backend foundation
- PostgreSQL database service
- Docker Compose development environment

Authentication, conversation storage, prompt search, prompt organization, and
AI-provider integration are planned next.

## Architecture

```text
Next.js frontend
      |
Spring Boot REST API
      |
PostgreSQL database
      |
External AI providers
```

| Part | Technology | Purpose |
| --- | --- | --- |
| Frontend | Next.js, React, TypeScript, Tailwind CSS | User interface and prompt navigation |
| Backend | Java, Spring Boot, WebFlux, Spring Security | API, authentication, and application logic |
| Database | PostgreSQL, Spring Data JPA, Flyway | Users, conversations, prompts, and migrations |
| Development runtime | Docker Compose | Runs the complete local stack |

## Repository Structure

```text
NavAI/
├── frontend/navai/        # Next.js frontend
├── backend/               # Spring Boot backend
├── docker/                # Frontend and backend Dockerfiles
├── docs/                  # Project documentation
├── docker-compose.yml     # Local full-stack environment
└── .env.example           # Required environment variables
```

## Run Locally With Docker

Requirements:

- Docker
- Docker Compose

Clone the repository and create the local environment file:

```bash
git clone https://github.com/ahmedmahfuj11/NavAI.git
cd NavAI
cp .env.example .env
```

Set a local database password in `.env`, then start the complete stack:

```bash
docker compose up --build
```

Available services:

```text
Frontend:   http://localhost:3002
Backend:    http://localhost:8082
PostgreSQL: localhost:5434
```

Stop the services:

```bash
docker compose down
```

Remove the local database volume as well:

```bash
docker compose down -v
```

## Development Roadmap

```text
initial full-stack setup
-> user authentication
-> conversation and prompt persistence
-> prompt search, filtering, and organization
-> AI-provider integration
-> testing and CI/CD
-> production deployment
```

The intended result is a lightweight AI-chat interface where users can first log in and then focus on the useful prompts inside long conversations instead of manually
scrolling through the full chat history in the AI chat interface.
