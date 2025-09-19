import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ecommerce_seller/model/product_model.dart';
import 'package:ecommerce_seller/model/wishlist_model.dart';
import 'package:ecommerce_seller/utilz/snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/account_model.dart';
import '../model/cart_model.dart';
import '../presentation/main_section/bottom_navigation/bottom_navigation_screen.dart';
import '../presentation/main_section/home_screen/cart/cart_screen.dart';
import '../presentation/on_boarding_section/create_account/create_account_screen2.dart';
import '../presentation/on_boarding_section/otp/otp_screen.dart';
import '../presentation/on_boarding_section/otp/otp_screen2.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://sanjay-tiwari-backend.vercel.app/'));

  Future<void> createAccount(Account account,BuildContext context) async {
    try {
      final response = await _dio.post(
        '/api/signup',
        data: account.toMap(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        Get.to(()=>OtpScreen2(mobileNumber: account.mobile,id: response.data["data"]["_id"], otp: response.data["data"]["otp"],));
        print('Registration successful');
      } else {
        showSnackBar(context, 'Registration failed with status: ${response.statusCode}');
        print('Registration failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<void> verifyOtp(String mobile,String otp ,BuildContext context,bool login,String id) async {
    try {
      final response = await _dio.post(
        '/api/verify',
        data:{"mobile":mobile,
          "otp":otp} ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        final SharedPreferences local=await SharedPreferences.getInstance();
        local.setString("id", id);
        local.setString("mobile", mobile);

        if(login){
          Get.to(()=>BottomNavigation());
        }
        else{
          Get.to(()=>CreateAccountScreen2());
        }




        print('otp Verification successful');
      } else {
        showSnackBar(context, 'Otp Verification failed with status: ${response.statusCode}');
        print('Otp Verification failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }

  Future<void> loginAccount(String mobile ,BuildContext context) async {
    try {
      final response = await _dio.post(
        '/api/login',
        data:{"mobile":mobile} ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        // sendOtp(mobile, response.data["data"]["otp"]);
        Get.to(()=> OtpScreen(mobileNumber: mobile,id: response.data["data"]["_id"], otp: response.data["data"]["otp"],));

        print('Login successful');
      } else {
        showSnackBar(context, 'Login failed with status: ${response.statusCode}');
        print('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<List<ProductModel>> getProductList(BuildContext context) async {
    List<ProductModel> productList=[];
    try {

      final response = await _dio.get(
        '/api/productList/get',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        for(var i in response.data["data"]["docs"]){
          productList.add(ProductModel.fromMap(i));
        }
         print(response.data["data"]["docs"]);

        print('Login successful');
      } else {
        showSnackBar(context, 'Login failed with status: ${response.statusCode}');
        print('Login failed with status: ${response.statusCode}');
      }

    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
    return productList;
  }
  Future<void> addProductToWishlist(String productId ,BuildContext context) async {
    try {
      final SharedPreferences local =await SharedPreferences.getInstance();
      String buyerId=local.getString("id")!;
      final response = await _dio.post(
        'api/wishlist/add',
        data:{"buyerId":buyerId,
          "productId":productId} ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        showSnackBar(context, 'Product Added to Wishlist');
      } else {
        showSnackBar(context, 'Wishlist Adding  failed with status: ${response.statusCode}');
        print(' Wishlist Adding failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<void> removeProductToWishlist(String productId ,BuildContext context) async {
    try {
      final SharedPreferences local =await SharedPreferences.getInstance();
      String buyerId=local.getString("id")!;
      final response = await _dio.post(
        'api/wishlist/remove',
        data:{"buyerId":buyerId,
          "productId":productId} ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        showSnackBar(context, 'Product Removed from Wishlist');
      } else {
        showSnackBar(context, 'Wishlist Removing  failed with status: ${response.statusCode}');
        print(' Wishlist Adding failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<List<ProductModel>> getWishlist(BuildContext context) async {
    final SharedPreferences local =await SharedPreferences.getInstance();
    String buyerId=local.getString("id")!;
    List<ProductModel> wishList=[];
    try {

      final response = await _dio.get(
        '/api/wishlist/$buyerId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        for(var i in response.data["wishlist"]["products"]){
          wishList.add(ProductModel.fromMap(i));
        }



      } else {
        showSnackBar(context, 'Fetch WishList failed with status: ${response.statusCode}');
        print('Fetch WishList failed with status: ${response.statusCode}');
      }

    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
    return wishList;
  }
  // Future<void> sendOtp(String mobile, String otp) async {
  //   String newMobile="";
  //   if(mobile.contains("+91")){
  //     newMobile=mobile.substring(3,mobile.length);
  //   }
  //   else{
  //     newMobile=mobile;
  //   }
  //   String message='Your OTP code is $otp';
  //   final String url = ' https://www.fast2sms.com/dev/bulkV2?authorization=NuO84LlGnVZ0ozWtKPf1vQsbF7MUaYI6qkErh9cxTBCe2mAj35nNJ5P2U9la4po0ztWrQBsTgyeMubvA&route=q&message=$message&flash=0&numbers=$newMobile';
  //
  //
  //   try {
  //     final response = await _dio.post(
  //       url,
  //
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //         },
  //       ),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       print('OTP sent successfully');
  //     } else {
  //       throw Exception('Failed to send OTP');
  //     }
  //   } on DioException catch (e) {
  //     if (e.response != null) {
  //       throw Exception('Error: ${e.response?.data}');
  //     } else {
  //       throw Exception('Error sending OTP!');
  //     }
  //   } catch (e) {
  //     throw Exception('Unexpected error: $e');
  //   }
  // }
  Future<void> addProductToCart(ProductModel product ,BuildContext context) async {
    try {
      final SharedPreferences local =await SharedPreferences.getInstance();
      String buyerId=local.getString("id")!;
      final response = await _dio.post(
        'api/addToTruck',
        data: {
          "BuyerId": buyerId,
          "productId": product.id,
          "noOfPairs": 1,
          "size": product.setSize,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        showSnackBar(context, 'Product Added to Cart');
        Get.to(()=>const CartScreen());
      } else {
        showSnackBar(context, 'Cart Adding  failed with status: ${response.statusCode}');
        print(' Cart Adding failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<void> editProductToCart(String productId ,int noOfPairs ,String size,BuildContext context) async {
    try {
      final SharedPreferences local =await SharedPreferences.getInstance();
      String buyerId=local.getString("id")!;
      final response = await _dio.post(
        'api/editCart',
        data: {
          "BuyerId": buyerId,
          "productId": productId,
          "noOfPairs": noOfPairs,
          "size":size,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        showSnackBar(context, ' Cart Edited');
        Get.to(()=>const CartScreen());
      } else {
        showSnackBar(context, 'Cart Editing  failed with status: ${response.statusCode}');
        print(' Cart Adding failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<void> removeProductToCart(String productId ,BuildContext context) async {
    try {
      final SharedPreferences local =await SharedPreferences.getInstance();
      String buyerId=local.getString("id")!;
      final response = await _dio.post(
        'api/remove',
        data: {
          "BuyerId": buyerId,
          "productId": productId,

        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        showSnackBar(context, ' Cart Removed');
        Get.to(()=>const CartScreen());
      } else {
        showSnackBar(context, 'Cart Removed  failed with status: ${response.statusCode}');
        print(' Cart Removed failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
  }
  Future<List> getCartList(BuildContext context) async {
    final SharedPreferences local =await SharedPreferences.getInstance();
    String buyerId=local.getString("id")!;
    List cart=[];
    try {

      final response = await _dio.get(
        '/api/viewCart/$buyerId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {
        for(var i in response.data["cart"]["items"]){
          cart.add(i);
        }



      } else {
        showSnackBar(context, 'Fetch Cart failed with status: ${response.statusCode}');
        print('Fetch  Cart failed with status: ${response.statusCode}');
      }

    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
    return cart;
  }
  Future<ProductModel?> getProductDetail(String productId,BuildContext context) async {
    final SharedPreferences local =await SharedPreferences.getInstance();
    String buyerId=local.getString("id")!;
    ProductModel? productModel;
    try {

      final response = await _dio.get(
        '/api/product/getbyId/$productId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response: ${response.data}');
      if (response.statusCode == 200) {

      productModel=ProductModel.fromMap(response.data["data"]);




      } else {
        showSnackBar(context, 'Fetch Cart failed with status: ${response.statusCode}');
        print('Fetch  Cart failed with status: ${response.statusCode}');
      }

    } on DioException catch (e) {
      if (e.response != null) {
        showSnackBar(context, 'Error: ${e.response?.data}');
        print('Error: ${e.response?.data}');
      } else {
        showSnackBar(context,'Error sending request!' );
        print('Error sending request!');
      }
    } catch (e) {
      showSnackBar(context,'Unexpected error: $e');
      print('Unexpected error: $e');
    }
    return productModel;
  }
}