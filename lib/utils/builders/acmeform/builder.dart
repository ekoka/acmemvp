import 'package:flutter/material.dart';

import './form.dart';
import './button.dart';

class AcmeFormBuilder {
    
    AcmeFormState formState;
    
    AcmeFormBuilder(this.formState);
    
    Form buildForm(){
        final form = formState.widget;
        final inputSpecs = form.specs['inputs'] ?? {};
        final inputs = inputSpecs.entries.toList();
        final buttons = (form.buttons??[]).map((button){
            return AcmeFormButton(
                specs:button,
                formKey: form.formKey,
            );
        }).toList();
        return Form(
            key: form.formKey,
            child: Container(
                padding: const EdgeInsets.all(16.0),
                width: 300,
                height: 200,
                child: ListView.builder(
                    itemCount: inputs.length + 1,
                    itemBuilder: (context, index){ 
                        if (index < inputs.length) {
                            final c = inputs[index];
                            return buildInput(c.key, c.value, form.data);
                        }
                        return Row(children: buttons);
                    },
                ),
            )
        );
    }
    
    Widget buildInput(String name, Map specs, Map data) {
        final inputType = specs['type'];
        checkFieldInModel(name, data); 
        switch (inputType) {
        case 'text':
            return textbox(name, specs, data);
        case 'dropdown':
            return textDropdown(name, specs, data);
        case 'checkbox':
            return checkbox(name, specs, data);
        case 'radio':
            return radio(name, specs, data);
        default:  
            return Text('Input $name of type $inputType does not exit');
        }
    }
    
    Widget textbox(String name, Map specs, Map data){
        final ctrl = TextEditingController(
            text: data[name]
        );
        formState.controllers[name] = ctrl;
        return TextFormField(
            decoration: InputDecoration(labelText: specs['label'] ?? 'text_label'),
            //initialValue: data[name], // only if no controller
            onSaved: (value) => data[name] = value,
            controller: ctrl,
        );
    }

    void checkFieldInModel(String name, Map data){
        if (data.keys.contains(name)){
            return;
        }
        // TODO: custom Exceptions
        throw Exception('Form specs do not match data model: missing "$name" field in model');
    } 



    // TODO: 
    // - set validators
    // - on change mark form as changed
    // - on save, mark form as saved


    Widget textDropdown(String name, Map specs, Map data) {
        checkFieldInModel(name, data);
        final items = specs['items']==null ? [] : specs['items'].entries.map((entry){
            return DropdownMenuItem<String>(
                value: entry.key,
                child: Text(entry.value),
            );
        }).toList();
        return DropdownButtonFormField<String>(
            decoration: InputDecoration(labelText: specs['label'] ?? 'text_label'),
            value: data[name],
            onSaved: (value) => data[name] = value,
            onChanged: (_){} ,
            items: items,
            //icon: const Icon(Icons.arrow_downward),
            //elevation: 16,
            //style: const TextStyle(color: Colors.deepPurple),
            //underline: Container(
            //  height: 2,
            //  color: Colors.deepPurpleAccent,
            //),
        );
        
    }

    /*
    specs:   
    {
    ...
        "currency": {
            "inputType": "radio",
            "label": "Pick a currency",
            "options": [
                {"value": "usd", "label": "US$"},
                {"value": "cad", "label": "CA$"},
            ]
        }
    }
    */
    Widget radio(String name, Map specs, Map data) {
        checkFieldInModel(name, data); 
        final children = specs['options'].map((option){
            final label = option['label'] ?? "Nameless option";
            final value = option['value']; 
            if (value == null) {
                throw Exception('Radio option $label has no `value`');
            }
            return ListTile(
            title: Text(label),
            leading: RadioListTile<String>(
                value: value,
                groupValue: data[name],
                onChanged: (value) {
                    data[name] = value;
                },
            ),
            );
        }).toList();
        
        return Column(
        children: children
        );   
    }

    /*
    specs:   
    {
    ...
        "agreement": {
            "inputType": "checkbox",
            "label": "I Agree",
            "value": true,
        }
    }
    */

    Widget checkbox(String name, Map specs, Map data) {
        checkFieldInModel(name, data); 
        final label = specs['label'] ?? 'Nameless checkbox';
        return CheckboxListTile(
            title: Text(label),
            value: data[name] ?? false,
            onChanged: (value) {
                data[name] = value;
            },
        );
    }

    Widget saveButton(GlobalKey<FormState> key, Function? onSave) {
        return ElevatedButton(
            onPressed: (){
                key.currentState!.save();
                (onSave ?? (){})();
            }, 
            child: const Text('Save'),
        );
    }

    Widget resetButton(GlobalKey<FormState> key, Function? onReset) {
        return ElevatedButton(
            onPressed: (){
                (onReset ?? (){})();
            },
            child: const Text('Reset'),
        );
    }
}
