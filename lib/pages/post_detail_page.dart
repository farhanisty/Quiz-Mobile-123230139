import 'package:flutter/material.dart';
import 'package:kuis_139/model/post.dart';

class PostDetailPage extends StatelessWidget{
  final Post post;

  const PostDetailPage({super.key, required this.post});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Post Detail", 
          style: TextStyle(
            fontSize: 16, 
            fontWeight: 
            FontWeight.bold
          )
        ),
      ),
      body: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16,),
                AspectRatio(
                  aspectRatio: 1/1,
                  child: Image.network(
                    post.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if(loadingProgress == null) {
                        return child;
                      }

                      return Center(
                        child: CircularProgressIndicator()
                      );
                    },
                  )
                ),
                SizedBox(height: 24,),
                Text(post.username),
                SizedBox(height: 12,),
                Container(height: 1, width: double.infinity, color: Colors.grey,),
                SizedBox(height: 12,),
                Text(post.title, style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 12,),
                Text(post.content),
                SizedBox(height: 12,),
                Container(height: 1, width: double.infinity, color: Colors.grey,),
                SizedBox(height: 12,),
                Text("komentar", style: TextStyle(fontWeight: FontWeight.bold)),
                Expanded(
                  child: ListView.separated(
                        itemBuilder: (context, index) {
                          return Text(post.comments[index]);
                        }, 
                        separatorBuilder: (context, index) {
                          return SizedBox(
                            height: 8
                          );
                        }, 
                        itemCount: post.comments.length
                    )
                )
                // Column(
                //   children: [
                //     Expanded(
                //       child: ListView.separated(
                //         itemBuilder: (context, index) {
                //           return Text("hello");
                //         }, 
                //         separatorBuilder: (context, index) {
                //           return SizedBox(
                //             height: 8
                //           );
                //         }, 
                //         itemCount: 3
                //     ))
                //   ],
                // )
              ],
            ),
          ),
      ),
    );
  }
  
}