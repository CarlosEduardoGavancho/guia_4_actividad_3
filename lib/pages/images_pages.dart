import "package:flutter/material.dart";
class ImagePages extends StatefulWidget {
  final String url;
  const ImagePages({super.key, required this.url});

  @override
  State<ImagePages> createState() => _ImagePagesState();
}

class _ImagePagesState extends State<ImagePages> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: (){
              Navigator.pop(context);
            }, icon: const Icon(Icons.arrow_back, color: Colors.white,)),
            Hero(
              tag: widget.url,
              child: Image.network(widget.url)),
            const Divider()
          ],
        )
      ),
    );
  }
}