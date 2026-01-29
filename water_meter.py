import random
import time
import sys
import os
from datetime import datetime

# Directory and file configuration
LOG_DIR = "hospital_data/active_logs"
LOG_FILE = os.path.join(LOG_DIR, "water_usage.log")
DEVICE = "Water_Meter_A"

def ensure_log_dir():
    if not os.path.exists(LOG_DIR):
        os.makedirs(LOG_DIR)

def log_data():
    ensure_log_dir()
    while True:
        timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        usage = random.randint(1, 10)
        with open(LOG_FILE, "a") as f:
            f.write(f"{timestamp} {DEVICE} {usage}\n")
        time.sleep(3)

def start():
    print(f"Water Meter started. Logging to: {LOG_FILE}")
    print("Press Ctrl+C to stop...")
    try:
        log_data()
    except KeyboardInterrupt:
        print("\nWater Meter stopped.")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 water_meter.py [start|stop]")
        sys.exit(1)
    
    if sys.argv[1] == "start":
        start()
    elif sys.argv[1] == "stop":
        print("Stop functionality not implemented in this version.")
    else:
        print("Invalid command. Use 'start' or 'stop'.")
