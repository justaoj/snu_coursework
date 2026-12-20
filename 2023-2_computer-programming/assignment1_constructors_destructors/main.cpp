#include <iostream>
#include <memory>
#include <string>
#include <vector>

using namespace std;

class Entity {
public:
    Entity(const string &name) : name(name) {
        cout << "This is constructor: " << name << endl;
    }

    ~Entity() {
        destruct_cnt++;
        cout << "This is destructor: " << name << " | " << destruct_cnt << endl;
    }

    string printName() {
        return name;
    }

private:
    string name;
    static int destruct_cnt;
};

int Entity::destruct_cnt = 0;

void Function() {
    Entity entity1("dummy_name_3"); // constructor for entity1
}

int main() {
    vector<unique_ptr<Entity>> entity_;
    // constructor for dummy_name
    entity_.push_back(make_unique<Entity>("dummy_name"));

    {
        Entity entity2("dummy_name_2"); //constructor for dummy_name_2
        Function(); // destructor for dummy_name_3
        entity_.pop_back(); // trigger the destructor for dummy_name
        
        for (int i = 0; i < 1; i++) {
            Entity entity("dummy_name_4"); // constructor for dummy_name_4
        } // destructor for dummy_name_4 when loop ends
    }

    // destructor for dummy_name_2 when main exits

    return 0;
}
