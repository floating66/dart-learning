// bool isNoble(int atomicNumber){
//   var _nobleGases;
//   return _nobleGases[atomicNumber] != null;
// }

// 定义了函数的返回值类型
typedef bool CallBack();
// 若没有定义函数的返回值类型，则返回值类型为dynamic,此时不是bool类型
isNoble(int atomicNumber){
  var _nobleGases;
  return _nobleGases[atomicNumber] != null;
}
void test(CallBack callback){
  print(callback());
}

// 可选位置参数
String s(String from,String msg,[String? device]){
  var result = '$from says $msg';
  print(result);
  if(device != null){
    result = '$result with a $device';
    print(result);
  }
  return result;
}

// 可选命名参数
String? s2({bool? bold, bool? hidden}){
  return null;
}

void main() {
  //test(isNoble);    此时会报错，因为isNoble返回值类型为dynamic，而不是bool

  // 函数赋值给变量
  int add(int a, int b){
    return a + b;
  }
  var sum = add;
  print(sum(1, 2));

  //函数作为变量
  var say = (str) {
    print(str);
  };
  say('hello world');

  // 函数作为参数
  void test(int a, int b, CallBack callback){
    print(callback());
  }
  test(1, 2, () => true); // 将true作为参数传递给test


  //不能同时使用可选的位置参数和可选的命名参数
  s('Bob', 'Howdy'); //结果是： Bob says Howdy
  s('zhangsan', 'nihao', 'phone');

  s2(bold: true, hidden: false);
  s2(hidden: true, bold: false);  // 可以改变参数顺序
  s2(bold: true);  // 可以选定一个参数
}