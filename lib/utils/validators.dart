String? email(value) {
    if (value.isEmpty || !value.contains('@')) {
        return 'Please enter a valid email';
    }
    return null;
}

String? pwd(value) {
    if (value.isEmpty || value.length < 5) {
        return 'Password should be 5 characters or more';
    }
}
