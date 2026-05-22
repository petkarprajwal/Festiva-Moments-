import json
import subprocess
import sys

payload = {
    'event_type': 'Wedding',
    'city': 'Bangalore',
    'state': 'Karnataka',
    'venue_type': 'Indoor',
    'theme': 'Royal',
    'food_type': 'Mixed',
    'catering_style': 'Buffet',
    'entertainment': 'Live Band',
    'decoration_style': 'Floral',
    'photography': 'Yes',
    'has_live_stream': 'No',
    'season': 'Winter',
    'weather': 'Sunny',
    'accommodation_required': 'Yes',
    'parking_required': 'Yes',
    'preferred_vendor_category': 'Catering',
    'event_date': '2026-12-05',
    'event_duration_days': 2,
    'guest_count': 350,
    'venue_capacity': 600,
    'vendor_count': 8,
    'budget': 700000,
}

proc = subprocess.Popen(
    [sys.executable, 'Backend\pythonBridge.py', 'quote_analysis'],
    stdin=subprocess.PIPE,
    stdout=subprocess.PIPE,
    stderr=subprocess.PIPE,
    text=True,
)
stdout, stderr = proc.communicate(json.dumps(payload))
print('STDOUT:')
print(stdout)
print('STDERR:')
print(stderr)
print('RETURN CODE:', proc.returncode)
