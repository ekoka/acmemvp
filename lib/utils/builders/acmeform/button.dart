import 'package:flutter/material.dart';

class AcmeFormButton extends StatelessWidget {
    final AcmeButton specs; 
    final GlobalKey<FormState> formKey;
   
    const AcmeFormButton({
        required this.specs,
        required this.formKey,
        Key? key
    }):super(key:key);

    void _onPressed(){
        if(specs.buttonType == AcmeButtonType.save) {
            formKey.currentState!.save();
        }
        (specs.onPressed??(){})();
    }

    @override
    Widget build(BuildContext context){
        if (specs.icon != null) {
            return IconButton(
                onPressed: _onPressed,
                icon: specs.icon!,
            );
        }
        return ElevatedButton(
            onPressed: _onPressed,
            child: Text(specs.label ?? 'no label'),
        );
    }
}

class AcmeButton {
    final String? label;
    final dynamic Function()? onPressed;
    final Icon? icon;
    final AcmeButtonType buttonType; 
    
    const AcmeButton({
        this.label = 'no label',
        this.onPressed,
        this.icon,
        this.buttonType = AcmeButtonType.save,
    });
}

enum AcmeButtonType {
    save,
    reset, //TODO: revert to original data
}
