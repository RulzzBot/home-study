import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:splash_screen/controller/siswa_controller.dart';

class Insert extends StatelessWidget {
  Insert({super.key});
  final controller = Get.put(SiswaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.grey.shade100,
      appBar: AppBar(
        toolbarHeight: 75,
        title: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.add_outlined, color: Colors.white,size: 30,),
              ),
              SizedBox(width: 15,),
              Text("Tambah Siswa", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
            ]
          )
        ),
      ),
      body : SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lengkapi data siswa baru',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Obx(() => Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: Color(0xFFE3EBFF),
                              shape: BoxShape.circle
                            ),
                            child: ClipOval(
                              child: controller.selectedImage.value != null ?
                                  Image.file(
                                    controller.selectedImage.value!,
                                    fit: BoxFit.cover,
                                  ) : Icon(
                                Icons.person_outline,
                                color: Color(0xFF5068E5),
                                size: 60,
                              )
                            )
                          ),
                        ),
                        Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Color(0xFF5068E5),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2
                                ),
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: controller.pilihFoto,
                                icon: Icon(
                                  Icons.add_circle_outline,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            )
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    Text(
                      'Tambah foto profil',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF5068E5)
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Text(
                'Nama Siswa',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade500),
                  borderRadius: BorderRadius.circular(20)
                ),
                child: TextField(
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.person_outline,
                      color: Color(0xFF5068E5),
                    ),
                    hintText: 'Masukkan nama siswa',
                    border: InputBorder.none
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Text(
                'Kelas',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade500),
                    borderRadius: BorderRadius.circular(20)
                ),
                child: TextField(
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.class_outlined,
                        color: Color(0xFF5068E5),
                      ),
                      hintText: 'Masukkan angka kelas siswa',
                      border: InputBorder.none
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Text(
                'Jurusan',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade500),
                    borderRadius: BorderRadius.circular(20)
                ),
                child: TextField(
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.school_outlined,
                        color: Color(0xFF5068E5),
                      ),
                      hintText: 'Masukkan jurusan siswa',
                      border: InputBorder.none
                  ),
                ),
              ),
              SizedBox(height: 25,),
              InkWell(
                onTap: (){},
                child: Container(
                  height: 50,
                  width: double.infinity, // 👈 Set double.infinity for full width, or set specific pixel width (e.g. 250)
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFF5068E5),
                  ),
                  child: const Center(
                    child: Text(
                      "Simpan",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
