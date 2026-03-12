import 'package:flutter/material.dart';
import 'package:kuis_139/model/post.dart';
import 'package:kuis_139/pages/post_detail_page.dart';

class PostCardComponent extends StatefulWidget{
  final Post post;
  const PostCardComponent({super.key, required this.post});

  @override
  State<PostCardComponent> createState() => _PostCardComponentState();
}

class _PostCardComponentState extends State<PostCardComponent> {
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
                    return PostDetailPage(post: widget.post);
                  }
                ));
              },
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.post.username),
                SizedBox(height: 8,),
                AspectRatio(
                  aspectRatio: 16/9,
                  child: Image.network(
                    widget.post.imageUrl,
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
                Text(widget.post.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                Text(widget.post.content),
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
                        OutlinedButton(onPressed: () { 
                          setState(() {
                            if(!widget.post.isUpvotes) {
                              if(widget.post.isDownvotes) {
                                widget.post.downvotes -= 1;
                                widget.post.isDownvotes = false;
                              }
                              widget.post.upvotes += 1;
                              widget.post.isUpvotes = true;
                            }
                          }); 
                        },child: Row(children: [Icon(Icons.arrow_upward, color: widget.post.isUpvotes ? Colors.orange : Colors.black,),Text(widget.post.upvotes.toString(), style: TextStyle(color: widget.post.isUpvotes ? Colors.orange : Colors.black))],)),
                        OutlinedButton(onPressed: () {
                          setState(() {
                              if(!widget.post.isDownvotes) {
                                if(widget.post.isUpvotes) {
                                  widget.post.upvotes -= 1;
                                  widget.post.isUpvotes = false;
                                }

                                widget.post.downvotes += 1;
                                  widget.post.isDownvotes = true;
                                
                              }
                          }); 
                        },child: Row(children: [Icon(Icons.arrow_downward, color: widget.post.isDownvotes ? Colors.blue : Colors.black,),Text(widget.post.downvotes.toString(), style: TextStyle(color: widget.post.isDownvotes ? Colors.blue : Colors.black))],)),
                      ],
                    ),
                    IconButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: 
                        (context) {
                          return PostDetailPage(post: widget.post);
                        }
                      ));
                    }, icon: Icon(Icons.chat)),
                  ],
                )
          ],
        ),
      )
    );
  }
}