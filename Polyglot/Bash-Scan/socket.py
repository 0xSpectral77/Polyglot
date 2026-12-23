import socket
import sys

address = (sys.argv[1], int(sys.argv[2]))
print(address)

socket1 = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
socket1.settimeout(0.1)

try:
    socket1.connect(address)
    sys.exit(0)
except Exception:
    sys.exit(1)