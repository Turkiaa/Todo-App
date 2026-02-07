import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do/shared/cubit/cubit.dart';

Widget defultTextFormField({
  required TextEditingController controller,
  required String labelText,
  required IconData PrefixIcon,
  Function()? functionontap,
  String? Function(String?)? validator,
  required TextInputType keyboardType,
  Function(String)? onChanged,
}) => TextFormField(
  controller: controller,
  decoration: InputDecoration(
    labelText: labelText,
    border: OutlineInputBorder(),
    prefixIcon: Icon(PrefixIcon),
  ),
  onTap: functionontap,
  validator: validator,
  keyboardType: keyboardType,
  onChanged: onChanged,
);


// Widget defultscreentasks(Map model , context)=> ConditionalBuilder(
//   condition: AppCubit.get(context).tasks.length >  0,
//   builder: ( context) {
//     return ListView.separated
//       (
//         itemBuilder:(context , index)=>Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 radius: 30,
//                 backgroundColor: Colors.blue,
//                 child: Text(model['time']),
//               ),
//               SizedBox(width: 10,),
//               Column(
//                 children: [
//                   Text(model['title'],
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                       fontSize: 17,
//                     ),
//
//                   ),
//                   SizedBox(height: 10,),
//                   Text(model['date'],
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                       fontSize: 14,
//                     ),
//
//                   ),
//                 ],
//               )
//             ],
//           ),
//         ),
//         separatorBuilder:(context , index)=>Container(
//           width: double.infinity,
//           height: 1,
//           color: Colors.grey[250],
//         ) ,
//         itemCount: AppCubit.get(context).tasks.length
//     );
//       },
//   fallback: (context) => Center(
//     child: Container(
//       child: Column(
//         children: [
//           Icon(Icons.menu,
//           ),
//           Text('no Tasks yate'),
//
//         ],
//       ),
//     ),
//   )
// );


Widget buldertasksscreen (Map model, context ){
return Dismissible(
  key: Key(model ['id'].toString()),
  direction:DismissDirection.endToStart ,
  background: Container(
    color: Colors.red,
    alignment: Alignment.centerRight,
    padding: EdgeInsets.symmetric(horizontal: 20),
    child: Icon(Icons.delete, color: Colors.white),
  ),
  confirmDismiss: (direction) async {
    AppCubit.get(context).deletedfromdatabase(id: model['id']);
    return true ;
  },
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue,
          child: Text(model['time']),
        ),
        SizedBox(width: 10,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(model['title'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 17,
                ),

              ),
              SizedBox(height: 10,),
              Text(model['date'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 14,
                ),

              ),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
                onPressed: (){
                  AppCubit.get(context).updateDatabase(status: 'done', id: model['id']);
                },
                icon:Icon(Icons.check_circle) ),
            SizedBox(width: 15,),
            IconButton(
                onPressed: (){
                  AppCubit.get(context).updateDatabase(status: 'archived', id: model['id']);

                },
                icon:Icon(Icons.archive) ),
          ],
        ),
      ],
    ),
  ),
);
}



