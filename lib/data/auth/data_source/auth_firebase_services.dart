import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/user_creation_req.dart';
import '../model/user_login_req.dart';

abstract class AuthFirebaseServices {
  Future<Either<String,void>>signUp(UserCreation userCreation);
  Future<Either<String, dynamic>> logIn(UserLogInReq user);
}

class AuthFirebaseServicesImpl extends AuthFirebaseServices{
  @override
  Future<Either<String, void>> signUp(UserCreation userCreation) async{
try{
  String formatedEmail="${userCreation.pakNo!.trim()}@mess.com";
  var returnData=await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: formatedEmail, password: userCreation.password!);

  await FirebaseFirestore.instance.collection("Users").doc(returnData.user!.uid).set(
      {
       "rank":userCreation.rank,
        "name":userCreation.name,
        "pakNo":userCreation.pakNo,
       "createDate":Timestamp.now(),
        "role":userCreation.role

      });
  return const Right(null);

}on FirebaseAuthException catch (e) {
return Left(e.message ?? "Authentication failed");
} catch (e) {
return Left(e.toString());
}
}

  @override
  Future<Either<String, void>> logIn(UserLogInReq user)async {
    try{
      String formatedEmail="${user.pakNo.trim()}@mess.com";
    UserCredential userCredential=await FirebaseAuth.instance.signInWithEmailAndPassword(
    email:formatedEmail, password: user.password);

    DocumentSnapshot userDoc=
    await FirebaseFirestore.instance.collection("Users")
        .doc(userCredential.user!.uid).get();
    if(userDoc.exists && userDoc.data()!=null){
      String role=(userDoc.data() as Map<String,dynamic>)["role"]??"user";
      return Right(role);

    }

return Right("successfull");


    }
  on FirebaseAuthException   catch(e){
    String message=e.message??"login Failed, try again";
    if(e.code=="invalid emails"){
      message="User with this email does not exist";
    }else if(e.code=="invalid Credentials"){
      message="password incorrect";
    }
return Left(message);
  }


  }}