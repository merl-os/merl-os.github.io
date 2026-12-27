#!/usr/bin/env python3
"""Made-up applications next to the clock, for scripts/shots.sh: each one draws its icon in its own way.

    faketray.py <name> <drawing>      drawing: disc, cloud, bars or note
"""

import sys

from PyQt6.QtCore import QPointF, QRectF, Qt
from PyQt6.QtGui import QColor, QIcon, QPainter, QPen, QPixmap
from PyQt6.QtWidgets import QApplication, QSystemTrayIcon

name, drawing = sys.argv[1:]
app = QApplication([drawing])
app.setApplicationName(drawing)
pixmap = QPixmap(64, 64)
pixmap.fill(Qt.GlobalColor.transparent)
p = QPainter(pixmap)
p.setRenderHint(QPainter.RenderHint.Antialiasing)
white = QColor("white")
if drawing == "disc":  # a speech bubble that fills the canvas
    p.setBrush(QColor("#3a76f0"))
    p.setPen(Qt.PenStyle.NoPen)
    p.drawEllipse(0, 0, 64, 64)
    p.setBrush(white)
    p.drawRoundedRect(QRectF(16, 19, 32, 21), 7, 7)
    p.drawPolygon([QPointF(22, 38), QPointF(22, 48), QPointF(33, 38)])
elif drawing == "cloud":  # only an outline, in white
    p.setPen(QPen(white, 5, cap=Qt.PenCapStyle.RoundCap))
    p.drawRoundedRect(QRectF(4, 24, 56, 26), 13, 13)
    p.drawArc(QRectF(16, 9, 30, 30), 10 * 16, 160 * 16)
elif drawing == "bars":  # tiny in its canvas
    for i, height in enumerate((10, 18, 26)):
        p.fillRect(QRectF(20 + i * 9, 45 - height, 6, height), white)
elif drawing == "note":
    p.setBrush(QColor("#12a150"))
    p.setPen(Qt.PenStyle.NoPen)
    p.drawRoundedRect(QRectF(5, 5, 54, 54), 13, 13)
    p.setBrush(white)
    p.drawEllipse(QRectF(19, 36, 14, 11))
    p.fillRect(QRectF(29, 17, 4, 25), white)
    p.fillRect(QRectF(29, 17, 14, 7), white)
p.end()
icon = QSystemTrayIcon(QIcon(pixmap))
icon.setToolTip(name)
icon.show()
sys.exit(app.exec())
