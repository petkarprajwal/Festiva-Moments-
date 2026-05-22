import json
import urllib.request
import urllib.error


def post(url, data):
    req = urllib.request.Request(
        url,
        data=json.dumps(data).encode('utf-8'),
        headers={'Content-Type': 'application/json'},
    )
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            print(r.read().decode('utf-8'))
    except urllib.error.HTTPError as e:
        print('HTTP', e.code, e.reason)
        print(e.read().decode('utf-8'))
    except Exception as e:
        print('ERROR', e)


print('HEALTH:')
try:
    with urllib.request.urlopen('http://localhost:8000/health', timeout=15) as r:
        print(r.read().decode('utf-8'))
except Exception as e:
    print('HEALTH ERROR', e)

print('\nCHAT:')
post('http://localhost:8000/api/chat', {'query': 'How to plan a wedding timeline?'})

print('\nGENERATE PLAN:')
post(
    'http://localhost:8000/api/generate-plan',
    {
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
    },
)
