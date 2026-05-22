import requests

# Test different configurations for Wedding event type
wedding_configs = [
    {
        'event_type': 'Wedding',
        'city': 'Mumbai',
        'theme': 'Royal',
        'venue_type': 'Indoor',
        'food_type': 'Mixed',
        'catering_style': 'Buffet',
        'entertainment': 'Live Band',
        'decoration_style': 'Floral',
        'guest_count': 350,
        'budget': 700000
    },
    {
        'event_type': 'Wedding',
        'city': 'Mumbai',
        'theme': 'Modern',
        'venue_type': 'Outdoor',
        'food_type': 'Veg',
        'catering_style': 'Plated',
        'entertainment': 'DJ',
        'decoration_style': 'Minimal',
        'guest_count': 300,
        'budget': 600000
    }
]

print('Testing Wedding configurations:')
for i, config in enumerate(wedding_configs, 1):
    try:
        response = requests.post('http://localhost:8000/api/predict-budget', json=config, timeout=10)
        if response.status_code == 200:
            result = response.json()
            print(f'Wedding Config {i}: Predicted Cost = {result.get("predicted_cost", "N/A")}')
        else:
            print(f'Wedding Config {i}: Error {response.status_code}')
    except Exception as e:
        print(f'Wedding Config {i}: Exception {e}')

# Test different configurations for Corporate event type
corporate_configs = [
    {
        'event_type': 'Corporate',
        'city': 'Bangalore',
        'theme': 'Modern',
        'venue_type': 'Banquet Hall',
        'food_type': 'Mixed',
        'catering_style': 'Food Stations',
        'entertainment': 'DJ',
        'decoration_style': 'Minimal',
        'guest_count': 200,
        'budget': 500000
    },
    {
        'event_type': 'Corporate',
        'city': 'Bangalore',
        'theme': 'Traditional',
        'venue_type': 'Indoor',
        'food_type': 'Veg',
        'catering_style': 'Buffet',
        'entertainment': 'Live Band',
        'decoration_style': 'Luxury',
        'guest_count': 150,
        'budget': 400000
    }
]

print('\nTesting Corporate configurations:')
for i, config in enumerate(corporate_configs, 1):
    try:
        response = requests.post('http://localhost:8000/api/predict-budget', json=config, timeout=10)
        if response.status_code == 200:
            result = response.json()
            print(f'Corporate Config {i}: Predicted Cost = {result.get("predicted_cost", "N/A")}')
        else:
            print(f'Corporate Config {i}: Error {response.status_code}')
    except Exception as e:
        print(f'Corporate Config {i}: Exception {e}')