import sqlite3
import pandas as pd
import json
import os
import sys

# Configuration - This script looks for your database in the main folder
DB_PATH = 'participants.db' 
OUTPUT_FILE = 'analysis/extracted_trajectories.csv'

def extract_data():
    if not os.path.exists(DB_PATH):
        print(f"❌ Error: {DB_PATH} not found. You need to complete a trial first!")
        sys.exit(1)

    print("📊 Connecting to CursorLab Database...")
    conn = sqlite3.connect(DB_PATH)
    
    # Selecting participants who finished (Status 3, 4, or 5)
    query = "SELECT uniqueid, datastring FROM participants WHERE status IN (3, 4, 5)"
    df = pd.read_sql_query(query, conn)
    
    if df.empty:
        print("⚠️  No completed participant records found.")
        return

    extracted_rows = []

    print(f"⚙️  Processing {len(df)} participant records...")
    for _, row in df.iterrows():
        try:
            participant_data = json.loads(row['datastring'])
            for event in participant_data['data']:
                trial = event['trialdata']
                if 'mouse_tracking' in trial:
                    for pos in trial['mouse_tracking']:
                        extracted_rows.append({
                            'id': row['uniqueid'],
                            'trial': trial.get('trial_index', 0),
                            'stimulus': trial.get('stimulus', 'unknown'),
                            'x': pos['x'],
                            'y': pos['y'],
                            'time_ms': pos['t']
                        })
        except Exception as e:
            print(f"⚠️  Skipping ID {row['uniqueid']}: {e}")

    # Exporting the clean CSV
    result_df = pd.DataFrame(extracted_rows)
    result_df.to_csv(OUTPUT_FILE, index=False)
    
    print("-" * 30)
    print(f"✅ SUCCESS: {len(result_df)} data points exported to {OUTPUT_FILE}")
    print("-" * 30)
    conn.close()

if __name__ == "__main__":
    extract_data()