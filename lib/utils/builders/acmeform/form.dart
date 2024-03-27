import 'package:flutter/material.dart';

import './button.dart';
import './builder.dart';

class AcmeForm extends StatefulWidget {

    final Map specs;
    final Map data;
    final formKey = GlobalKey<FormState>();
    final List<AcmeButton>? buttons;
        
    AcmeForm({
        required this.specs,
        required this.data,
        this.buttons,
        Key? key,
    }):super(key:key);
    
    static Map emptyData(Map specs){
        final inputSpecs = specs['inputs'];
        return {for (var e in inputSpecs.entries) e.key: null};
    }
    
    @override
    AcmeFormState createState() => AcmeFormState();
    
}

class AcmeFormState extends State<AcmeForm> {

    final controllers = <String, ValueNotifier>{};
    
    @override
    Widget build(BuildContext context){
        return AcmeFormBuilder(this).buildForm();
    }
    
    @override
    void dispose(){
        controllers.forEach((k,v){
            v.dispose();
        });
        super.dispose();
    }
}

