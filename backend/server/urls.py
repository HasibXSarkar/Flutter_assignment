from django.contrib import admin
from django.urls import path, include
from django.http import JsonResponse

def health(_): return JsonResponse({"status": "ok"})
urlpatterns = [
    path("admin/", admin.site.urls),
    path("api/auth/", include(("accounts.urls", "accounts"), namespace="accounts")),
    path("health/", health),
 ]
