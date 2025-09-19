import 'package:ecommerce_seller/model/product_model.dart';
import 'package:ecommerce_seller/presentation/main_section/home_screen/top_products/filter_by_clicking_top_product/filter_screen.dart';
import 'package:ecommerce_seller/presentation/main_section/home_screen/top_products/product_screen/product_details_screen.dart';
import 'package:ecommerce_seller/presentation/main_section/notification/notification_screen.dart';
import 'package:ecommerce_seller/utilz/colors.dart';
import 'package:ecommerce_seller/utilz/sized_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../../constant/global_constant.dart';
import '../../../../service/api-service.dart';
import '../cart/cart_screen.dart';

class TopProductScreen extends StatefulWidget {
  const TopProductScreen({super.key});

  @override
  State<TopProductScreen> createState() => _TopProductScreenState();
}

class _TopProductScreenState extends State<TopProductScreen> {

  final ApiService _apiService = ApiService();
  getProducts(BuildContext context) async {

    productList=await _apiService.getProductList( context);
    wishList=await _apiService.getWishlist(context);
    setState(() {

    });
  }
  getWishlist() async {
    wishList=await _apiService.getWishlist(context);
    setState(() {

    });
  }
  addWishList(String productId){
    _apiService.addProductToWishlist(productId, context);
  }
  removeWishList(String productId){
    _apiService.removeProductToWishlist(productId, context);
  }
@override
  void initState() {
   getProducts(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: buttonColor,
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon:  Icon(Icons.arrow_back_ios,size: 16.px,)),
        title: Text(
          'Top Products',
          style:
              GoogleFonts.poppins(fontSize: 18.px, fontWeight: FontWeight.w500),
        ),
        actions: [
          GestureDetector(
              onTap: () {
                Get.to(() => NotificationScreen());
              },
              child: Image.asset('assets/images/appbar1.png')),
          sizedBoxWidth20,
          Image.asset('assets/images/appbar2.png'),
          sizedBoxWidth20,
          GestureDetector(onTap: () => Get.to(()=>const CartScreen()),
               child: Image.asset('assets/images/appbar3.png')),
          sizedBoxWidth20,
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(()=>const FilterScreen());
                    },
                    child: Image.asset('assets/images/topproduct.png')),
                  sizedBoxWidth10,
                  Text(
                    'Filters',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500, fontSize: 15.px),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.sp),
                        color: Color(0xffE2E5D7)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Sort By',
                          style: GoogleFonts.poppins(
                              fontSize: 13.px, fontWeight: FontWeight.w500),
                        ),
                        const Icon(Icons.arrow_drop_down_sharp)
                      ],
                    ),
                  )
                ],
              ),
              sizedBoxHeight10,
              Container(
                  // height: 50.h,
                  width: 100.w,
                  // height: 50.h,
                  //   color: green,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // Number of columns
                        crossAxisSpacing: 5, // Spacing between columns
                        mainAxisSpacing: 9.0, // Spacing between rows
                        childAspectRatio: 0.75),
                    itemCount: productList.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                         Get.to(()=>ProductDetailsScreen(productModel: productList[index], wishList: wishList,));
                          // Navigator.push(context, MaterialPageRoute(builder: (context) => AnimalDetails(),));
                        },
                        child: Container(
                          margin: const EdgeInsets.only(left: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color.fromARGB(255, 230, 227, 227),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(0),
                            child: Stack(
                              children: [

                                Positioned(
                                  right: 1.w,
                                    top:1.w,
                                    child: GestureDetector(
                                      onTap: () async {
                                        if(wishList.map((e) => e.id).toList().contains(productList[index].id)){
                                          removeWishList(productList[index].id);
                                        }
                                        else{
                                          addWishList(productList[index].id);
                                        }
                                        getWishlist();
                                        setState(() {

                                        });
                                      },
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white,
                                            child: wishList.map((e) => e.id).toList().contains(productList[index].id)?Icon(CupertinoIcons.heart_fill,color: Colors.red,):Icon(CupertinoIcons.heart,color: Colors.black,)))),
                                Column(
                                  children: [
                                    SizedBox(
                                      // height: 11.h,
                                      width: 100.w,
                                      // color: green,
                                      child:  productList[index].sampleImage==""?Icon(Icons.image,size: 20.w,):Image.network(
                                        productList[index].sampleImage,
                                        fit: BoxFit.cover,
                                        width: 100.w,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 5,
                                        right: 5,
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            productList[index].name,
                                            style: TextStyle(
                                                color: black,
                                                fontSize: 13.px,
                                                fontWeight: FontWeight.w600),
                                          )

                                          // Icon(Icons.share,size: 12.sp,color: green,)
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "${productList[index].category }\n${productList[index].subcategory }",
                                            maxLines: 2,
                                            style: TextStyle(
                                                color: Colors.black38,
                                                fontSize: 10.px,
                                                fontWeight: FontWeight.bold),
                                          )),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${productList[index].minPrice}',
                                            style: TextStyle(
                                                color: black,
                                                fontSize: 13.px,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Spacer(),
                                          Text(
                                            'MOQ: ${productList[index].noOfPairs}',
                                            style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13.px),
                                          )
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${productList[index].maxPrice}',
                                            style: TextStyle(
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                color: Colors.black26,
                                                fontSize: 13.px,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          sizedBoxWidth10,
                                          Text(
                                            '${(((productList[index].maxPrice-productList[index].minPrice)/productList[index].maxPrice)*100).toStringAsFixed(0)}%Off',
                                            style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13.px,
                                                color: Colors.green),
                                          )
                                        ],
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        VxRating(
                                          count: 5,
                                          selectionColor: buttonColor,
                                          onRatingUpdate: (value) {},
                                        ),
                                        Text(
                                          productList[index].reviews.length.toString(),
                                          style: TextStyle(
                                              color: grey, fontSize: 12.px),
                                        )
                                      ],
                                    ),
                                    // sizedBoxHeight20,
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
