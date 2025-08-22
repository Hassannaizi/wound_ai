import 'package:flutter/material.dart';

class SetPasswordScreen extends StatefulWidget {
  @override
  _SetPasswordScreenState createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Set Password', style: TextStyle(color: Colors.blue)),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20)
                .copyWith(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top description text (two lines)
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, \nsed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: TextStyle(color: Colors.black, fontSize: 8),
                    ),
                    SizedBox(height: 20),

                    // Password field
                    _buildLabeledPasswordField(
                        'Password', passwordController, _obscurePassword, (val) {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    }),

                    SizedBox(height: 15),

                    // Confirm Password field
                    _buildLabeledPasswordField(
                        'Confirm Password', confirmController, _obscureConfirm, (val) {
                      setState(() {
                        _obscureConfirm = !_obscureConfirm;
                      });
                    }),

                    SizedBox(height: 30),

                    // Create Password button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Handle password creation
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text('Create Password',
                            style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLabeledPasswordField(
      String label, TextEditingController controller, bool obscureText, Function toggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.black)),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: obscureText,
          textAlign: TextAlign.left,
          decoration: InputDecoration(
            hintText: '***********',
            hintStyle: TextStyle(color: Colors.blue),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () => toggle(true),
            ),
          ),
          style: TextStyle(color: Colors.black),
        ),
      ],
    );
  }
}
