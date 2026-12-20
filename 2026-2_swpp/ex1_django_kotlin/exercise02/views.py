import json

from django.http import HttpResponse, JsonResponse, HttpResponseNotAllowed
from django.views.decorators.csrf import csrf_exempt

from .models import Hero


def get_id(request, id):
    return HttpResponse(f"Your id is {id}!")


def get_name(request, name):
    return HttpResponse(f"Your name is {name}!")


@csrf_exempt
def hero_list(request):
    if request.method == 'GET':
        heroes = [
            {'id': hero.id, 'name': hero.name, 'age': hero.age}
            for hero in Hero.objects.all()
        ]
        return JsonResponse(heroes, safe=False)

    elif request.method == 'POST':
        try:
            data = json.loads(request.body.decode('utf-8'))
            hero_name = data['name']
            hero_age = int(data.get('age'))
        except (KeyError, TypeError, ValueError, json.JSONDecodeError):
            return JsonResponse({'error': 'Invalid request'}, status=400)

        hero = Hero(name=hero_name, age=hero_age)
        hero.save()
        return JsonResponse(
            {'id': hero.id, 'name': hero.name, 'age': hero.age}, status=201
        )

    return HttpResponseNotAllowed(['GET', 'POST'])


@csrf_exempt
def hero_info(request, id):
    try:
        hero = Hero.objects.get(id=id)
    except Hero.DoesNotExist:
        return JsonResponse({'error': 'Hero not found'}, status=404)

    if request.method == 'GET':
        return JsonResponse({'id': hero.id, 'name': hero.name, 'age': hero.age})

    elif request.method == 'PUT':
        try:
            data = json.loads(request.body.decode('utf-8'))
            hero.name = data['name']
            hero.age = int(data['age'])
        except (KeyError, TypeError, ValueError, json.JSONDecodeError):
            return JsonResponse({'error': 'Invalid request'}, status=400)

        hero.save()
        return JsonResponse({'id': hero.id, 'name': hero.name, 'age': hero.age})

    return HttpResponseNotAllowed(['GET', 'PUT'])