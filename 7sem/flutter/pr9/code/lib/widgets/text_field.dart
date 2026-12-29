import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final TextEditingController controller;
  final TextEditingController? compareController;
  final TextInputAction action;
  final VoidCallback? onDone;

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.controller,
    this.compareController,
    this.action = TextInputAction.next,
    this.onDone,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  bool get _isPassword =>
      widget.inputType == InputFieldType.password ||
      widget.inputType == InputFieldType.confirmPassword;

  IconData get _icon {
    switch (widget.inputType) {
      case InputFieldType.name:
        return Icons.person_outline;
      case InputFieldType.email:
        return Icons.mail_outline;
      case InputFieldType.password:
      case InputFieldType.confirmPassword:
        return Icons.security;
    }
  }

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }
    switch (widget.inputType) {
      case InputFieldType.name:
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value)) {
          return 'Имя должно содержать только буквы и пробелы';
        }
        return null;
      case InputFieldType.email:
        final reg = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
        if (!reg.hasMatch(value)) {
          return 'Введите корректный email (например, name@mail.ru)';
        }
        return null;
      case InputFieldType.password:
        if (value.length < 6) {
          return 'Пароль должен быть не менее 6 символов';
        }
        if (!RegExp(r'[A-Za-zА-Яа-я]').hasMatch(value)) {
          return 'Пароль должен содержать буквы';
        }
        if (!RegExp(r'\d').hasMatch(value)) {
          return 'Пароль должен содержать цифры';
        }
        if (!RegExp(r'[+_\-]').hasMatch(value)) {
          return 'Пароль должен содержать символ + _ -';
        }
        return null;
      case InputFieldType.confirmPassword:
        if (value != widget.compareController?.text) {
          return 'Пароли не совпадают';
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction: widget.action,
      onFieldSubmitted: (_) {
        if (widget.action == TextInputAction.done) {
          widget.onDone?.call();
        } else {
          FocusScope.of(context).nextFocus();
        }
      },
      validator: _validator,
      decoration: InputDecoration(
        labelText: widget.labelText,
        prefixIcon: Icon(_icon),
        suffixIcon: _isPassword
            ? IconButton(
                icon: Icon(
                  _hidePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() => _hidePassword = !_hidePassword);
                },
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 2.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.red, width: 2.5),
        ),
      ),
    );
  }
}
