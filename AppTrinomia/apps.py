from django.apps import AppConfig

class AppTrinomiaConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'AppTrinomia'

    def ready(self):
        import AppTrinomia.signals
