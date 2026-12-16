record Person {
    string name;
    int age;
    float score;
    bool active;
}

record Course {
    string title;
    int credits;
}

int counter;
table<Person> people;
table<Course> courses;

int add(int a, int b) {
    int s;
    s = a;
    return s;
}

void touch(table<Person> t, Person p) {
    Person copy;
    copy = p;
}

void empty() {
}

run {
    Person p;
    int x;
    float f;
    string s;
    bool b;
    p = new Person { name: "Ana", age: 20, score: 9.5, active: true };
    x = p.age;
    s = p.name;
    b = false;
}
