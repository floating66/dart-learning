class Person{
  String? name;
  int? age;
}

void main(){
  // var a = 1;
  // const b = 2;
  // print(a++);
  // print(a+b);
  // 断言成功没有输出
  // assert(5 / 2 == 2);
  // int a;
  // int b;
  // a = 0;
  // b = a++;
  // assert(a == b);

  // int value = 10;
  // Assign value to a
  //  a = value;
  //  如果b为null，则赋值给b；否则，b保持不变
  //  b ??= value;

   // 空安全运算符与三元运算符
  //表示name不为null时返回name，否则返回Guest；相当于name != null ? name : 'Guest';
   String prt(String? name) => name != null ? name : 'Guest';
   String pr(String? name) => name ?? 'Guest';

   // 级联运算符
  var person = Person()
      ..name = 'Bob'
      ..age = 22;
      // 相当于以下句子
      person.name = 'Bob';
      person.age = 22;
      print(person.name);
      print(person.age);

    // 空感知级联操作符
   // document.querySelector('#confirm') // Get an object.
   //   ?..textContent =
   //       'Confirm' // Use its members.
   //   ..classList.add('important')
   //   ..onClick.listen((e) => window.alert('Confirmed!'))
   //   ..scrollIntoView();

    // 务必确保级联操作基于返回实际对象的函数
  // var person1 = Person();
  //     person1.name = 'Bob'  //此处返回值是字符串，而不是Person对象
  //     ..name = 'Alice';   // 此处返回值是Person对象，无法赋给字符串


}