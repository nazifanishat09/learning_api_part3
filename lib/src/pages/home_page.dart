import 'package:api_part3/src/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  UserController userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: Obx(() {
        if (userController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (userController.errorMassenge.isNotEmpty) {
          return TextButton(
            onPressed: userController.fatchUser,
            child: Text("Retry"),
          );
        }

        return ListView.builder(
          itemCount: userController.userList.length,
          shrinkWrap: true,

          itemBuilder: (c, i) {
            final post = userController.userList[i];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Card(
                color: Colors.green[50],
                child: ListTile(
                  isThreeLine: true,
                  leading: CircleAvatar(
                    backgroundColor: Color(0xff063B06),
                    child: Text(
                      '${post.id}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(
                    '${post.firstName ?? ''} ${post.lastName ?? ''}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text('Address: ${post.address?.address ?? 'N/A'}'),
                      Text('Company: ${post.company?.name ?? 'N/A'}'),
                      Text('Department: ${post.company?.department ?? 'N/A'}'),
                      Text('Bank: ${post.bank?.cardType ?? 'N/A'}'),
                      Text('Crypto: ${post.crypto?.coin ?? 'N/A'}'),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
