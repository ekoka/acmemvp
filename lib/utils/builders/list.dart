import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'dart:collection';

const actionColumn = DataColumn(
    label: Text('Action'),
);

class AcmeFunc {
    static String? trim(String? value, [int end=6]){
        final length = (value??'').length;
        if (end > length) {
            end = length;
        }
        return value?.substring(0, end);
    }
}

class AcmeTable extends StatelessWidget {
    
    final Map<String, dynamic> specs; 
    final List<dynamic> data; 
    //final Future<bool> Function(String, int?)? deleteRecord;
    final List<AcmeRowAction>? actions;

    const AcmeTable({
        required this.specs, 
        required this.data, 
        this.actions,
        Key? key,
    }):super(key:key);

    //Widget get table {
    //    return _table ??= buildTable(
    //        specs:specs, 
    //        data:data, 
    //        deleteRecord:deleteRecord
    //    );
    //}

    @override
    Widget build(BuildContext context){
        return DataTable(
            columns:[...getColumns() ], 
            rows: getRows(data),
        );
    }
    
    List<DataColumn> getColumns(){
        final fields = specs['fields'];
        return [
            ...fields.entries.map((e){
                final value = e.value;
                final String label;
                if (value is Map) {//|| value is bool || rt is num || rt is int) {
                    label = (e.value['label'] ?? 'no_label'); 
                } else {
                    label = e.value;
                }
                return DataColumn(label: Text(label));
            }),
            if (actions!=null) actionColumn,
        ];
    }

    List<DataRow> getRows(List<dynamic> data){
        final fields = specs['fields'];
        return [
            ...data.mapIndexed((i, d) => DataRow(
                cells: [
                    ...fields.entries.map((e){
                        final fieldSpecs = e.value;
                        var value = d[e.key];
                        if (fieldSpecs is Map) {
                            print(fieldSpecs);
                            (fieldSpecs['fnc'] ?? []).forEach((f){
                                value = f(value);
                            });
                        }
                        return DataCell(Text(value ?? ''));
                    }),
                    if (actions!=null) getButtons(i,d),
                ]
            ))
        ];
    }

    DataCell getButtons(int index, dynamic data){
        return DataCell(Row(
            children: [...(actions??[]).map((action){
                return action.buildWidget(data, index, (_)=>removeRow(index));
            })],
        ));
    }

    void removeRow(int index){
        // setState();
    }
}

/* 
   Action on a table row.
*/
class AcmeRowAction {
    
    final String? label;
    final Icon? icon;
    final Future<bool?> Function(dynamic data, int? index) action;
    
    const AcmeRowAction({this.label='', this.icon, required this.action});

    IconButton buildWidget(dynamic data, int? index, Function(bool?)? callback){
        return IconButton(
            onPressed: (){
                action(data, index).then((result) => callback??(result));
            },
            icon: icon??const Icon(Icons.key),
            //child: Text(label??''),
        );
    }
}
