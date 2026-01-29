import random
import time
import sys
import os
from datetime import datetime

# Directory and file configuration
LOG_DIR = "hospital_data/active_logs"
LOG_FILE = os.path.join(LOG_DIR, "heart_rate.log")
DEVICES = ["HeartRate_Monitor_A", "HeartRate_Monitor_B"]

def ensure_log_dir():
    if not os.path.exists(LOG_DIR):
        os.makedirs(LOG_DIR)

def log_data():
    ensure_log_dir()
    while True:
        timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        for device in DEVICES:
            heart_rate = random.randint(60, 100)
            with open(LOG_FILE, "a") as f:
                f.write(f"{timestamp} {device} {heart_rate}\n")
        time.sleep(1)

def start():
    print(f"Heart Rate Monitor started. Logging to: {LOG_FILE}")
    print("Press Ctrl+C to stop...")
    try:
        log_data()
    except KeyboardInterrupt:
        print("\nHeart Rate Monitor stopped.")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 heart_monitor.py [start|stop]")
        sys.exit(1)
    
    if sys.argv[1] == "start":
        start()
    elif sys.argv[1] == "stop":
        print("Stop functionality not implemented in this version.")
    else:
        print("Invalid command. Use 'start' or 'stop'.")
