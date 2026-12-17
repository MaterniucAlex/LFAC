record Student{
    string name;
    float grade;
    bool passed;
};
function float bonus(float g){
    var float res;
    res:=g+0.5;
    if(res>10.0)
    {
        res:=10.0;
    }
    return res;
}
run{
    var table<Student> grupa;
    var table<Student> promovati;
    var int count;
    count:=0;

    insert Student{name: "Maria", grade: 9.2, passed: true} into grupa;
    insert Student{name: "Andrei", grade: 4.5, passed: false} into grupa;
    update grupa set grade:=bonus(grade) where name== "Maria";
    promovati:=select name, grade from grupa where passed == true;

    foreach(s in promovati)
    {
        Print(s.name);
        count:=count+1;
    }
    Print(count);
    Show(promovati);
    delete from grupa where passed == false;
}