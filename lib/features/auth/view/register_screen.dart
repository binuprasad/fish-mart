import 'package:fin_meats/features/auth/bloc/auth_bloc.dart';
import 'package:fin_meats/features/auth/widgets/custom_elevated_button.dart';
import 'package:fin_meats/features/auth/widgets/custom_textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthRegisterSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Registered Successfully!')),
                
              );
                Navigator.pushReplacementNamed(context, '/home');
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Something went wrong')),
              );
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Register',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),

                    const SizedBox(height: 50),

                    // Name
                    CustomTextFormField(
                      controller: _nameController,
                      hintText: 'Full Name',
                      validator: (value) =>
                          value!.isEmpty ? 'Name is required' : null,
                    ),

                    const SizedBox(height: 12),

                    // Phone
                    CustomTextFormField(
                      controller: _phoneController,
                      hintText: 'Phone Number',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Phone number is required';
                        } else if (value.length < 10) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // Email
                    CustomTextFormField(
                      controller: _emailController,
                      hintText: 'Email',
                      validator: (value) =>
                          value!.isEmpty ? 'Email is required' : null,
                    ),

                    const SizedBox(height: 12),

                    // Password
                    CustomTextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      hintText: 'Password',
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    CustomElevatedButton(
                      onPress: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(
                                RegisterUserEvent(
                                  _emailController.text,
                                  _passwordController.text,
                                  _nameController.text,
                                  _phoneController.text,
                                ),
                              );
                        }
                      },
                      buttonName: 'Register',
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
