import 'package:flutter/material.dart';
import './auth_required_state.dart';

export './auth_required_state.dart';

extension RouteArguments on AuthRequiredState {
    Map getArgs(){
        return ModalRoute.of(context)?.settings.arguments as Map;
    }
}
