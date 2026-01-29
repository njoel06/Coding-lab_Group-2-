# Hospital Data Monitoring System

## Files
- heart_monitor.py
- temp_sensor.py
- water_meter.py
- archive_logs.sh
- analyze_logs.sh

## Setup
```bash
mkdir -p hospital_data/{active_logs,log_archive/{heart_data_archive,temp_data_archive,water_data_archive},reports}
chmod +x archive_logs.sh analyze_logs.sh

python3 heart_monitor.py start
python3 temp_sensor.py start
python3 water_meter.py start

./archive_logs.sh

./analyze_logs.sh

hospital_data/
├── active_logs/
├── log_archive/
│   ├── heart_data_archive/
│   ├── temp_data_archive/
│   └── water_data_archive/
└── reports/
