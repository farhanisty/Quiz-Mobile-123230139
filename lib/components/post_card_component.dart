import 'package:flutter/material.dart';
import 'package:kuis_139/model/post.dart';

class PostCardComponent extends StatelessWidget{
  final Post post;
  const PostCardComponent({super.key, required this.post});
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {  },
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("User"),
          SizedBox(height: 8,),
          Image.network(post.imageUrl),
          SizedBox(height: 8,),
          Text(post.title,
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),),
          Text(post.content),
          SizedBox(height: 8,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 16,
                children: [
                  OutlinedButton(onPressed: () {}, child: Row(children: [Icon(Icons.arrow_upward),Text("Upvote")],)),
                  OutlinedButton(onPressed: () {}, child: Row(children: [Icon(Icons.arrow_downward),Text("Downvote")],)),
                ],
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.chat)),
            ],
          )
        ],
      ),
      )
    );
  }
  
}