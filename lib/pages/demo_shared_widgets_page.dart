import 'package:flutter/material.dart';

import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_input.dart';
import '../shared/widgets/app_select.dart';
import '../shared/widgets/animated_counter.dart';

class DemoSharedWidgetsPage extends StatefulWidget {
  const DemoSharedWidgetsPage({super.key});

  @override
  State<DemoSharedWidgetsPage> createState() => _DemoSharedWidgetsPageState();
}

class _DemoSharedWidgetsPageState extends State<DemoSharedWidgetsPage> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final aboutCtrl = TextEditingController();
  final numberCtrl = TextEditingController();

  String? cityValue;
  String? roleValue;

  final cities = const ["Kyiv", "Lviv", "Odesa", "Dnipro"];
  final roles = const ["Student", "Junior", "Middle", "Senior"];

  @override
  void dispose() {
    nameCtrl.dispose();
    passCtrl.dispose();
    aboutCtrl.dispose();
    numberCtrl.dispose();
    super.dispose();
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Demo: Shared Widgets")),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // =======================
              // 1) AppButton
              // =======================
              _sectionTitle("1) AppButton — всі варіанти"),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  // default
                  SizedBox(
                    width: 220,
                    child: AppButton(
                      label: "Default (type default)",
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Default натиснуто")),
                      ),
                    ),
                  ),

                  // filled (custom bg)
                  SizedBox(
                    width: 220,
                    child: AppButton(
                      type: AppButtonType.filled,
                      backgroundColor: Colors.green,
                      label: "Filled (green)",
                      labelColor: Colors.white,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Filled натиснуто")),
                      ),
                    ),
                  ),

                  // online (outlined)
                  SizedBox(
                    width: 220,
                    child: AppButton(
                      type: AppButtonType.online,
                      label: "Online (outlined)",
                      labelColor: theme.colorScheme.primary,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Outlined натиснуто")),
                      ),
                    ),
                  ),

                  // disabled
                  const SizedBox(
                    width: 220,
                    child: AppButton(
                      type: AppButtonType.filled,
                      label: "Disabled (onPressed=null)",
                      onPressed: null,
                    ),
                  ),
                ],
              ),

              // =======================
              // 2) AppInput
              // =======================
              _sectionTitle("2) AppInput — всі варіанти"),
              AppInput(
                controller: nameCtrl,
                label: "Name",
                hint: "Enter your name",
                prefixIcon: const Icon(Icons.person_outline),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? "Name is required" : null,
              ),
              const SizedBox(height: 12),

              AppInput(
                controller: passCtrl,
                label: "Password",
                hint: "Enter password",
                prefixIcon: const Icon(Icons.lock_outline),
                obscureText: true,
                textInputAction: TextInputAction.done,
                validator: (v) => (v != null && v.length >= 6)
                    ? null
                    : "Min 6 chars",
              ),
              const SizedBox(height: 12),

              AppInput(
                controller: aboutCtrl,
                label: "About",
                hint: "Multiline input",
                maxLines: 3,
                keyboardType: TextInputType.multiline,
                prefixIcon: const Icon(Icons.notes_outlined),
              ),
              const SizedBox(height: 12),

              AppInput(
                controller: numberCtrl,
                label: "Number",
                hint: "Only numbers",
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(Icons.numbers),
              ),
              const SizedBox(height: 12),

              const AppInput(
                label: "Disabled input",
                hint: "Can’t edit",
                enabled: false,
                prefixIcon: Icon(Icons.block),
              ),

              // =======================
              // 3) AppSelect
              // =======================
              _sectionTitle("3) AppSelect — всі варіанти"),
              AppSelect<String>(
                label: "City (required)",
                hint: "Select city",
                items: cities,
                itemLabel: (x) => x,
                value: cityValue,
                onChanged: (v) => setState(() => cityValue = v),
                validator: (v) => (v == null) ? "Please select a city" : null,
              ),
              const SizedBox(height: 12),

              AppSelect<String>(
                label: "Role (optional)",
                hint: "Select role",
                items: roles,
                itemLabel: (x) => x,
                value: roleValue,
                onChanged: (v) => setState(() => roleValue = v),
              ),
              const SizedBox(height: 12),

              AppSelect<String>(
                label: "Disabled select",
                hint: "Select is disabled",
                enabled: false,
                items: cities,
                itemLabel: (x) => x,
                value: cities.first,
                onChanged: (_) {},
              ),

              // =======================
              // 4) AnimatedCounter (Part 2)
              // =======================
              _sectionTitle("4) AnimatedCounter — варіанти використання"),

              const SizedBox(height: 8),

              // 1) Default
              const AnimatedCounter(),

              const SizedBox(height: 16),

              // 2) Small max + initial value
              const AnimatedCounter(
                initialValue: 3,
                maxValue: 10,
              ),

              const SizedBox(height: 16),

              // 3) Slower animation duration
              const AnimatedCounter(
                initialValue: 0,
                maxValue: 20,
                animationDuration: Duration(milliseconds: 700),
              ),

              const SizedBox(height: 16),

              // 4) Custom primary color
              const AnimatedCounter(
                initialValue: 5,
                maxValue: 15,
                primaryColor: Colors.purple,
              ),

              const SizedBox(height: 22),

              // =======================
              // Validate
              // =======================
              AppButton(
                type: AppButtonType.filled,
                label: "Validate form",
                onPressed: () {
                  final ok = _formKey.currentState?.validate() ?? false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(ok ? "✅ Form valid" : "❌ Form invalid")),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
