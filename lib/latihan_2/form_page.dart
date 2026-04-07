import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _birthDate;
  String? _selectedCity;
  String? _gender;
  bool _agreed = false;

  final List<String> _cities = ['Jakarta', 'Bandung', 'Surabaya', 'Medan'];

  Future<void> _selectDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() => _birthDate = date);
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_gender == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih jenis kelamin')),
        );
        return;
      }

      if (!_agreed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Setujui syarat & ketentuan')),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form berhasil dikirim!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Input Lengkap'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 🔹 Nama
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                    icon: Icon(Icons.person),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty)
                          ? 'Nama tidak boleh kosong'
                          : null,
                ),

                const SizedBox(height: 16),

                // 🔹 Email
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    icon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                        .hasMatch(value)) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // 🔹 Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    icon: Icon(Icons.lock),
                  ),
                  validator: (value) =>
                      (value!.length < 6)
                          ? 'Minimal 6 karakter'
                          : null,
                ),

                const SizedBox(height: 16),

                // 🔹 Konfirmasi Password
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Konfirmasi Password',
                    icon: Icon(Icons.lock_outline),
                  ),
                  validator: (value) =>
                      value != _passwordController.text
                          ? 'Password tidak cocok'
                          : null,
                ),

                const SizedBox(height: 16),

                // 🔹 Nomor HP
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Nomor Telepon',
                    icon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                ),

                const SizedBox(height: 16),

                // 🔹 Tanggal Lahir
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(
                    _birthDate == null
                        ? 'Pilih Tanggal Lahir'
                        : '${_birthDate!.day}/${_birthDate!.month}/${_birthDate!.year}',
                  ),
                  onTap: () => _selectDate(context),
                ),

                const SizedBox(height: 16),

                // 🔹 Kota (Dropdown)
                DropdownButtonFormField<String>(
                  value: _selectedCity,
                  decoration: const InputDecoration(
                    labelText: 'Kota Asal',
                    icon: Icon(Icons.location_city),
                  ),
                  items: _cities
                      .map((city) => DropdownMenuItem(
                            value: city,
                            child: Text(city),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedCity = value);
                  },
                ),

                const SizedBox(height: 16),

                // 🔹 Gender (Radio)
                const Text('Jenis Kelamin'),
                RadioListTile(
                  title: const Text('Laki-laki'),
                  value: 'L',
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() => _gender = value);
                  },
                ),
                RadioListTile(
                  title: const Text('Perempuan'),
                  value: 'P',
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() => _gender = value);
                  },
                ),

                const SizedBox(height: 16),

                // 🔹 Checkbox
                CheckboxListTile(
                  title: const Text('Saya menyetujui syarat & ketentuan'),
                  value: _agreed,
                  onChanged: (value) {
                    setState(() => _agreed = value!);
                  },
                ),

                const SizedBox(height: 20),

                // 🔹 Submit
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    child: const Text('Submit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}