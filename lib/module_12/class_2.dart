import 'package:flutter/material.dart';

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  List<Map<String,dynamic>>tasks=[];
  bool showActiveTask = true;
  void _addTask(String task){
    setState(() {
      tasks.add(
        {
         'task':task,
          'completed':false,
        }

      );
      Navigator.pop(context);
    });
  }
  void editTask(int index,String updateTask){
    setState(() {
      tasks[index]['task']=updateTask;
      Navigator.pop(context);
    });
  }
  void _showTaskDialog({int ?index}){
    TextEditingController _taskController =TextEditingController(
      text: index!=null?tasks[index]['task']:''
    );

    showDialog(context: context, builder: (context)=>AlertDialog(
      title: Text(index!=null? 'Edit Task' :'Add Task'),
      content: TextField(
        controller: _taskController,
        decoration: InputDecoration(
            hintText: 'Enter Task'
        ),
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancel')),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: StadiumBorder()
            ),
            onPressed: (){
              if(_taskController.text.trim().isNotEmpty){
                if(index!=null){
                  editTask(index,_taskController.text);

                }else{
                  _addTask(_taskController.text);
                }

              }
            }, child: Text('save'))
      ],
    ));
  }
  void toggleTaskStatus(int index){
    setState(() {
      tasks[index]['completed'] =!tasks[index]['completed'];
    });
  }
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }


  int get activeCount => tasks.where((task) => !task['completed']).length;
  int get completedCount => tasks.where((task) => task['completed']).length;
  @override
  Widget build(BuildContext context) {
    List<Map<String,dynamic>> filterTasks = tasks.where((task) => task['completed'] != showActiveTask).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text('ToDo App',style: TextStyle(color: Colors.white),),
      ),
      body: Column(

        children: [
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: (){
                  setState(() {
                    showActiveTask =true;
                  });
                },
                child: Card(
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.orangeAccent,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                          )
                        ]
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        children: [
                          Text(activeCount.toString(),
                            style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),),
                          Text('Active',style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w500,
                          ),)
                
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                  setState(() {
                    showActiveTask= false;
                  });
                },
                child: Card(
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                          )
                        ]
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        children: [
                          Text(completedCount.toString(),style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),),
                          Text('Completed',style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w500,
                          ),)

                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
                itemCount: filterTasks.length ,
                itemBuilder: (context,index){
                  return Dismissible(
                    key: Key(UniqueKey().toString()),
                    background: Container(
                      color: Colors.green,
                      child: Icon(Icons.check_box,color: Colors.white,),
                    ),
                    secondaryBackground: Container(
                      color: Colors.redAccent,
                      child: Icon(Icons.delete,color: Colors.white,),
                    ),
                    onDismissed: (direction) {
                      int taskIndex = tasks.indexOf(filterTasks[index]);
                      if (direction == DismissDirection.startToEnd) {
                        // mark as complete
                        toggleTaskStatus(taskIndex);
                      } else {
                        // delete task
                        deleteTask(taskIndex);
                      }
                    },

                    child: Card(
                      child: ListTile(
                        title: Text(
                            filterTasks[index]['task'],
                          style: TextStyle(
                              fontSize: 16,
                              decoration: filterTasks[index]['completed']
                                  ?TextDecoration.lineThrough:null),

                        ),
                        leading: Checkbox(
                          shape: CircleBorder(),
                          value: filterTasks[index]['completed'],
                          onChanged: (value)=>toggleTaskStatus(index),
                          
                        ),
                        trailing: IconButton(
                            onPressed: ()=>_showTaskDialog(index: index),
                            icon: Icon(Icons.edit)),
                      ),
                    ),
                  );
                }),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()=>_showTaskDialog(),
        child: Icon(Icons.add),
      ),

    );
  }
}
