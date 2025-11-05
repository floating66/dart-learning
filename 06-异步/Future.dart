
import 'dart:math';

void main() {
  //创建一个延时2秒的Future对象,然后在then中接收异步返回的数据
  // Future.delayed(Duration(seconds: 2), () {
  //   print("Hello World");
  // }).then((data){
  //   print(data);
  // });

  // 异步任务发生错误，可以在catchError中捕获错误
  Future.delayed(Duration(seconds: 2),(){
    throw AssertionError("错误");
  }).then((data){
    // 执行成功走此处
    print("success");
  }).catchError((e){
    // 执行错误走此处
    print(e);
  });

  // Future中的whenComplete
  Future.delayed(Duration(seconds: 2),(){
    throw AssertionError("错误");
  }).then((data){
    print("success");
  }).catchError((e){
    print(e);
  }).whenComplete((){
    // 无论任务成功或者失败，都会执行此处
    print("任务完成");
  });


  Future.wait([
    Future.delayed(Duration(seconds: 2),(){
      return "hello";
    }),
    Future.delayed(Duration(seconds: 3),(){
      return "world";
    }).then((res){
      print(res[0]+res[1]);
    }).catchError((e){
      print(e);
    })
  ]);
}