import random
import time
import sys
import os
from datetime import datetime

# Directory and file configuration
LOG_DIR = "hospital_data/active_logs"
LOG_FILE = os.path.join(LOG_DIR, "temperature.log")
DEVICES = ["Temp_Sensor_A", "Temp_Sensor_B"]

def ensure_log_dir():
    if not os.path.exists(LOG_DIR):
        os.makedirs(LOG_DIR)

def log_data():
    ensure_log_dir()
    while True:
        timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        for device in DEVICES:
            temperature = round(random.uniform(36.0, 39.5), 1)
            with open(LOG_FILE, "a") as f:
                f.write(f"{timestamp} {device} {temperature}\n")
        time.sleep(2)

def start():
    print(f"Temperature Sensor started. Logging to: {LOG_FILE}")
    print("Press Ctrl+C to stop...")
    try:
        log_data()
    except KeyboardInterrupt:
        print("\nTemperature Sensor stopped.")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 temp_sensor.py [start|stop]")
        sys.exit(1)
    
    if sys.argv[1] == "start":
        start()
    elif sys.argv[1] == "stop":
        print("Stop functionality not implemented in this version.")
    else:
        print("Invalid command. Use 'start' or 'stop'.")
