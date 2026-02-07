import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/modules/components.dart';
import 'package:to_do/shared/cubit/cubit.dart';
import 'package:to_do/shared/cubit/states.dart';

class NewTasksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        AppCubit cubit = AppCubit.get(context);
        return ConditionalBuilder(
          condition: cubit.newtasks.length > 0,
          builder: (context) => ListView.separated(
            itemCount: cubit.newtasks.length,
            separatorBuilder: (context, index) => Container(
              width: double.infinity,
              height: 1,
              color: Colors.grey[250],
            ),
            itemBuilder: (context, index) {
              return buldertasksscreen(cubit.newtasks[index], context);
            },
          ),
          fallback: (context) => Center(
            child:  Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(Icons.menu), Text('You don’t have any tasks yet. Create one now.')],
              ),
            ),
        );
      },
      listener: (context, state) {},
    );
  }
}
