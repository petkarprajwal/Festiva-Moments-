const http = require('http');
const data = JSON.stringify({
  event_type: 'Wedding',
  city: 'Bangalore',
  guest_count: 350,
  budget: 700000,
  event_date: '2026-12-05',
  event_duration_days: 2,
  venue_type: 'Outdoor',
  theme: 'Royal',
  food_type: 'Mixed',
  catering_style: 'Buffet',
  entertainment: 'Live Band',
  decoration_style: 'Floral',
  photography: 'Yes',
  has_live_stream: 'No',
  season: 'Winter',
  weather: 'Sunny',
  accommodation_required: 'Yes',
  parking_required: 'Yes',
  preferred_vendor_category: 'Catering',
  state: 'Karnataka',
  venue_capacity: 600,
  vendor_count: 8,
});

const options = {
  hostname: 'localhost',
  port: 4173,
  path: '/api/predict-budget',
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Content-Length': Buffer.byteLength(data),
  },
};

const req = http.request(options, (res) => {
  console.log('status', res.statusCode);
  let body = '';
  res.on('data', (chunk) => (body += chunk));
  res.on('end', () => console.log('body', body));
});

req.on('error', (error) => console.error('error', error.message));
req.write(data);
req.end();
