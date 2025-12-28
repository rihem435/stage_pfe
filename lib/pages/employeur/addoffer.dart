import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kf_drawer/kf_drawer.dart';
import 'package:intl/intl.dart';

import 'package:stagepfe/models/offre.dart';
import 'package:stagepfe/services/service_offreur.dart';
import 'package:stagepfe/utils/global.dart';
import 'test.dart';

final ServOffreur _servOffreur = ServOffreur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

final TextEditingController describectr = TextEditingController();
final TextEditingController namectr = TextEditingController();
final TextEditingController salaryctr = TextEditingController();
final TextEditingController cityctr = TextEditingController();
final TextEditingController _starttime = TextEditingController();
final TextEditingController _endtime = TextEditingController();
final TextEditingController _date = TextEditingController();

final postkeycl = GlobalKey<FormState>();

class addof extends KFDrawerContent {
  @override
  State<addof> createState() => _addofState();
}

class _addofState extends State<addof> {
  String? selectValue;

  final List<String> items = [
    'Kairouan',
    'Sousse',
    'Monastir',
    'Nabeul',
  ];

  bool isdescribecorrect = false;
  bool isnamecorrect = false;
  bool issalarycorrect = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEE9E8E),
        title: const Text('Add offer'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: postkeycl,
          child: Column(
            children: [
              const SizedBox(height: 30),

              /// ================= NAME =================
              _buildTextField(
                controller: namectr,
                label: "Name",
                icon: Icons.title,
                onChanged: (v) {
                  setState(() {
                    isnamecorrect = RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(v);
                  });
                },
                valid: isnamecorrect,
              ),

              /// ================= DESCRIPTION =================
              _buildTextField(
                controller: describectr,
                label: "Describe",
                icon: Icons.description,
                onChanged: (v) {
                  setState(() {
                    isdescribecorrect = RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(v);
                  });
                },
                valid: isdescribecorrect,
              ),

              /// ================= DATE =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextFormField(
                  controller: _date,
                  readOnly: true,
                  decoration: _inputDecoration(
                    "Date",
                    Icons.calendar_today_outlined,
                  ),
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      _date.text = DateFormat('dd-MM-yyyy').format(picked);
                    }
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// ================= TIME =================
              _buildTimeRow(),

              /// ================= SALARY =================
              _buildTextField(
                controller: salaryctr,
                label: "Salary",
                icon: Icons.money,
                onChanged: (v) {
                  setState(() {
                    issalarycorrect = RegExp(r'^[0-9\s]+$').hasMatch(v);
                  });
                },
                valid: issalarycorrect,
              ),

              /// ================= DROPDOWN =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2(
                    hint: const Text(
                      'City',
                      style: TextStyle(
                        fontSize: 22,
                        color: Color(0xFFEE9E8E),
                      ),
                    ),
                    items: items
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          ),
                        )
                        .toList(),
                    value: selectValue,
                    onChanged: (value) {
                      setState(() {
                        selectValue = value as String;
                        global.selectville = selectValue!;
                      });
                    },
                    buttonStyleData: ButtonStyleData(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF190933),
                          width: 3,
                        ),
                        color: const Color(0xFFFFF5E0),
                      ),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color(0xFFFFF5E0),
                      ),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down, size: 30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// ================= BUTTON =================
              CupertinoButton(
                color: const Color(0xFF190933),
                child: const Text('Post this job'),
                onPressed: () async {
                  if (postkeycl.currentState!.validate()) {
                    final offre = Offre(
                      name: namectr.text,
                      describe: describectr.text,
                      salary: salaryctr.text,
                      city: global.selectville,
                      nomoffreur: global.nomoffreur,
                      date: _date.text,
                      starttime: _starttime.text,
                      endtime: _endtime.text,
                      uid: _firebaseAuth.currentUser!.uid,
                    );

                    await _servOffreur.createOffer(
                      _firebaseAuth.currentUser!.uid,
                      offre,
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => homE()),
                    );
                  }
                },
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= HELPERS =================

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Function(String) onChanged,
    required bool valid,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        validator: (v) => v == null || v.isEmpty ? '$label is required' : null,
        decoration: _inputDecoration(label, icon, valid: valid),
      ),
    );
  }

  InputDecoration _inputDecoration(
    String label,
    IconData icon, {
    bool valid = true,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF190933)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFF190933),
          width: 3,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: valid ? Colors.green : Colors.red,
          width: 3,
        ),
      ),
    );
  }

  Widget _buildTimeRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          Expanded(child: _buildTimeField(_starttime, "Start Time")),
          const SizedBox(width: 20),
          Expanded(child: _buildTimeField(_endtime, "End Time")),
        ],
      ),
    );
  }

  Widget _buildTimeField(TextEditingController ctr, String label) {
    return TextFormField(
      controller: ctr,
      readOnly: true,
      decoration: _inputDecoration(label, Icons.access_time),
      onTap: () async {
        final picked = await showTimePicker(
            context: context, initialTime: TimeOfDay.now());
        if (picked != null) {
          ctr.text = picked.format(context);
        }
      },
    );
  }
}
