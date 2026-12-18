#!/bin/bash
# demo-app: writes the story from ../grep-demo/app.log into the journal, forever.
# The <N> prefix sets the journal priority: 3=err, 4=warning, 6=info, 7=debug.
lines=(
  "<6>Server starting on port 8080"
  "<7>Loading configuration from config.yml"
  "<6>Database connection established"
  "<4>Slow query took 2300ms"
  "<6>User alice logged in"
  "<3>Timeout calling payment service"
  "<7>Cache hit ratio 0.82"
  "<6>User bob logged in"
  "<3>Database connection lost"
  "<4>Retrying database connection"
  "<6>Database connection established"
  "<3>Request timeout on /api/orders"
  "<6>User alice logged out"
  "<4>Memory usage at 91%"
)
while true; do
  for l in "${lines[@]}"; do echo "$l"; sleep "${DEMO_DELAY:-3}"; done
done
