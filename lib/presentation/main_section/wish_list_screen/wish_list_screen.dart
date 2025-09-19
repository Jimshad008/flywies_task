

import 'package:ecommerce_seller/constant/global_constant.dart';
import 'package:ecommerce_seller/presentation/main_section/notification/notification_screen.dart';
import 'package:ecommerce_seller/utilz/colors.dart';
import 'package:ecommerce_seller/utilz/sized_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../service/api-service.dart';
import '../home_screen/cart/cart_screen.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  final ApiService _apiService = ApiService();
  removeWishList(String productId){
    _apiService.removeProductToWishlist(productId, context);
  }
  getWishlist() async {
    wishList=await _apiService.getWishlist(context);
    setState(() {

    });
  }
  @override
  void initState() {
getWishlist();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    List<String> name=['Women Printed Kurta','Nike'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: buttonColor,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios)),
        title:             Text('My Favorites',style: GoogleFonts.poppins(fontSize:18.px ,fontWeight: FontWeight.w500),),
        actions: [
          GestureDetector(
            onTap: () {
              Get.to(()=>NotificationScreen());
            },
            child: Image.asset('assets/images/appbar1.png')),
          sizedBoxWidth20,
                    Image.asset('assets/images/appbar2.png'),
                              sizedBoxWidth20,

          GestureDetector(
            onTap: () {
              Get.to(()=>const CartScreen());
            },
              child: Image.asset('assets/images/appbar3.png')),
          sizedBoxWidth20,


        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal:8.0),
        child: Column(
          children: [
            SizedBox(
              height: Adaptive.h(8),
              child: ListTile(
                title: Text('Collections',style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 15.px),),
                subtitle: Text('You can now create collection of your favourite products.',style:
                GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 10.px),),
              )),

            Container(
                 // height: 50.h,
                   width: 100.w,
               // height: 50.h,
               //   color: green,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics:const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Number of columns
                  crossAxisSpacing: 5, // Spacing between columns
                  mainAxisSpacing: 9.0, // Spacing between rows
                childAspectRatio:0.8
                ) ,
                 itemCount: wishList.length,
                 itemBuilder: (context, index) {
                  return  InkWell(
                    onTap: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => AnimalDetails(),));
                    },
                    child: Container(

                                            margin: const EdgeInsets.only(left: 0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(
                                                color: const Color.fromARGB(
                                                    255, 230, 227, 227),
                                              ),
                                            ),
                                            child:  Padding(
                                              padding: EdgeInsets.all(
                                                  0),
                                              child: Stack(
                                                children: [
                                                  Column(
                                                    children: [
                                                      SizedBox(
                                                        // height: 11.h,
                                                        width: 100.w,
                                                       // color: green,
                                                        child:  wishList[index].sampleImage==""?Icon(Icons.image,size: 20.w,):Image.network(
                                                          wishList[index].sampleImage,
                                                          fit: BoxFit.cover,
                                                          width: 100.w,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.only(left: 5,right: 5,),
                                                        child: Row(
                                                          children: [
                                                            Text('${wishList[index].name}',style: TextStyle(color: black,fontSize: 13.px,fontWeight: FontWeight.w600),)

                                                            // Icon(Icons.share,size: 12.sp,color: green,)
                                                           ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Align(
                                                          alignment: Alignment.centerLeft,
                                                          child: Text('${wishList[index].productBrand}\n${wishList[index].category} ${wishList[index].subcategory}',maxLines: 2, style:
                                                          TextStyle(color: black,fontSize: 10.px,fontWeight: FontWeight.bold),)),
                                                      ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                                      child: Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text('₹${wishList[index].minPrice}',
                                                          style: TextStyle(color: black,fontSize: 13.px,fontWeight: FontWeight.w500),)
                                                          ,
                                                          Spacer(),
                                                         Text('MOQ: ${wishList[index].noOfPairs} Pcs',style: GoogleFonts.poppins(fontWeight: FontWeight.w400,fontSize: 13.px),)

                                                        ],
                                                      ),
                                                    ),
                                                      Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                                      child: Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text('${wishList[index].maxPrice}',
                                                          style: TextStyle(
                                                            decoration: TextDecoration.lineThrough,
                                                            color: Colors.black26,fontSize: 13.px,fontWeight: FontWeight.w500),)
                                                          ,
                                                          Spacer(),
                                                         Text('MOQ: ${wishList[index].noOfPairs} Pcs',style: GoogleFonts.poppins(fontWeight: FontWeight.w400,fontSize: 13.px),)

                                                        ],
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        VxRating(
                                                          count: 5,
                                                          selectionColor: buttonColor,
                                                          onRatingUpdate: (value) {

                                                        },),
                                                        Text('${wishList[index].reviews.length}',style: TextStyle(color: grey,fontSize: 12.px
                                                        ),)
                                                      ],
                                                    )


                                                    ],
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                      Spacer(),
                                                        // (),
                                                        GestureDetector(
                                                          onTap: () {
                                                            removeWishList(wishList[index].id);
                                                          },
                                                            child: Icon(Icons.favorite,color: red,))
                                                      ],
                                                    ),
                                                  ),

                                                ],
                                              ),
                                            ),
                                          ),
                  );
                },)
                )
          ],
        ),
      ),
    );
  }
}