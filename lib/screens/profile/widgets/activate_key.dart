import 'package:flutter/material.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/builders/acmeform.dart';

class AcmeKeyActivation extends StatefulWidget {
    
    static const title = 'Activate key';
    static const specs = {
        'inputs': {
            'activation_key': {'label': 'Enter ACME key', 'type': 'text'},
        }
    };

    final Function(dynamic)? onActivation;
    
    const AcmeKeyActivation({this.onActivation, Key? key}): super(key:key);
    
    @override
    AcmeKeyActivationState createState() => AcmeKeyActivationState();
}

class AcmeKeyActivationState extends AuthRequiredState<AcmeKeyActivation> {
    
    var _loading = true;
    var data = <String, dynamic>{'activation_key': null};
    
    @override
    Widget build(BuildContext context) {
        return Column(children: <Widget>[
            Container(),
            AcmeForm(
                specs:AcmeKeyActivation.specs,
                data: data,
                buttons: [
                    AcmeButton(
                        label: 'Activate',
                        onPressed: activateKey,
                    )
                ]
            ),
        ],
        );
    }

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if(!_loading){
            return;
        }
        _loading = false;
    }

    void onActivation(dynamic value){
        (widget.onActivation??(_){})(value);    
    }

    void activateKey() {
        supabase.rpc('activate_key', params:data).execute().then((resp){
            if (resp.error!= null){
                context.showErrorSnackBar(message:'Could not activate key');
                return;
            }
            //context.showSnackBar(message:'Key has been activated');
            onActivation(resp.data);
            setState((){
                data['activation_key'] = null;
            });
        });
    }
}
