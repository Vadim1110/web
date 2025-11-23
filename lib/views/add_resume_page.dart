import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../models/user_model.dart';
import '../viewmodels/user_list_viewmodel.dart';

class AddResumePage extends StatefulWidget {
  final UserModel? baseUser;
  const AddResumePage({super.key, this.baseUser});

  @override
  State<AddResumePage> createState() => _AddResumePageState();
}

class _AddResumePageState extends State<AddResumePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController educationController;
  late TextEditingController hobbyController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.baseUser?.name ?? '');
    ageController =
        TextEditingController(text: widget.baseUser?.age.toString() ?? '');
    educationController =
        TextEditingController(text: widget.baseUser?.education ?? '');
    hobbyController = TextEditingController(text: widget.baseUser?.hobby ?? '');
    emailController = TextEditingController(text: widget.baseUser?.email ?? '');
    phoneController = TextEditingController(text: widget.baseUser?.phone ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    educationController.dispose();
    hobbyController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ОГОЛОШУЄМО viewModel тут — обов'язково ДО використання
    final viewModel = context.read<UserListViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Нове резюме')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Імʼя')),
              TextFormField(
                  controller: ageController,
                  decoration: const InputDecoration(labelText: 'Вік'),
                  keyboardType: TextInputType.number),
              TextFormField(
                  controller: educationController,
                  decoration: const InputDecoration(labelText: 'Освіта')),
              TextFormField(
                  controller: hobbyController,
                  decoration: const InputDecoration(labelText: 'Хобі')),
              TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email')),
              TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Телефон')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final user = UserModel(
                      name: nameController.text,
                      age: int.tryParse(ageController.text) ?? 0,
                      education: educationController.text,
                      hobby: hobbyController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                    );

                    // Додаємо з await
                    await viewModel.addUser(user);

                    if (mounted) context.pop();
                  }
                },
                child: const Text('Зберегти'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
