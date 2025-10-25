# Find Your Vote NJ 🗳️

[![CI/CD Pipeline](https://github.com/charlc22/findyourvote-nj/actions/workflows/ci-cd.yml/badge.svg)](https://github.com/charlc22/findyourvote-nj/actions/workflows/ci-cd.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js Version](https://img.shields.io/badge/node-%3E%3D18.0.0-brightgreen)](https://nodejs.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-13+-blue.svg)](https://www.postgresql.org/)

An interactive web application that helps New Jersey residents discover information about their congressional districts, representatives, and upcoming elections. Built with modern web technologies to provide a seamless, user-friendly experience for civic engagement.

[Live Demo](#) | [Report Bug](https://github.com/charlc22/findyourvote-nj/issues) | [Request Feature](https://github.com/charlc22/findyourvote-nj/issues)

---

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Database Setup](#database-setup)
  - [Environment Variables](#environment-variables)
- [Usage](#usage)
- [API Documentation](#api-documentation)
- [Deployment](#deployment)
- [CI/CD Pipeline](#cicd-pipeline)
- [Contributing](#contributing)
- [License](#license)
- [Contact](#contact)
- [Acknowledgments](#acknowledgments)

---

## Features

- **Interactive District Map**: Explore all 12 New Jersey congressional districts with an interactive Leaflet map
- **Zip Code Search**: Quickly find your district by entering your zip code (handles multi-district zip codes)
- **Comprehensive Candidate Information**: View detailed candidate profiles including biographies, party affiliation, and contact information
- **Election Information**: Stay informed with election dates, registration deadlines, and early voting periods
- **Dual View Toggle**: Switch between House districts and Senate race views
- **Real-time Updates**: Dynamic data fetching from PostgreSQL database
- **Responsive Design**: Mobile-friendly interface built with Tailwind CSS
- **Clean Architecture**: Separation of concerns with React frontend and Express backend

---

## Tech Stack

### Frontend
![React](https://img.shields.io/badge/react-%2320232a.svg?style=for-the-badge&logo=react&logoColor=%2361DAFB)
![TailwindCSS](https://img.shields.io/badge/tailwindcss-%2338B2AC.svg?style=for-the-badge&logo=tailwind-css&logoColor=white)
![Leaflet](https://img.shields.io/badge/Leaflet-199900?style=for-the-badge&logo=Leaflet&logoColor=white)

- **React 18.2** - Modern UI library with hooks
- **React-Leaflet 4.2** - Interactive mapping component
- **Tailwind CSS 3.4** - Utility-first CSS framework
- **Lucide React** - Beautiful icon library
- **GeoJSON** - Geographic data format for district boundaries

### Backend
![NodeJS](https://img.shields.io/badge/node.js-6DA55F?style=for-the-badge&logo=node.js&logoColor=white)
![Express.js](https://img.shields.io/badge/express.js-%23404d59.svg?style=for-the-badge&logo=express&logoColor=%2361DAFB)
![Postgres](https://img.shields.io/badge/postgres-%23316192.svg?style=for-the-badge&logo=postgresql&logoColor=white)

- **Node.js 18+** - JavaScript runtime
- **Express 4.21** - Minimalist web framework
- **PostgreSQL** - Robust relational database
- **node-postgres (pg)** - PostgreSQL client for Node.js
- **CORS** - Cross-origin resource sharing middleware

### DevOps & Tools
![GitHub Actions](https://img.shields.io/badge/github%20actions-%232671E5.svg?style=for-the-badge&logo=githubactions&logoColor=white)

- **GitHub Actions** - Automated CI/CD pipeline
- **dotenv** - Environment variable management
- **ESLint** - Code linting and formatting

---

## Architecture

```
findyourvote-nj/
├── src/                      # React frontend application
│   ├── components/           # Reusable React components
│   │   ├── Map/              # Interactive Leaflet map
│   │   ├── DistrictInfo.js   # District and candidate details
│   │   ├── ElectionInfo.js   # Election information panel
│   │   └── Navbar.js         # Navigation with zip search
│   ├── data/                 # GeoJSON district boundaries
│   ├── utils/                # Helper functions
│   ├── App.js                # Main application component
│   └── index.js              # React entry point
│
├── server/                   # Express backend API
│   ├── routes/               # API endpoint definitions
│   │   └── api.js            # RESTful route handlers
│   ├── config/               # Configuration files
│   │   └── db.js             # PostgreSQL connection
│   └── server.js             # Express server setup
│
├── Queries/                  # SQL database scripts
│   ├── TableCreates.sql      # Database schema
│   └── District[1-12].sql    # Candidate data per district
│
├── .github/workflows/        # CI/CD pipeline configuration
└── public/                   # Static assets
```

---

## Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v18.0.0 or higher) - [Download](https://nodejs.org/)
- **npm** (v9.0.0 or higher) - Comes with Node.js
- **PostgreSQL** (v13 or higher) - [Download](https://www.postgresql.org/download/)
- **Git** - [Download](https://git-scm.com/downloads)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/charlc22/findyourvote-nj.git
   cd findyourvote-nj
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env
   ```
   Then edit `.env` with your database credentials (see [Environment Variables](#environment-variables))

### Database Setup

1. **Create PostgreSQL database**
   ```bash
   # Access PostgreSQL shell
   psql -U postgres

   # Create database
   CREATE DATABASE findyourvote;
   \q
   ```

2. **Run database schema**
   ```bash
   psql -U postgres -d findyourvote -f Queries/TableCreates.sql
   ```

3. **Import district data** (optional, for testing)
   ```bash
   # Example: Import District 1 data
   psql -U postgres -d findyourvote -f Queries/District1.sql
   ```

### Environment Variables

Create a `.env` file in the root directory with the following variables:

```env
# Server Configuration
PORT=3001

# PostgreSQL Database - Option 1: Connection String (recommended)
DATABASE_URL=postgresql://username:password@localhost:5432/findyourvote

# PostgreSQL Database - Option 2: Individual Parameters
DB_USER=your_postgres_username
DB_PASSWORD=your_postgres_password
DB_HOST=localhost
DB_NAME=findyourvote
DB_PORT=5432
DB_SSL=false

# Frontend Configuration
REACT_APP_API_URL=http://localhost:3001/api
```

---

## Usage

### Development Mode

1. **Start the backend server** (Terminal 1)
   ```bash
   node server/server.js
   ```
   Backend will run on `http://localhost:3001`

2. **Start the React development server** (Terminal 2)
   ```bash
   npm start
   ```
   Frontend will open at `http://localhost:3000`

3. **Access the application**
   - Navigate to `http://localhost:3000` in your browser
   - Enter a zip code (e.g., `07302`) to find your district
   - Click on districts on the map to explore
   - Toggle between House and Senate views

### Production Build

```bash
# Build the React app for production
npm run build

# Serve the production build (backend + static files)
node server/server.js
```

---

## API Documentation

### Base URL
```
http://localhost:3001/api
```

### Endpoints

#### Get House Candidates by District
```http
GET /api/house/candidates/:District_Number
```
**Response:**
```json
[
  {
    "Candidate_ID": 1,
    "Name": "John Doe",
    "Party": "Democratic",
    "Incumbent": true,
    "Biography": "...",
    "Website": "https://example.com",
    "Contact_Info": "contact@example.com",
    "Image_URL": "https://example.com/image.jpg",
    "District_Number": 1
  }
]
```

#### Get House District Information
```http
GET /api/house/districts/:District_Number
```

#### Get Senate Candidates
```http
GET /api/senate/candidates
```

#### Get Senate Race Information
```http
GET /api/senate/race
```

#### Health Check
```http
GET /health
```

---

## Deployment

### Deploy to Railway

1. **Install Railway CLI**
   ```bash
   npm i -g @railway/cli
   ```

2. **Login and initialize**
   ```bash
   railway login
   railway init
   ```

3. **Add PostgreSQL**
   ```bash
   railway add --plugin postgresql
   ```

4. **Deploy**
   ```bash
   railway up
   ```

5. **Set environment variables** in Railway dashboard

### Deploy to Render

1. Create a new Web Service on [Render](https://render.com)
2. Connect your GitHub repository
3. Add a PostgreSQL database
4. Set environment variables from `.env.example`
5. Deploy automatically on push to `main`

### Deploy to Vercel (Frontend) + Railway (Backend)

**Frontend (Vercel):**
```bash
npm install -g vercel
vercel
```

**Backend (Railway):**
Follow Railway instructions above, then update `REACT_APP_API_URL` in Vercel environment variables.

---

## CI/CD Pipeline

This project uses **GitHub Actions** for continuous integration and deployment.

### Workflow Features
- **Multi-version Node.js testing** (Node 18.x and 20.x)
- **Automated testing** with Jest
- **Build verification** for React app
- **Backend syntax checking** for server files
- **Security auditing** with npm audit
- **Artifact uploads** for builds and coverage reports

### Workflow Triggers
- Push to `main` branch
- Push to any `claude/**` branch
- Pull requests to `main`

### View Pipeline Status
Check the Actions tab on GitHub: [CI/CD Pipeline](https://github.com/charlc22/findyourvote-nj/actions)

---

## Contributing

Contributions are what make the open-source community amazing! Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Contribution Guidelines
- Follow the existing code style
- Write meaningful commit messages
- Add tests for new features
- Update documentation as needed

---

## License

Distributed under the MIT License. See `LICENSE` file for more information.

---

## Contact

**Your Name** - [@your_twitter](https://twitter.com/your_twitter) - your.email@example.com

**Project Link**: [https://github.com/charlc22/findyourvote-nj](https://github.com/charlc22/findyourvote-nj)

---

## Acknowledgments

- [NJ Redistricting Commission](https://www.njredistricting.org/) - District boundary data (2022 adopted maps)
- [NJ.gov Open Data](https://data.nj.gov/) - Zip code to district mapping API
- [BallotPedia](https://ballotpedia.org/) - Candidate information
- [Leaflet](https://leafletjs.com/) - Interactive mapping library
- [React-Leaflet](https://react-leaflet.js.org/) - React components for Leaflet
- [Tailwind CSS](https://tailwindcss.com/) - CSS framework

---

**Built with ❤️ for civic engagement in New Jersey**
