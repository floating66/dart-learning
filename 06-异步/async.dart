// 使用async和await处理异步逻辑
// task() async {
//   try{
//     String id = await login("alice","******");
//     String userInfo = await getUserInfo(id);
//     await saveUserInfo(userInfo);
//   } catch(e) {
//     // 错误处理
//     print(e);
//   }
// }

void main() {
  // 大量异步逻辑会出现回调套回调情况
  // login("alice","******").then((id){
  //   //登录成功后通过，id获取用户信息
  //   getUserInfo(id).then((userInfo){
  //     //获取用户信息后保存
  //     saveUserInfo(userInfo).then((){
  //       //保存用户信息，接下来执行其他操作
  //       ...
  //     });
  //   });
  // })

  // 使用Future消除回调套回调
  // login("alice","******").then((id){
  //   return getUserInfo(id);
  // }).then((userInfo){
  //   return saveUserInfo(userInfo);
  // }).then((e){
  //   // 保存用户信息，接下来执行其他操作
  // }).catchError((e){
  //   // 错误处理
  // });

 }