void main(){

// name定义为String类型
var name = "Bob";

// 赋值后的name无法再被赋值,类型一旦确定后则不能再更改其类型
// name = 444;

// 设定为不受限的单一类型
Object name1 = "Bob";

//dynamic与Object声明的变量都可以赋值任意对象，且后期可以改变赋值的类型
dynamic a;
Object b;
a = 'zhangsan';
b = 'lisi';
print("$a,$b");
a = 123;
b = 123;
print([a,b]);

dynamic x;
Object y = "";
x = "";

printLength(){
  //正常
  print(x.length);
  //报错
  // print(y.length);
  print((y as String).length);   //此为正确方式
}

// Dart 编译器可以在空安全的基础上在编译期检测到这些潜在的错误
// int i;

// 让一个变量可以为空，你可以在类型声明的末尾添加 ?
int? lineCount;
assert(lineCount == null);

// 延迟初始化变量
late int Age;
Age = 22;
print(Age);
}

