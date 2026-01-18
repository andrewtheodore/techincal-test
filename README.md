# Huawei Technical Test

## Project Structure
```
huawei-technical-test/
├── backend/          # 1. Backend Development (Express.js)
├── automation/       # 2. Automation Testing (Cron Jobs)
└── sql/              # 3. Data Processing (SQL Queries)
```

---

## 1. Backend Development (Express.js)

### Setup & Run
```bash
cd backend
npm install
node server.js
```
Server runs on `http://localhost:3000`

### API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/forms` | Get all form data |
| GET | `/api/forms/:id` | Get single form data |
| POST | `/api/forms` | Create new form data |
| PUT | `/api/forms/:id` | Update form data |
| DELETE | `/api/forms/:id` | Delete form data |

### Example Usage
```bash
# Create new form data
curl -X POST http://localhost:3000/api/forms \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","message":"Hello"}'

# Get all data
curl http://localhost:3000/api/forms

# Get single data
curl http://localhost:3000/api/forms/1

# Update data
curl -X PUT http://localhost:3000/api/forms/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"John Updated"}'

# Delete data
curl -X DELETE http://localhost:3000/api/forms/1
```

---

## 2. Automation Testing (Cron Jobs)

### Files
- `collect_data.sh` - Data collection script
- `cleanup_data.sh` - Data cleansing script (deletes files > 30 days)
- `crontab_config.txt` - Crontab configuration

### Installation
```bash
# Make scripts executable
chmod +x automation/collect_data.sh
chmod +x automation/cleanup_data.sh

# Install crontab
crontab -e
# Add the following lines:

# Data collection at 08:00, 12:00, 15:00 WIB
0 8 * * * /path/to/automation/collect_data.sh
0 12 * * * /path/to/automation/collect_data.sh
0 15 * * * /path/to/automation/collect_data.sh

# CSV collection every 3 hours
0 */3 * * * /path/to/automation/collect_data.sh

# Cleanup daily at 01:00
0 1 * * * /path/to/automation/cleanup_data.sh
```

### Output Format
Files saved to `/home/cron/` with format: `cron_{MMDDYYYY}_{HH.MM}.csv`

Example: `cron_12192024_15.00.csv`

---

## 3. Data Processing (SQL Queries)

### Query 1: Add employee Albert
```sql
INSERT INTO employees (name, position, join_date, year_of_experience, salary)
VALUES ('Albert', 'Engineer', '2024-01-24', 2.5, 50);
```

### Query 2: Update Engineer salary to $85
```sql
UPDATE employees SET salary = 85 WHERE position = 'Engineer';
```

### Query 3: Total salary expenditure in 2021
```sql
SELECT SUM(salary) AS total_salary_expenditure_2021
FROM employees
WHERE join_date <= '2021-12-31'
AND (release_date IS NULL OR release_date >= '2021-01-01');
```

### Query 4: Top 3 employees by experience
```sql
SELECT name, position, year_of_experience, salary
FROM employees
ORDER BY year_of_experience DESC
LIMIT 3;
```

### Query 5: Engineers with experience <= 3 years (Subquery)
```sql
SELECT name, position, join_date, year_of_experience, salary
FROM employees
WHERE position = 'Engineer'
AND year_of_experience IN (
    SELECT year_of_experience FROM employees WHERE year_of_experience <= 3
);
```

---

## Author
Technical Test - Huawei
