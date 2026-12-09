"""
Ventana única tipo videollamada (estilo Meet) sobre los widgets existentes.

- Video remoto ocupa la ventana; la cámara local va en miniatura (PiP) abajo a la derecha.
- Barra inferior: botón Llamar / Colgar, estado y datos del enlace RFSoC.
- Panel lateral plegable con los controles originales:
    pestaña "Envío"      -> StreamControlsWidget + estadísticas de bitrate enviado
    pestaña "Recepción"  -> configuración del receptor + estadísticas de bitrate recibido
    pestaña "Llamada"    -> IP/puerto del destino, puerto de escucha, panel de la placa
- La lógica de envío es la de MainWindow (se hereda); la de recepción reutiliza
  NetworkReceiverWorker igual que ReceiverWindow.
"""
import json
import socket

import cv2
from PySide6.QtCore import Qt, QThread, QTimer, Slot
from PySide6.QtGui import QImage, QPixmap
from PySide6.QtWidgets import (
    QComboBox,
    QFormLayout,
    QFrame,
    QGroupBox,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QPushButton,
    QSpinBox,
    QTabWidget,
    QVBoxLayout,
    QWidget,
)

from gui.main_window import MainWindow
from gui.widgets import BitrateStatsWidget, StreamControlsWidget, WebcamWidget
from video.network_receiver_worker import NetworkReceiverWorker

CALL_STYLE = """
QMainWindow { background: #202124; }
QLabel#remote { background: #000; color: #9aa0a6; font-size: 18px; border-radius: 12px; }
QLabel#pip { background: #3c4043; border: 2px solid #5f6368; border-radius: 10px; }
QLabel#tag { background: rgba(32,33,36,170); color: #e8eaed; padding: 3px 8px; border-radius: 6px; }
QWidget#bottombar { background: #202124; }
QLabel#bar { color: #e8eaed; font-size: 13px; }
QLabel#link { color: #9aa0a6; font-size: 12px; }
QPushButton#call { background: #1e8e3e; color: white; font-size: 15px; font-weight: 600;
                   border: none; border-radius: 22px; padding: 10px 26px; }
QPushButton#call[active="true"] { background: #d93025; }
QPushButton#round { background: #3c4043; color: #e8eaed; border: none; border-radius: 22px;
                    padding: 10px 16px; font-size: 13px; }
QPushButton#round:checked { background: #8ab4f8; color: #202124; }
QComboBox#cam { background: #3c4043; color: #e8eaed; border: none; border-radius: 6px; padding: 4px 8px; }
QTabWidget::pane { border: none; }
QWidget#side { background: #f1f3f4; border-radius: 12px; }
"""


class CallWindow(MainWindow):
    def __init__(self, peer_host="127.0.0.1", peer_port=9000, listen_port=9001,
                 name="", board_host=None, bitrate_mbps=2):
        self._peer_host = peer_host
        self._peer_port = peer_port
        self._listen_port = listen_port
        self._name = name
        self._board_host = board_host
        self._rx_thread = None  # type: QThread | None
        self._rx_worker = None  # type: NetworkReceiverWorker | None
        self._in_call = False
        super().__init__()  # llama a _setup_ui / _connect_signals de esta clase

        self.setWindowTitle(f"Streaming Laser · Llamada{' — ' + name if name else ''}")
        self.setGeometry(80, 60, 1280, 800)
        self.setStyleSheet(CALL_STYLE)
        self.stream_controls.bitrate_slider.setValue(int(bitrate_mbps))
        self._apply_call_settings()

        self._link_sock = None
        self._link_timer = QTimer(self)
        self._link_timer.timeout.connect(self._poll_link)
        if board_host:
            self._link_sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
            self._link_sock.setblocking(False)
            self._link_timer.start(1000)

    # ------------------------------------------------------------------ UI
    def _setup_ui(self):
        central = QWidget()
        self.setCentralWidget(central)
        root = QHBoxLayout(central)
        root.setContentsMargins(12, 12, 12, 0)
        root.setSpacing(12)

        # ---- escenario (video remoto + PiP) y barra inferior
        stage_col = QVBoxLayout()
        stage_col.setSpacing(8)
        root.addLayout(stage_col, 4)

        self.stage = QWidget()
        stage_col.addWidget(self.stage, 1)
        stage_layout = QVBoxLayout(self.stage)
        stage_layout.setContentsMargins(0, 0, 0, 0)
        self.remote_label = QLabel("Esperando video remoto…")
        self.remote_label.setObjectName("remote")
        self.remote_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.remote_label.setMinimumSize(640, 360)
        stage_layout.addWidget(self.remote_label)

        self.remote_tag = QLabel("Remoto · vía enlace RFSoC", self.stage)
        self.remote_tag.setObjectName("tag")

        # Widget de webcam original: su video_label pasa a ser el PiP y su selector va a la barra
        self.webcam_widget = WebcamWidget()
        self.webcam_widget.hide()
        self.pip_label = self.webcam_widget.video_label
        self.pip_label.setParent(self.stage)
        self.pip_label.setObjectName("pip")
        self.pip_label.setMinimumSize(160, 120)
        self.pip_label.show()
        self.pip_tag = QLabel(f"Tú{' · ' + self._name if self._name else ''}", self.stage)
        self.pip_tag.setObjectName("tag")

        bar = QWidget()
        bar.setObjectName("bottombar")
        bar_layout = QHBoxLayout(bar)
        bar_layout.setContentsMargins(4, 6, 4, 10)
        stage_col.addWidget(bar)

        info_col = QVBoxLayout()
        self.call_status = QLabel("Listo para llamar")
        self.call_status.setObjectName("bar")
        self.link_label = QLabel("")
        self.link_label.setObjectName("link")
        info_col.addWidget(self.call_status)
        info_col.addWidget(self.link_label)
        bar_layout.addLayout(info_col, 1)

        cam_sel = self.webcam_widget.camera_selector
        cam_sel.setParent(bar)
        cam_sel.setObjectName("cam")
        bar_layout.addWidget(cam_sel)

        self.call_button = QPushButton("Llamar")
        self.call_button.setObjectName("call")
        self.call_button.setProperty("active", False)
        self.call_button.clicked.connect(self._on_call_clicked)
        bar_layout.addWidget(self.call_button)

        self.settings_button = QPushButton("Ajustes")
        self.settings_button.setObjectName("round")
        self.settings_button.setCheckable(True)
        self.settings_button.toggled.connect(lambda on: self.side.setVisible(on))
        bar_layout.addWidget(self.settings_button)
        bar_layout.addStretch(0)

        # ---- panel lateral con los controles originales
        self.side = QWidget()
        self.side.setObjectName("side")
        self.side.setFixedWidth(400)
        self.side.hide()
        side_layout = QVBoxLayout(self.side)
        tabs = QTabWidget()
        side_layout.addWidget(tabs)
        root.addWidget(self.side, 0)

        # pestaña Llamada
        call_tab = QWidget()
        call_form = QFormLayout(call_tab)
        self.peer_host_input = QLineEdit(self._peer_host)
        self.peer_port_input = QSpinBox()
        self.peer_port_input.setRange(1, 65535)
        self.peer_port_input.setValue(self._peer_port)
        self.listen_port_input = QSpinBox()
        self.listen_port_input.setRange(1, 65535)
        self.listen_port_input.setValue(self._listen_port)
        self.board_input = QLineEdit(self._board_host or "")
        self.board_input.setPlaceholderText("IP de la placa (panel 9003), opcional")
        call_form.addRow("Enviar a (IP):", self.peer_host_input)
        call_form.addRow("Enviar a (puerto):", self.peer_port_input)
        call_form.addRow("Escuchar en puerto:", self.listen_port_input)
        call_form.addRow("Placa RFSoC:", self.board_input)
        hint = QLabel("Cada PC envía a su propia placa (puerto 9000) y recibe en 9001 "
                      "lo que la placa remota entrega por el enlace.")
        hint.setWordWrap(True)
        call_form.addRow(hint)
        tabs.addTab(call_tab, "Llamada")

        # pestaña Envío (widgets originales del emisor)
        tx_tab = QWidget()
        tx_layout = QVBoxLayout(tx_tab)
        self.stream_controls = StreamControlsWidget()
        tx_layout.addWidget(self.stream_controls)
        self.bitrate_widget = BitrateStatsWidget()
        tx_layout.addWidget(self.bitrate_widget)
        tx_layout.addStretch()
        tabs.addTab(tx_tab, "Envío")

        # pestaña Recepción (mismos campos que ReceiverWindow)
        rx_tab = QWidget()
        rx_layout = QVBoxLayout(rx_tab)
        rx_group = QGroupBox("Configuración de Recepción")
        rx_form = QFormLayout(rx_group)
        self.rx_host_input = QLineEdit("0.0.0.0")
        self.rx_transport_selector = QComboBox()
        self.rx_transport_selector.addItem("UDP/IP", "udp")
        self.rx_transport_selector.addItem("TCP/IP", "tcp")
        self.rx_codec_selector = QComboBox()
        self.rx_codec_selector.addItem("H.264", "h264")
        self.rx_codec_selector.addItem("HEVC/H.265", "hevc")
        self.rx_fps_input = QSpinBox()
        self.rx_fps_input.setRange(1, 120)
        self.rx_fps_input.setValue(30)
        rx_form.addRow("Host bind:", self.rx_host_input)
        rx_form.addRow("Transporte:", self.rx_transport_selector)
        rx_form.addRow("Codec:", self.rx_codec_selector)
        rx_form.addRow("FPS esperado:", self.rx_fps_input)
        rx_layout.addWidget(rx_group)
        self.rx_status_label = QLabel("Estado: Detenido")
        self.rx_conn_label = QLabel("Conexión: Sin cliente")
        self.rx_conn_label.setWordWrap(True)
        rx_layout.addWidget(self.rx_status_label)
        rx_layout.addWidget(self.rx_conn_label)
        self.rx_bitrate_widget = BitrateStatsWidget()
        rx_layout.addWidget(self.rx_bitrate_widget)
        rx_layout.addStretch()
        tabs.addTab(rx_tab, "Recepción")

        # los botones propios del emisor quedan ocultos: la llamada los maneja
        self.stream_controls.start_button.hide()
        self.stream_controls.stop_button.hide()

    def resizeEvent(self, event):
        super().resizeEvent(event)
        self._place_overlays()

    def showEvent(self, event):
        super().showEvent(event)
        QTimer.singleShot(0, self._place_overlays)

    def _place_overlays(self):
        if not hasattr(self, "stage"):
            return
        w, h = self.stage.width(), self.stage.height()
        pw = max(200, int(w * 0.24))
        ph = int(pw * 3 / 4)
        m = 16
        self.pip_label.setGeometry(w - pw - m, h - ph - m, pw, ph)
        self.pip_label.raise_()
        self.pip_tag.adjustSize()
        self.pip_tag.move(w - pw - m + 8, h - m - self.pip_tag.height() - 8)
        self.pip_tag.raise_()
        self.remote_tag.adjustSize()
        self.remote_tag.move(m, m)
        self.remote_tag.raise_()

    # ------------------------------------------------------------- llamada
    def _apply_call_settings(self):
        sc = self.stream_controls
        idx = sc.transport_selector.findData("udp")
        if idx >= 0:
            sc.transport_selector.setCurrentIndex(idx)
        sc._network_host = self.peer_host_input.text().strip()
        sc._network_port = int(self.peer_port_input.value())
        sc._update_transport_info_label()

    @Slot()
    def _on_call_clicked(self):
        if self._in_call:
            self._hang_up()
        else:
            self._start_call()

    def _set_call_button(self, active: bool):
        self.call_button.setText("Colgar" if active else "Llamar")
        self.call_button.setProperty("active", active)
        self.call_button.style().unpolish(self.call_button)
        self.call_button.style().polish(self.call_button)

    def _start_call(self):
        self._apply_call_settings()
        self._board_host = self.board_input.text().strip() or None
        if self._board_host and self._link_sock is None:
            self._link_sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
            self._link_sock.setblocking(False)
            self._link_timer.start(1000)
        self._start_receiver()
        # mismo camino que el botón "Iniciar Streaming" original
        self.stream_controls._on_start_clicked()
        self._in_call = self.stream_controls.is_streaming()
        if not self._in_call:
            self._stop_receiver()
            self.call_status.setText("No se pudo iniciar el envío (ver pestaña Envío)")
            return
        self._set_call_button(True)
        self.call_status.setText(
            f"En llamada · enviando a {self.stream_controls._network_host}:{self.stream_controls._network_port}"
            f" · recibiendo en :{self.listen_port_input.value()}")
        for w in (self.peer_host_input, self.peer_port_input, self.listen_port_input):
            w.setEnabled(False)

    def _hang_up(self):
        if self.stream_controls.is_streaming():
            self.stream_controls._on_stop_clicked()
        self._stop_receiver()
        self._in_call = False
        self._set_call_button(False)
        self.call_status.setText("Llamada terminada")
        self.remote_label.clear()
        self.remote_label.setText("Esperando video remoto…")
        for w in (self.peer_host_input, self.peer_port_input, self.listen_port_input):
            w.setEnabled(True)

    # ------------------------------------------------------------ receptor
    def _start_receiver(self):
        if self._rx_worker is not None:
            return
        transport = str(self.rx_transport_selector.currentData())
        self._rx_thread = QThread()
        self._rx_worker = NetworkReceiverWorker(
            bind_host=self.rx_host_input.text().strip() or "0.0.0.0",
            bind_port=int(self.listen_port_input.value()),
            transport=transport,
            codec=str(self.rx_codec_selector.currentData()),
        )
        self._rx_worker.moveToThread(self._rx_thread)
        self._rx_thread.started.connect(self._rx_worker.start)
        self._rx_worker.listening.connect(
            lambda h, p: self.rx_status_label.setText(f"Estado: Escuchando {transport.upper()} en {h}:{p}"))
        self._rx_worker.client_connected.connect(self._on_rx_connected)
        self._rx_worker.client_disconnected.connect(self._on_rx_disconnected)
        self._rx_worker.frame_decoded.connect(self._on_remote_frame)
        self._rx_worker.bits_received.connect(self.rx_bitrate_widget.process_encoded_bits)
        self._rx_worker.error.connect(lambda m: (self.rx_status_label.setText(f"Estado: Error - {m}"), print(m)))
        self._rx_worker.finished.connect(self._rx_thread.quit)
        self._rx_thread.finished.connect(self._clear_rx_refs)
        for w in (self.rx_host_input, self.rx_transport_selector, self.rx_codec_selector, self.rx_fps_input):
            w.setEnabled(False)
        self._rx_thread.start()

    def _stop_receiver(self):
        self.rx_bitrate_widget.stop()
        if self._rx_worker is not None:
            try:
                self._rx_worker.stop()
            except Exception:
                pass
        if self._rx_thread is not None:
            self._rx_thread.quit()
            self._rx_thread.wait(2000)
        self._clear_rx_refs()
        for w in (self.rx_host_input, self.rx_transport_selector, self.rx_codec_selector, self.rx_fps_input):
            w.setEnabled(True)
        self.rx_status_label.setText("Estado: Detenido")
        self.rx_conn_label.setText("Conexión: Sin cliente")

    def _clear_rx_refs(self):
        self._rx_worker = None
        self._rx_thread = None

    @Slot(str, int)
    def _on_rx_connected(self, host, port):
        self.rx_conn_label.setText(f"Conexión: Remoto activo desde {host}:{port}")
        self.rx_bitrate_widget.start(self.rx_fps_input.value())

    @Slot()
    def _on_rx_disconnected(self):
        self.rx_conn_label.setText("Conexión: Remoto desconectado")
        self.rx_bitrate_widget.stop()

    @Slot(object)
    def _on_remote_frame(self, frame):
        if frame is None:
            return
        rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
        h, w, ch = rgb.shape
        img = QImage(rgb.data, w, h, ch * w, QImage.Format.Format_RGB888)
        self.remote_label.setPixmap(QPixmap.fromImage(img).scaled(
            self.remote_label.size(), Qt.AspectRatioMode.KeepAspectRatio,
            Qt.TransformationMode.SmoothTransformation))

    # ----------------------------------------------------- panel de la placa
    def _poll_link(self):
        if not self._link_sock or not self._board_host:
            return
        try:
            while True:
                data, _ = self._link_sock.recvfrom(65536)
                d = json.loads(data.decode(errors="replace").strip())
                c = d.get("counters", {})
                self.link_label.setText(
                    f"Enlace RFSoC {self._board_host} · {d.get('bit_rate_kbps', 0) / 1000:.1f} Mbit/s"
                    f" · tramas enviadas {c.get('tx_frames', 0)} · recibidas {c.get('frames_out', 0)}"
                    f" · CRC err {c.get('crc_errors', 0)} · potencia rx {d.get('rx_power', 0)}")
        except (BlockingIOError, ValueError, OSError):
            pass
        try:
            self._link_sock.sendto(b"json", (self._board_host, 9003))
        except OSError:
            pass

    def closeEvent(self, event):
        if self._in_call:
            self._hang_up()
        self._link_timer.stop()
        super().closeEvent(event)
