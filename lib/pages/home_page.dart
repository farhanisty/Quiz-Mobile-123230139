import 'package:flutter/material.dart';
import 'package:kuis_139/components/post_card_component.dart';
import 'package:kuis_139/model/post.dart';

class HomePage extends StatelessWidget{
  final String username;
  const HomePage({super.key, required this.username});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 12,
              ),
              Text(
                "Welcome ${username}!",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: dummyPosts.length,
                  itemBuilder: (contenxt, index) {
                    return PostCardComponent(post: dummyPosts[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: 8
                    );
                  },
                ),
              )
              
            ],
          ),
        )
      ),
    );
  }

  
}