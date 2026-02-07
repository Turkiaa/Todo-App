
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/module/archived_task/archived_tasks_screen.dart';
import 'package:to_do/module/done_task/done_tasks_screen.dart';
import 'package:to_do/module/new_task/new_tasks_screen.dart';
import 'package:to_do/shared/cubit/states.dart';
import 'package:sqflite/sqflite.dart';

class AppCubit extends Cubit<AppStates>{

  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0 ;
  List screen =[
    NewTasksScreen(),
    DoneTasksScreen(),
    ArchivedTasksScreen()
  ];
  List<String>title=[
    'New Tasks',
    'Done Tasks',
    'Archived Tasks'
  ];
  void ChangeBottomNVB (index){
    currentIndex = index ;
    emit(AppChangeBottomNVBarState());

  }
  bool isBottomSheetShown = false ;
  IconData fabIcon =Icons.add;

  void ChangeBottomSheetShown ({
    required bool isShow,
    required IconData icon,

  }
      ){
    isBottomSheetShown = isShow;
    fabIcon = icon;
    emit(AppChangeBottomSheetShownState());
  }
  List<Map> newtasks =[];
  List<Map> donetasks =[];
  List<Map> archivedtasks =[];

  Database? database ;

  void createdatabase() async {
    openDatabase(
      'todo.db',
      version: 1,
      onCreate: (database , version){
        print('Database is created');
        database.execute('CREATE TABLE tasks(id INTEGER PRIMARY KEY , title TEXT , date TEXT , time TEXT, status TEXT) ').then((value){


          print('TABLE IS CREATED');
        }).catchError((error){
          print('Error when created table ${error.toString()} ');
        });
      },
      onOpen: (database){
        getdatafromdatabase(database);

        print('database is opened');

      },

    ).then((value){
      database=value;
      emit(AppCreateDatabaseState());

    });

  }

  insertdatabase({
    required String title,
    required String time,
    required String date,
  }) async{
    await database?.transaction((trx)async{
      trx.rawInsert('INSERT INTO tasks (title ,time ,date , status) VALUES("$title","$time","$date","new")').then((value){
        print('INSERT IS SUCCESSFULLY ${value} ');
        emit(AppInsertDatabaseState());
        getdatafromdatabase(database);

      }).catchError((error){
        print('Error when  insert ${error.toString()} ');
      });
    });


  }

  void getdatafromdatabase(database) {
      database?.rawQuery('SELECT * FROM tasks').then((value){
        newtasks=[];
        donetasks=[];
        archivedtasks=[];

        for( var element in value ){
          if(element['status']=='new')
            newtasks.add(element);
          else
          if(element['status']=='done')
            donetasks.add(element);
          else archivedtasks.add(element);
        };
        // value.forEach((element) {
        //
        //
        //   if(element['status']=='new')
        //     newtasks.add(element);
        //   else
        //   if(element['status']=='done')
        //     donetasks.add(element);
        //   else archivedtasks.add(element);
        //
        // });
        emit(AppGetDatabaseState());

        //  emit(AppUpdateDatabaseState());
      });


  }

  void updateDatabase({
    required String status,
    required int id ,
}) async{
    database?.rawUpdate('UPDATE tasks SET status = ? WHERE id =?',
      ['$status', id ],
    ).then((value){
      getdatafromdatabase(database);
      emit(AppUpdateDatabaseState());


    });

  }
  void deletedfromdatabase ({required int id,}) async {
    database?.rawDelete('DELETE FROM tasks WHERE id=?',
    [id]).then((value){
      getdatafromdatabase(database);
      emit(AppDeletedDatabaseState());
    });
  }


}