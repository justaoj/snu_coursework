#include <stdio.h>
#include <string.h>

typedef struct Person {
    char name[50];
    struct Person* parent;
} Person;

int is_ancestor(Person* ancestor, Person* descendant);
Person* find(Person people[], int count, const char* name);

int main() {
    Person people[] = {{"Alice", NULL}, {"Bob", &people[0]}, {"Charlie", &people[1]}, {"Daisy", &people[2]}};
    int people_count = sizeof(people) / sizeof(people[0]);

    char name1[50] = "", name2[50] = "";
    scanf("%49s %49s", name1, name2);

    Person* person1 = find(people, people_count, name1);
    Person* person2 = find(people, people_count, name2);

    if (person1 && person2) {
        printf("%s is %san ancestor of %s\n", name1, person1 != person2 && is_ancestor(person1, person2) ? "" : "not ", name2);
    } else {
        printf("Invalid input.\n");
    }

    return 0;
}

int is_ancestor(Person* ancestor, Person* descendant) {
    if (!descendant) return 0;
    if (descendant == ancestor) return 1;
    return is_ancestor(ancestor, descendant->parent);
}

Person* find(Person people[], int count, const char* name) {
    for (int i = 0; i < count; i++) {
        if (strcmp(people[i].name, name) == 0) return &people[i];
    }
    return NULL;
}
