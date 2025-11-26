# Moondream Station commands file

install:
    pip install -e .

uninstall:
    pip uninstall -y moondream-station 2>/dev/null || true

start:
    #!/usr/bin/env sh
    screen -dmS moondream-station moondream-station

stop:
    #!/usr/bin/env sh
    screen -S moondream-station -X quit 2>/dev/null || true
    pkill -f moondream-station 2>/dev/null || true

console:
    moondream-station

status:
    #!/usr/bin/env sh
    screen -list | grep moondream-station || echo "No moondream-station session found"
