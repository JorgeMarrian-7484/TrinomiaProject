from django.db import models
import uuid

class Producto(models.Model):
    id_unico = models.UUIDField(default=uuid.uuid4, editable=False, unique=True)

    TIPO_PRENDA = [
        ('Pantalones', 'Pantalones'),
        ('Poleras', 'Poleras'),
        ('Vestidos', 'Vestidos'),
        ('Camisas', 'Camisas'),
        ('Blusas', 'Blusas'),
        ('Polerones', 'Polerones'),
        ('Buzos', 'Buzos'),
        ('Zapatos', 'Zapatos'),
    ]
    tipo_prenda = models.CharField(max_length=50, choices=TIPO_PRENDA)

    qr_imagen = models.ImageField(upload_to="qr_codes", blank=True, null=True)
    qr_usado = models.BooleanField(default=False)  # Nuevo campo para marcar si el QR ya fue usado

    def __str__(self):
        return f"{self.tipo_prenda} ({self.id_unico})"
