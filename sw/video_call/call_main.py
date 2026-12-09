"""
Videollamada en una sola ventana sobre el enlace RFSoC.

    python call_main.py --peer 192.168.1.10 --board 192.168.1.10 --name Mac
    python call_main.py --peer 192.168.1.11 --board 192.168.1.11 --name Windows

--peer   adonde se envía el video (la placa local, puerto 9000)
--listen puerto donde llega el video remoto (la placa lo entrega en 9001)
--board  IP de la placa para mostrar sus contadores (panel UDP 9003), opcional
Prueba local sin placas: python call_main.py --peer 127.0.0.1 --peer-port 9001

Usa el código de streaming-laser (M. Recabarren): --sl <carpeta>, o la variable
STREAMING_LASER, o por defecto ~/Documents/GitHub/streaming-laser.
Correr con el Python del entorno de streaming-laser (PySide6, av, opencv).
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def _find_streaming_laser(argv):
    path = None
    if "--sl" in argv:
        i = argv.index("--sl")
        path = argv[i + 1]
        del argv[i:i + 2]
    path = path or os.environ.get("STREAMING_LASER") or os.path.expanduser("~/Documents/GitHub/streaming-laser")
    if not os.path.isfile(os.path.join(path, "gui", "main_window.py")):
        sys.exit(f"streaming-laser no encontrado en {path} (use --sl <carpeta>)")
    return os.path.abspath(path)


SL = _find_streaming_laser(sys.argv)
sys.path[:0] = [HERE, SL]

from PySide6.QtWidgets import QApplication  # noqa: E402

from call_window import CallWindow  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sl", help="carpeta de streaming-laser (ya leída arriba)")
    ap.add_argument("--peer", default="127.0.0.1")
    ap.add_argument("--peer-port", type=int, default=9000)
    ap.add_argument("--listen", type=int, default=9001)
    ap.add_argument("--board", default=None)
    ap.add_argument("--name", default="")
    ap.add_argument("--bitrate", type=int, default=2, help="Mbps")
    args, qt_args = ap.parse_known_args()

    if sys.platform == "darwin":
        os.environ["OPENCV_AVFOUNDATION_SKIP_AUTH"] = "0"

    app = QApplication([sys.argv[0]] + qt_args)
    app.setApplicationName("Streaming Laser Call")
    app.setOrganizationName("Streaming Laser")
    w = CallWindow(peer_host=args.peer, peer_port=args.peer_port, listen_port=args.listen,
                   name=args.name, board_host=args.board, bitrate_mbps=args.bitrate)
    w.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
