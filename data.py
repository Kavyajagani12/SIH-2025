import psycopg2

# --- 1. Connection Parameters ---
PG_SUPERUSER_CONN = {
    "dbname": "postgres",  # Connect to default database
    "user": "postgres",
    "password": "Ananthari_18",  # <-- replace with your postgres superuser password
    "host": "localhost",
    "port": "6969"
}

PG_CONN = {
    "dbname": "wsir_data",
    "user": "anant",
    "password": "ananthari18",   # <-- must match CREATE USER password below
    "host": "localhost",
    "port": "6969"
}

# --- 2. Database & User Setup ---
def setup_database():
    conn = None
    cur = None
    try:
        conn = psycopg2.connect(**PG_SUPERUSER_CONN)
        conn.autocommit = True
        cur = conn.cursor()

        # 1. Create user if not exists
        cur.execute("SELECT 1 FROM pg_roles WHERE rolname = 'anant'")
        if cur.fetchone() is None:
            cur.execute("CREATE USER anant WITH PASSWORD 'ananthari18'")
            print("✅ User 'anant' created.")
        else:
            print("ℹ️ User 'anant' already exists.")

        # 2. Create database if not exists
        cur.execute("SELECT 1 FROM pg_database WHERE datname = 'wsir_data'")
        if cur.fetchone() is None:
            cur.execute("CREATE DATABASE wsir_data OWNER anant")
            print("✅ Database 'wsir_data' created.")
        else:
            print("ℹ️ Database 'wsir_data' already exists.")

        # 3. Grant privileges
        cur.execute("GRANT ALL PRIVILEGES ON DATABASE wsir_data TO anant")
        print("✅ Privileges granted to 'anant'.")
    except Exception as e:
        print("❌ Error setting up database:", e)
    finally:
        if cur:
            cur.close()
        if conn:
            conn.close()

# --- 3. DDL (Table Creation) ---
DDL_SQL = """
CREATE TABLE IF NOT EXISTS agency (
  agency_id        SERIAL PRIMARY KEY,
  agency_name      TEXT NOT NULL UNIQUE,
  created_at       TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS station (
  station_code     TEXT PRIMARY KEY,
  station_name     TEXT,
  station_type     TEXT,
  agency_id        INT REFERENCES agency(agency_id) ON DELETE SET NULL,
  state            TEXT,
  district         TEXT,
  tehsil           TEXT,
  block            TEXT,
  village          TEXT,
  latitude         NUMERIC(9,6),
  longitude        NUMERIC(9,6),
  major_basin      TEXT,
  tributary        TEXT,
  station_status   TEXT,
  description      TEXT,
  well_type        TEXT,
  well_depth_m     NUMERIC,
  well_aquifer_type TEXT,
  created_at       TIMESTAMPTZ DEFAULT now(),
  last_seen        TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS datatype (
  datatype_code    TEXT PRIMARY KEY,
  display_name     TEXT,
  unit             TEXT,
  description      TEXT
);

CREATE TABLE IF NOT EXISTS reading (
  reading_id       BIGSERIAL PRIMARY KEY,
  station_code     TEXT NOT NULL REFERENCES station(station_code) ON DELETE CASCADE,
  datatype_code    TEXT REFERENCES datatype(datatype_code),
  acquisition_mode TEXT,
  description      TEXT,
  data_value       NUMERIC,
  unit             TEXT,
  data_time        TIMESTAMPTZ NOT NULL,
  received_at      TIMESTAMPTZ DEFAULT now(),
  raw_payload      JSONB,
  CONSTRAINT reading_unique_station_time UNIQUE (station_code, data_time, datatype_code)
);

CREATE INDEX IF NOT EXISTS idx_reading_station_time ON reading (station_code, data_time DESC);
CREATE INDEX IF NOT EXISTS idx_reading_datatime ON reading (data_time);
CREATE INDEX IF NOT EXISTS idx_reading_datavalue ON reading (data_value);
"""

# --- 4. Create Tables ---
def create_tables():
    conn = None
    cur = None
    try:
        conn = psycopg2.connect(**PG_CONN)
        conn.autocommit = True
        cur = conn.cursor()
        cur.execute(DDL_SQL)
        print("✅ Tables created successfully!")
    except Exception as e:
        print("❌ Error creating tables:", e)
    finally:
        if cur:
            cur.close()
        if conn:
            conn.close()

# --- 5. Run Everything ---
if __name__ == "__main__":
    setup_database()
    create_tables()
