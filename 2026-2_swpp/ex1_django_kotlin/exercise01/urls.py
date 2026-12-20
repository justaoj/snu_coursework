from django.urls import path
from . import views

urlpatterns = [
    path('', views.index, name='index'),
    path('<int:id>/', views.get_id, name='get_id'),
    path('<str:name>/', views.get_name, name='get_name'),
]
