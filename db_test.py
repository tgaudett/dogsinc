import os
import sys
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

# Check for required environment variables
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASS = os.getenv("DB_PASS")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")

if not all([DB_NAME, DB_USER, DB_PASS, DB_HOST, DB_PORT]):
    print("Error: Missing database credentials in .env file.")
    sys.exit(1)

try:
    import psycopg
except ImportError:
    print("Error: 'psycopg' library not found. Install it with: pip install psycopg[binary]")
    sys.exit(1)

def test_db_connection():
    """Attempts to connect to the PostgreSQL database."""
    conn_str = f"dbname={DB_NAME} user={DB_USER} password={DB_PASS} host={DB_HOST} port={DB_PORT}"
    
    try:
        # Connect to the database
        with psycopg.connect(conn_str) as conn:
            with conn.cursor() as cur:
                # Execute a simple query
                cur.execute("SELECT version();")
                db_version = cur.fetchone()
                print("Connection successful!")
                print(f"PostgreSQL version: {db_version[0]}")
    except Exception as e:
        print(f"Error: Unable to connect to the database. {e}")
        sys.exit(1)

if __name__ == "__main__":
    test_db_connection()
