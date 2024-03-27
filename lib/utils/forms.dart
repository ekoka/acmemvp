import 'package:flutter/material.dart';

import './validators.dart' as val;

GlobalKey<FormState> Key() {
    return GlobalKey<FormState>();
}

TextFormField Txt(String? label, {
    String? value,
    FormFieldValidator<String>? val, 
    void Function(String?)? onSaved, 
    TextEditingController? ctrl}){
    return TextFormField(
        decoration: InputDecoration(
            labelText: label, 
            //hintText: label,
        ),
        initialValue:value,
        validator: val,
        onSaved: onSaved,
    );
}

TextFormField Email({void Function(String?)? onSaved, dynamic initialValue}){
    return TextFormField(
        decoration: const InputDecoration(
            //hintText: 'E-Mail',
            labelText: 'E-Mail',
        ),
        keyboardType: TextInputType.emailAddress,
        validator: val.email,
        onSaved: onSaved,
        initialValue: initialValue,
    );
}

TextFormField Pwd({void Function(String?)? onSaved, dynamic initialValue}){
    return TextFormField(
        obscureText: true,
        obscuringCharacter: '*',
        decoration: const InputDecoration(
            hintText: 'Password', 
            //labelText: 'Password',
        ),
        validator: val.pwd, 
        onSaved: onSaved,
        initialValue: initialValue,
    );
}

ElevatedButton Submit(String label, {VoidCallback? onPressed}){
    return ElevatedButton(
        child: Text(label),
        onPressed: onPressed,
    );
}

TextButton Btn(String label, {VoidCallback? onPressed}) {
    return TextButton(
        child: Text(label),
        onPressed: onPressed,
    );
}

TextButton RouteLink(String label, String route, BuildContext ctx) {
    return TextButton(
        child: Text(label),
        onPressed: () {
            Navigator.of(ctx).pushNamed(route);
        },
    );
}

SizedBox box([double h=10]) {
    return SizedBox(
        height: h, 
    );
}

CircularProgressIndicator inProgress() {
    return CircularProgressIndicator();
}

DropdownButtonFormField<String> Dropdown(String? label, 
{
    String? value,
    List<String>? items,
    void Function(String?)? onSaved, 
    required ValueChanged<dynamic> onChanged, 
}){
    return DropdownButtonFormField<String>(
        decoration: InputDecoration(labelText: label,), //hintText: label,),
        value: value,
        //icon: const Icon(Icons.arrow_downward),
        //elevation: 16,
        //style: const TextStyle(color: Colors.deepPurple),
        //underline: Container(
        //  height: 2,
        //  color: Colors.deepPurpleAccent,
        //),
        onSaved: onSaved,
        onChanged: onChanged,
        items: items?.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                );
        }).toList(),
    );
}
