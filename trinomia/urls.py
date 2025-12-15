from django.contrib import admin
from django.urls import path
from django.conf import settings
from django.conf.urls.static import static
from AppTrinomia.views import index, detalle_producto, porcentaje_qr  # agregamos porcentaje_qr

urlpatterns = [
    path('', index, name='index'),
    path('admin/', admin.site.urls),
    path('producto/<uuid:id_unico>/', detalle_producto, name='detalle_producto'),
    path('api/porcentaje/', porcentaje_qr, name='porcentaje_qr'),  # ruta para actualizar barra en tiempo real
] + static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
