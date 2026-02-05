from flask import Flask, jsonify, request, send_from_directory
from flask_cors import CORS
import pyodbc

app = Flask(__name__)
CORS(app)

CONNECTION_STRING = (
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=localhost;'
    'DATABASE=recruiting_db;'
    'Trusted_Connection=yes;'
    'Connection Timeout=5;'
)

def get_db_connection():
    try:
        conn = pyodbc.connect(CONNECTION_STRING, timeout=5)
        return conn
    except Exception as e:
        app.logger.error("DB connection failed: %s", e)
        return None

def dict_from_row(row, cursor):
    if row is None:
        return {}
    return dict(zip([column[0] for column in cursor.description], row))

@app.route('/')
def home():
    return send_from_directory('.', 'index.html')

@app.route('/health', methods=['GET'])
def health():
    return jsonify({'status': 'ok'}), 200

@app.route('/api/filters', methods=['GET'])
def get_filters():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    cursor.execute('SELECT DISTINCT specialization FROM candidates ORDER BY specialization')
    specializations = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.execute('SELECT DISTINCT city FROM candidates ORDER BY city')
    cities = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.execute('SELECT DISTINCT gender FROM candidates ORDER BY gender')
    genders = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.execute('SELECT DISTINCT country_name FROM candidates WHERE country_name IS NOT NULL ORDER BY country_name')
    countries = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.execute('SELECT MIN(years_of_experience) as min_exp, MAX(years_of_experience) as max_exp FROM candidates')
    experience = dict_from_row(cursor.fetchone(), cursor)
    
    cursor.close()
    conn.close()
    
    return jsonify({
        'specializations': specializations,
        'cities': cities,
        'genders': genders,
        'countries': countries,
        'experience_range': {'min': experience['min_exp'], 'max': experience['max_exp']}
    })

@app.route('/api/candidates', methods=['GET'])
def get_candidates():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = 'SELECT * FROM candidates WHERE 1=1'
    params = []
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' AND years_of_experience >= ? AND years_of_experience <= ?'
    params.extend([min_experience, max_experience])
    
    cursor.execute(query, params)
    candidates = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(candidates)

@app.route('/api/stats/by-specialization', methods=['GET'])
def stats_by_specialization():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT specialization, COUNT(*) as count 
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' GROUP BY specialization ORDER BY count DESC'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/by-city', methods=['GET'])
def stats_by_city():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT city, COUNT(*) as count 
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' GROUP BY city ORDER BY count DESC'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/by-country', methods=['GET'])
def stats_by_country():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    gender = request.args.get('gender', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT country_id as id, country_name, COUNT(*) as value 
               FROM candidates 
               WHERE country_id IS NOT NULL 
               AND years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    query += ' GROUP BY country_id, country_name ORDER BY value DESC'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/by-continent', methods=['GET'])
def stats_by_continent():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    gender = request.args.get('gender', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT continent, COUNT(*) as count 
               FROM candidates 
               WHERE continent IS NOT NULL 
               AND years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    query += ' GROUP BY continent ORDER BY count DESC'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/gender-distribution', methods=['GET'])
def gender_distribution():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    city = request.args.get('city', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT gender, COUNT(*) as count 
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' GROUP BY gender'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/salary-by-specialization', methods=['GET'])
def salary_by_specialization():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT specialization, 
               AVG(expected_salary) as avg_salary, 
               MIN(expected_salary) as min_salary, 
               MAX(expected_salary) as max_salary
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' GROUP BY specialization ORDER BY avg_salary DESC'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/salary-vs-experience', methods=['GET'])
def salary_vs_experience():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    
    query = '''SELECT years_of_experience, AVG(expected_salary) as avg_salary
               FROM candidates WHERE 1=1'''
    params = []
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    query += ' GROUP BY years_of_experience ORDER BY years_of_experience'
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/certificates-vs-salary', methods=['GET'])
def certificates_vs_salary():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT num_certificates, expected_salary, specialization, years_of_experience
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    cursor.execute(query, params)
    result = [dict_from_row(row, cursor) for row in cursor.fetchall()]
    
    cursor.close()
    conn.close()
    
    return jsonify(result)

@app.route('/api/stats/summary', methods=['GET'])
def summary_stats():
    conn = get_db_connection()
    if conn is None:
        return jsonify({'error': 'DB connection failed'}), 503
    cursor = conn.cursor()
    
    specialization = request.args.get('specialization', '')
    city = request.args.get('city', '')
    gender = request.args.get('gender', '')
    country = request.args.get('country', '')
    min_experience = request.args.get('min_experience', 0)
    max_experience = request.args.get('max_experience', 100)
    
    query = '''SELECT 
               COUNT(*) as total_candidates,
               AVG(expected_salary) as avg_salary,
               AVG(CAST(years_of_experience AS FLOAT)) as avg_experience,
               AVG(CAST(num_certificates AS FLOAT)) as avg_certificates
               FROM candidates 
               WHERE years_of_experience >= ? AND years_of_experience <= ?'''
    params = [min_experience, max_experience]
    
    if specialization:
        query += ' AND specialization = ?'
        params.append(specialization)
    
    if city:
        query += ' AND city = ?'
        params.append(city)
    
    if gender:
        query += ' AND gender = ?'
        params.append(gender)
    
    if country:
        query += ' AND country_name = ?'
        params.append(country)
    
    cursor.execute(query, params)
    result = dict_from_row(cursor.fetchone(), cursor)
    
    cursor.close()
    conn.close()
    
    return jsonify(result)


if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)