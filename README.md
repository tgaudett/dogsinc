# Dogs Inc

Dogs Inc is a project for managing dog-related data using a PostgreSQL database.

## Prerequisites

- Python 3.12+
- PostgreSQL
- Virtual Environment (`.venv`)

## Setup

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/your-repo/dogsinc.git
    cd dogsinc
    ```

2.  **Create and activate a virtual environment**:
    ```bash
    python -m venv .venv
    source .venv/bin/activate  # Linux/Mac
    .venv\Scripts\activate     # Windows
    ```

3.  **Install dependencies**:
    ```bash
    pip install python-dotenv psycopg[binary]
    ```

4.  **Configure environment variables**:
    Create a `.env` file in the root directory and add the following:
    ```env
    DB_NAME=dogsinc_db
    DB_USER=your_user
    DB_PASS=your_password
    DB_HOST=localhost
    DB_PORT=5432
    ```

## Usage

### Testing Database Connection

You can test your PostgreSQL connection using the `db_test.py` script:

```bash
python db_test.py
```

This script will attempt to connect to the database using the credentials provided in the `.env` file and print the database version if successful.
