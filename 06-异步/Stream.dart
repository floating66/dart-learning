// Stream可以接收多个异步操作的结果,Stream 常用于会多次读取数据的异步任务场景，如网络内容下载、文件读写等
void main() {
  Stream.fromFutures([
    Future.delayed(Duration(seconds: 1),(){
      return "1";
    }),
    Future.delayed(Duration(seconds: 2),(){
      throw AssertionError("error");
    }),
    Future.delayed(Duration(seconds: 3),(){
      return "3";
    })
  ]).listen((data){
    print(data);
  },onError: (e){
    print(e);
  },onDone: (){
    print("done");
  });
}