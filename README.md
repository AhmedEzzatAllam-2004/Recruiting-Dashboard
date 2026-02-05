# Recruiting Dashboard

Professional HR analytics and data visualization dashboard powered by Flask and SQL Server.

## Prerequisites

- Python 3.8+
- SQL Server 2019+
- ODBC Driver 17 for SQL Server

## Quick Start

### 1. Setup Virtual Environment

```bash
python -m venv .venv
.venv\Scripts\Activate.ps1
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Database Setup

Ensure SQL Server is running and create the `recruiting_db` database:

```sql
CREATE DATABASE recruiting_db;
```

### 4. Seed Database

Run the SQL seeder script to create tables and populate sample data:

```bash
sqlcmd -S localhost -E -d recruiting_db -i seed_db.sql
```

**Optional flags:**
- `--truncate`: Clear existing data before seeding

### 5. Start Application

```bash
python app.py
```

Server runs at: **http://localhost:5000**

### 6. Run Tests

```bash
python scripts/smoke_test.py
```

## Project Structure

```
recruiting-dashboard/
├── app.py                 # Flask API server
├── index.html             # Dashboard UI
├── seed_db.sql            # Database schema and sample data
├── requirements.txt       # Python dependencies
├── scripts/
│   └── smoke_test.py      # API endpoint tests
└── README.md
```

## Features

- 📊 **Interactive Dashboard** - Real-time data visualization
- 🗺️ **World Map** - Global candidate distribution
- 📈 **Analytics Charts** - Salary, experience, specialization trends
- 🔍 **Advanced Filters** - Filter by country, city, specialization, experience
- 💾 **SQL Server Integration** - Scalable data management
- ⚡ **RESTful API** - Complete API for data queries

## API Endpoints

### Filters
- `GET /api/filters` - Available filter options

### Statistics
- `GET /api/stats/summary` - Summary statistics
- `GET /api/stats/by-country` - Candidates by country
- `GET /api/stats/by-city` - Candidates by city
- `GET /api/stats/by-specialization` - Candidates by specialization
- `GET /api/stats/gender-distribution` - Gender breakdown
- `GET /api/stats/salary-by-specialization` - Average salary by role
- `GET /api/stats/salary-vs-experience` - Salary vs experience correlation
- `GET /api/stats/certificates-vs-salary` - Certificate impact on salary
- `GET /api/stats/by-continent` - Candidates by continent

### Query Parameters

All statistics endpoints support:
- `specialization` - Filter by job specialization
- `country` - Filter by country
- `city` - Filter by city
- `gender` - Filter by gender
- `min_experience` - Minimum years of experience
- `max_experience` - Maximum years of experience

**Example:**
```
GET /api/stats/by-country?specialization=Software Engineer&min_experience=3&max_experience=8
```

## Database

### candidates table

| Column | Type | Description |
|--------|------|-------------|
| id | INT | Primary key |
| name | NVARCHAR(200) | Candidate name |
| specialization | NVARCHAR(150) | Job specialization |
| years_of_experience | INT | Years of work experience |
| city | NVARCHAR(100) | City location |
| country_name | NVARCHAR(100) | Country name |
| country_id | NVARCHAR(8) | Country code |
| continent | NVARCHAR(50) | Continent |
| expected_salary | DECIMAL(18,2) | Expected salary |
| gender | NVARCHAR(20) | Gender |
| num_certificates | INT | Number of certificates |
| created_at | DATETIME | Record creation date |

## Configuration

Update connection settings in `app.py`:

```python
CONNECTION_STRING = (
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=localhost;'
    'DATABASE=recruiting_db;'
    'Trusted_Connection=yes;'
    'Connection Timeout=5;'
)
```

## Development

### Enable Debug Mode

```bash
set FLASK_ENV=development
python app.py
```

### View Logs

Flask logs API requests and database errors to console.

## Browser Support

- Chrome/Edge (Recommended)
- Firefox
- Safari

## License

© 2025 Recruiting Dashboard. All rights reserved.