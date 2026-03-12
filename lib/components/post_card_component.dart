import 'package:flutter/material.dart';
import 'package:kuis_139/model/post.dart';
import 'package:kuis_139/pages/post_detail_page.dart';

class PostCardComponent extends StatelessWidget{
  final Post post;
  const PostCardComponent({super.key, required this.post});
  
  @override
  Widget build(BuildContext context) {
    return Card(    
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            InkWell(
              onTap: () { 
                Navigator.push(context, MaterialPageRoute(builder: 
                  (context) {
                    return PostDetailPage(post: post);
                  }
                ));
              },
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post.username),
                SizedBox(height: 8,),
                AspectRatio(
                  aspectRatio: 16/9,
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
                SizedBox(height: 8,),
                Text(post.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                Text(post.content),
                SizedBox(height: 8,),
                
              ],
            ),
            ),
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