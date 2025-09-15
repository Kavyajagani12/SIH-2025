import psycopg2
import requests
from psycopg2.extras import Json

# --- PostgreSQL connection ---
PG_CONN = {
    "dbname": "wsir_data",
    "user": "anant",
    "password": "ananthari18",
    "host": "localhost",
    "port": "6969"
}

# --- WRIS API endpoint ---
API_URL = "https://indiawris.gov.in/api/groundwater/level"

# --- Parameters: adjust as needed ---
params = {"stateName": "Odisha", "districtName": "Baleshwar", "agencyName": "CGWB", "startdate":"2023-11-01", "enddate": "2024-10-31", "pageinteger":0, "sizeinteger":1000}

def fetch_and_insert_data():
    # 1️⃣ Fetch data from WRIS API
    response = requests.get(API_URL, params=params)
    print(response.status_code)
    print(response.url)
    if response.status_code != 200:
        print("❌ API call failed:", response.status_code)
        return

    records = response.json()
    if not records:
        print("⚠️ No data returned by API")
        return

    # 2️⃣ Connect to PostgreSQL
    conn = psycopg2.connect(**PG_CONN)
    cur = conn.cursor()

    for r in records:
        # --- Insert agency ---
        cur.execute("""
            INSERT INTO agency (agency_name)
            VALUES (%s)
            ON CONFLICT (agency_name) DO NOTHING
            RETURNING agency_id
        """, (r["agencyName"],))
        agency_id = cur.fetchone()[0] if cur.rowcount > 0 else None

        # --- Insert station ---
        cur.execute("""
            INSERT INTO station (
                station_code, station_name, station_type, agency_id, state, district,
                tehsil, block, village, latitude, longitude, major_basin, tributary,
                station_status, description, well_type, well_depth_m, well_aquifer_type
            )
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
            ON CONFLICT (station_code) DO UPDATE
            SET last_seen = now()
        """, (
            r.get("stationCode"), r.get("stationName"), r.get("stationType"), agency_id,
            r.get("state"), r.get("district"), r.get("tehsil"), r.get("block"), r.get("village"),
            r.get("latitude"), r.get("longitude"), r.get("majorBasin"), r.get("tributary"),
            r.get("stationStatus"), r.get("description"), r.get("wellType"),
            r.get("wellDepth"), r.get("wellAquiferType")
        ))

        # --- Insert datatype ---
        cur.execute("""
            INSERT INTO datatype (datatype_code, display_name, unit, description)
            VALUES (%s,%s,%s,%s)
            ON CONFLICT (datatype_code) DO NOTHING
        """, (r.get("datatypeCode"), r.get("datatypeCode"), r.get("unit"), r.get("description")))

        # --- Insert reading ---
        dt = r["dataTime"]
        data_time_str = f"{dt['year']}-{dt['monthValue']:02d}-{dt['dayOfMonth']:02d} {dt['hour']:02d}:{dt['minute']:02d}:00"
        cur.execute("""
            INSERT INTO reading (
                station_code, datatype_code, acquisition_mode, description,
                data_value, unit, data_time, raw_payload
            )
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s)
            ON CONFLICT (station_code, data_time, datatype_code) DO NOTHING
        """, (
            r.get("stationCode"), r.get("datatypeCode"), r.get("dataAcquisitionMode"),
            r.get("description"), r.get("dataValue"), r.get("unit"),
            data_time_str, Json(r)
        ))

    conn.commit()
    print(f"✅ Inserted {len(records)} records into the database")
    cur.close()
    conn.close()

if __name__ == "__main__":
    fetch_and_insert_data()
