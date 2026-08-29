import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: Text(
          'Habit Counter',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Column(
          children: [
            Center(
              child: Text(
                'Practice SetState',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),

            SizedBox(height: 10),

            Column(
              children: [
                Container(
                  height: 107,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Text(
                          'Total Today',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Obx(
                              () =>
                              Text(
                                homeController.totalCount.toString(),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                ),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 50),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Activities',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // 1st Card
            Column(
              children: [
                Container(
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              radius: 30,
                              child: Icon(
                                Icons.water_drop_outlined,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),

                            SizedBox(width: 5),

                            Text(
                              'Water',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (homeController.waterCount.value == 0) {
                                  return;
                                } else {
                                  homeController.waterCount.value--;
                                }
                              },
                              icon: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),

                            Obx(
                                  () =>
                                  Text(
                                    homeController.waterCount.toString(),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                            ),

                            IconButton(
                              onPressed: () {
                                homeController.waterCount.value++;
                              },
                              icon: Icon(
                                Icons.add_circle,
                                color: Colors.green,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Card 2
                SizedBox(height: 10),

                Container(
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              radius: 30,
                              child: Icon(
                                Icons.sports_gymnastics,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),

                            SizedBox(width: 5),

                            Text(
                              'Pushup Count',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (homeController.pushupCount.value == 0) {
                                  return;
                                } else {
                                  homeController.pushupCount.value--;
                                }
                              },
                              icon: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),

                            Obx(() =>
                              Text(
                                homeController.pushupCount.toString(),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                homeController.pushupCount.value++;
                              },
                              icon: Icon(
                                Icons.add_circle,
                                color: Colors.green,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Card 3
                SizedBox(height: 10),

                Container(
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              radius: 30,
                              child: Icon(
                                Icons.menu_book,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),

                            SizedBox(width: 5),

                            Text(
                              'Pages Read',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (homeController.pagesCount.value == 0) {
                                  return;
                                } else {
                                  homeController.pagesCount.value--;
                                }
                              },
                              icon: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),

                            Obx(
                                  () =>
                                  Text(
                                    homeController.pagesCount.toString(),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                            ),

                            IconButton(
                              onPressed: () {
                                homeController.pagesCount.value++;
                              },
                              icon: Icon(
                                Icons.add_circle,
                                color: Colors.green,
                                size: 25,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                //Button
                SizedBox(height: 10),

                OutlinedButton(
                  onPressed: () {
                    homeController.waterCount.value = 0;
                    homeController.pagesCount.value = 0;
                    homeController.pushupCount.value = 0;
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    side: BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.refresh, color: Colors.white, size: 25),

                      SizedBox(width: 5),
                      Text(
                        'Reset All',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
