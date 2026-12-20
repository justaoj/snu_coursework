import json

from django.http import HttpResponse, JsonResponse, HttpResponseNotAllowed
from django.views.decorators.csrf import csrf_exempt

from rest_framework.decorators import api_view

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
            hero_age = data.get('age')
            if hero_age is not None:
                hero_age = int(hero_age)
        except (KeyError, TypeError, ValueError):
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
        except (KeyError, TypeError, ValueError):
            return JsonResponse({'error': 'Invalid request'}, status=400)

        hero.save()
        return JsonResponse({'id': hero.id, 'name': hero.name, 'age': hero.age})

    return HttpResponseNotAllowed(['GET', 'PUT'])


# ---- Exercise 4: endpoints the Android app calls ----

@api_view(['POST'])
@csrf_exempt
def create_hero(request):
    """Feature 1 -- POST /hero/create/  {name, age, score} -> {"ok": true}"""
    try:
        data = request.data
        hero_name = str(data['name']).strip()
        hero_age = int(data['age'])
        hero_score = int(data['score'])
    except (KeyError, TypeError, ValueError):
        return JsonResponse({'ok': False}, status=400)

    if not hero_name:
        return JsonResponse({'ok': False}, status=400)

    Hero.objects.create(name=hero_name, age=hero_age, score=hero_score)
    return JsonResponse({'ok': True}, status=201)


@api_view(['GET'])
@csrf_exempt
def hero_count(request):
    """Feature 2 -- GET /hero/count/ -> {"count": N}"""
    return JsonResponse({'count': Hero.objects.count()})