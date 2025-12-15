from django.shortcuts import render, get_object_or_404, redirect
from django.http import JsonResponse
from .models import Producto
from django.http import JsonResponse

def index(request):
    # Calculamos el porcentaje de QR escaneados
    total_prendas = Producto.objects.count()
    escaneadas = Producto.objects.filter(qr_imagen='').count()  # QR eliminado indica usado
    porcentaje = 0
    if total_prendas > 0:
        porcentaje = int((escaneadas / total_prendas) * 100)
    
    return render(request, 'index.html', {'porcentaje': porcentaje})

def detalle_producto(request, id_unico):
    producto = get_object_or_404(Producto, id_unico=id_unico)
    
    # Si el QR existe, marcarlo como usado y eliminar la imagen
    if producto.qr_imagen:
        producto.qr_imagen.delete(save=True)
    
    # Redirigir al index
    return redirect('index')

def porcentaje_qr(request):
    # API que devuelve el porcentaje actual de QR escaneados
    total_prendas = Producto.objects.count()
    escaneadas = Producto.objects.filter(qr_imagen='').count()  # QR eliminado indica usado
    porcentaje = 0
    if total_prendas > 0:
        porcentaje = int((escaneadas / total_prendas) * 100)
    return JsonResponse({'porcentaje': porcentaje})
