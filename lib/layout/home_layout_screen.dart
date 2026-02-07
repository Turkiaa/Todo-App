import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:to_do/modules/components.dart';
import 'package:to_do/shared/cubit/cubit.dart';
import 'package:to_do/shared/cubit/states.dart';

class HomeLayoutScreen extends StatelessWidget {
  const HomeLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var scaffoldKey = GlobalKey<ScaffoldState>();
    var formKey = GlobalKey<FormState>();
    var titleController = TextEditingController();
    var timeController = TextEditingController();
    var dateController = TextEditingController();
    return BlocProvider(
      create: (BuildContext context) => AppCubit()..createdatabase(),
      child: BlocConsumer<AppCubit, AppStates>(
        builder: (BuildContext context, AppStates states) {
          AppCubit cubit = AppCubit.get(context);
          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(title: Text(cubit.title[cubit.currentIndex])),
            body: cubit.screen[cubit.currentIndex],
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                if (cubit.isBottomSheetShown) {
                  if (formKey.currentState!.validate()) {
                    cubit.insertdatabase(
                      title: titleController.text,
                      time: timeController.text,
                      date: dateController.text,
                    );
                    //cubit.getdatafromdatabase(cubit.database);
                    cubit.ChangeBottomSheetShown(
                      isShow: false,
                      icon: Icons.add,
                    );

                    titleController.clear();
                    timeController.clear();
                    dateController.clear();

                    Navigator.pop(context);
                  }
                } else {
                  formKey.currentState?.validate();
                  scaffoldKey.currentState!.showBottomSheet(
                    (BuildContext context) => Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            defultTextFormField(
                              controller: titleController,
                              labelText: 'title task',
                              PrefixIcon: Icons.title,
                              functionontap: () {
                                //print('clicked on TFF');
                              },
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Title must Not empty';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            defultTextFormField(
                              controller: timeController,
                              labelText: 'Time task',
                              PrefixIcon: Icons.watch_later_outlined,
                              functionontap: () {
                                showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );
                                timeController.text = TimeOfDay.now()
                                    .format(context)
                                    .toString();
                                // print('clicked on TFF');
                              },
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Title must Not empty';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            defultTextFormField(
                              controller: dateController,
                              labelText: 'Date task',
                              PrefixIcon: Icons.date_range,
                              functionontap: () {
                                showDatePicker(
                                  context: context,
                                  firstDate: DateTime.now(),
                                  initialDate: DateTime.now(),
                                  lastDate: DateTime.parse('2027-05-01'),
                                ).then((value) {
                                  dateController.text = DateFormat.yMMMd()
                                      .format(value!)
                                      .toString();
                                });
                                // print('clicked on TFF');
                              },
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Title must Not empty';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                  cubit.ChangeBottomSheetShown(isShow: true, icon: Icons.edit);
                }
              },
              child: Icon(cubit.fabIcon),
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: AppCubit.get(context).currentIndex,
              onTap: (index) {
                AppCubit.get(context).ChangeBottomNVB(index);
                //print(index);
              },

              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.menu),
                  label: 'New Task',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.check_circle),
                  label: 'Done Task',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.archive),
                  label: 'Archived Task',
                ),
              ],
            ),
          );
        },
        listener: (context, states) {},
      ),
    );
  }
}
