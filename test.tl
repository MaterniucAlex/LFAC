record Student { int id; string name; float grade; };

run {
    var Student s;
    var int n;
    var float g;
    var string text;
    var bool ok;

    n := 5;
    g := 9.5;
    text := "Ana";
    ok := true;
    ok := n == 5;
    ok := g > 5.0;
    s.id := 1;
    s.name := "Ana";
    s.grade := g;
    n := s.id;
}