from django.http import HttpResponse


def index(request):
    return HttpResponse("Hello, world!")


def get_id(request, id):
    return HttpResponse(f"Your id is {id}!")


def get_name(request, name):
    return HttpResponse(f"Your name is {name}!")
