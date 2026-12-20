from django.urls import path
from . import views

urlpatterns = [
    path('', views.hero_list, name='hero_list'),
    path('info/<int:id>/', views.hero_info, name='hero_info'),
    path('<int:id>/', views.get_id, name='get_id'),
    path('<str:name>/', views.get_name, name='get_name'),
]