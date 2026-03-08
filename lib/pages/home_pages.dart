import 'package:flutter/material.dart';
import 'package:guia_4_actividad_3/data/images_data.dart';
import 'package:guia_4_actividad_3/pages/images_pages.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuestra Galería'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
      ),
      body: GridView.extent(
        maxCrossAxisExtent: 150.0,
        padding: const EdgeInsets.all(5.0),
        mainAxisSpacing: 5.0,
        crossAxisSpacing: 5.0,
        children: _imagesList,
      ),
    );
  }

  List<Widget> get _imagesList {
      List<Widget> _listImages = [];
      for (var image in images) {
        _listImages.add(GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ImagePages(url: image),
              ),
            );
          },
          child: Hero(
            tag: image,
            child: Image.network(image, fit: BoxFit.cover))));
        
      }
      return _listImages;
  }
}