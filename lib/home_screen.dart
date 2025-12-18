import 'package:flutter/material.dart';
import 'package:flutter_lamlai/screen/change_color_app.dart';
import 'package:flutter_lamlai/screen/countdown.dart';
import 'package:flutter_lamlai/screen/counter_app.dart';
import 'package:flutter_lamlai/screen/form_login.dart';
import 'package:flutter_lamlai/screen/form_register.dart';
import 'package:flutter_lamlai/screen/login_account.dart';
import 'package:flutter_lamlai/screen/my_layout.dart';
import 'package:flutter_lamlai/screen/my_product.dart';
import 'package:flutter_lamlai/screen/my_resort.dart';
import 'package:flutter_lamlai/screen/my_screen.dart';
import 'package:flutter_lamlai/screen/myclass.dart';
import 'package:flutter_lamlai/screen/myhome.dart';
import 'package:flutter_lamlai/screen/news_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MenuItem> menus = [
      MenuItem('Bài Trang chủ', Icons.home, const MyHome()),
      MenuItem('Bài Text', Icons.text_format_rounded, const HomePage()),
      MenuItem('Bài ClassRoom', Icons.class_, const MyClass()),
      MenuItem('Bài Guide to Layout', Icons.layers_outlined, const MyLayout()),
      MenuItem('Bài Booking Resort', Icons.hotel_outlined, const My_Resort()),
      MenuItem('Bài Counter', Icons.calculate, const CounterApp()),
      MenuItem('Bài Countdown', Icons.timer, const CountdownApp()),
      MenuItem('Bài Đổi màu', Icons.color_lens, const ChangeColorApp()),
      MenuItem('Bài Đăng nhập', Icons.login, const FormLogin()),
      MenuItem('Bài Đăng ký', Icons.app_registration, const FormRegister()),
      MenuItem(
        'Bài Danh sách sản phẩm (WebAPI)',
        Icons.shopping_cart,
        const MyProduct(),
      ),
      MenuItem('Bài Tin tức', Icons.newspaper, const NewsListScreen()),
      MenuItem('Bài Hồ sơ cá nhân', Icons.person_pin, const LoginAccount()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang Chủ', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: const CircleAvatar(
                radius: 45,
                child: ClipOval(
                  child: Image(
                    image: AssetImage('assets/images/hi.png'),
                    fit: BoxFit.cover,
                    width: 80,
                    height: 80,
                  ),
                ),
              ),

              accountName: const Text(
                'Lương Văn Nghĩa',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: const Text('lvnghia123@gmail.com'),
              decoration: const BoxDecoration(color: Colors.blueGrey),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: menus.length,
                itemBuilder: (context, index) {
                  final item = menus[index];
                  return ListTile(
                    leading: Icon(item.icon),
                    title: Text(item.title),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => item.screen),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [
            Icon(Icons.person_pin_rounded, size: 100, color: Colors.blueGrey),
            Text(
              'Xin chào!!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'Đây là trang chủ của lập trình ứng dụng di động.',
                  style: TextStyle(fontSize: 18),
                ),
                Icon(Icons.phone_iphone, size: 25, color: Colors.blueGrey),
              ],
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

class MenuItem {
  final String title;
  final IconData icon;
  final Widget screen;

  MenuItem(this.title, this.icon, this.screen);
}
