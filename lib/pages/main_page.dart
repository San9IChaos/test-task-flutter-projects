import 'package:flutter/material.dart';

import 'package:test_task_med_rocket_1/resources/test_task_colors.dart';
import '../resources/test_task_images.dart';
import '../wigets/action_button.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back), onPressed: () {
          print("back");
        }),
        title: Text(
          "Новый документ",
          style: TextStyle(
            color: TestTaskColors.blackTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Image.asset(TestTaskImages.photo, height: 200, fit: BoxFit.cover),
          Card(
            margin: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ирина")),

                ListTile(
                  leading: Icon(Icons.calendar_today),
                  title: Text("22 мая (вт), 16:00"),
                ),

                ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text("Клиника «Фомина»\nБульвар Перервинский, д. 4"),
                ),

                ListTile(
                  leading: Icon(Icons.medical_services),
                  title: Text('Стоматолог'),
                ),

              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: TestTaskColors.lightOrangeColor,
                borderRadius: BorderRadius.circular(16),

              ),
              child: Text(
                "Клиника прислала документ после приёма."
                    "Чтобы добавить его в медкарту и посмотреть содержание,"
                    "нужно будет указать дату рождения пациента. Это проверка для безопасности данных.",
              ),
            ),
          ),

          Spacer(),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ActionButton(
                  onTap: () {
                    print("On tap add");
                  },
                  buttonColor: TestTaskColors.blueButtonColor,
                  textColor: Colors.white,
                  text: "Добавить в медкарту",
                ),
                SizedBox(height: 10,),
                ActionButton(
                  onTap: () {
                    print("On tap delete");
                  },
                  buttonColor: TestTaskColors.lightCyanButtonColor,
                  textColor: TestTaskColors.blueTextColor,
                  text: "Удалить",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
