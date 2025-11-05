void main() {
  final name = 'Bob';
  // name = 'Alice';    无法修改name的值

  //const关键字
  const bar = 1000;
  const double atm = 1.03 * bar;

  var bar1 = const [];
  final bar2 = const [];
  // 无法再次修改
  // bar2 = [1,2,3];
  // 相当于[]
  const baz = [];

  // 类型检查
  const i = 3;
  const map = {if(i is int) i: "int"};

  // 使用final和const时可以省略数据类型
  final name1 = 'Bob';  // final String name1 = 'Bob';
  const bar3 = 1000;   // const int bar3 = 1000;

}