# signals.py
import qrcode
from io import BytesIO
from django.core.files import File
from django.db.models.signals import post_save
from django.dispatch import receiver
from .models import Producto

NGROK_URL = "https://846ec0b9c643.ngrok-free.app"  # Cambia aquí tu URL de ngrok

@receiver(post_save, sender=Producto)
def generar_qr(sender, instance, created, **kwargs):
    if created and not instance.qr_imagen:
        # URL pública usando ngrok
        url = f"{NGROK_URL}/producto/{instance.id_unico}/"

        # Crear QR
        qr = qrcode.make(url)

        # Guardar QR en memoria
        buffer = BytesIO()
        qr.save(buffer, format="PNG")
        buffer.seek(0)

        # Guardar imagen en el campo qr_imagen
        filename = f"qr_{instance.id_unico}.png"
        instance.qr_imagen.save(filename, File(buffer), save=False)
        instance.save()
