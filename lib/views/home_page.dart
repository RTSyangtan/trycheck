import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constant/options.dart';
import '../provider/provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context,ref) {
    final color = ref.watch(Providers.colorProvider);
    return Scaffold(
      appBar: AppBar(title: Text('data'),backgroundColor: Colors.deepPurple,),
      body: ListView(
        children: [
          Center(child: Text(theMap['question'],style: TextStyle(fontSize: 40),)),
          SizedBox(
            height: 1000,
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: theMap['options'].length,
                itemBuilder: (context,index){
                  return Column(
                    children: [
                      InkWell(
                        onTap:(){
                          if(theMap['answer']==index){

                          }else{

                          }
                        },
                        child: Container(
                          height: 60,
                          width: double.infinity,
                          color: Colors.amber,
                          child: Center(child: Text(theMap['options'][index])),
                        ),
                      ),
                      SizedBox(height: 10,)
                    ],
                  );
                },),
          ),
        ],
      ),
    );
  }
}
