// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'Product.dart';

class DetailedPage extends StatefulWidget {
  final Product product;
  final String heroTag;

  const DetailedPage({super.key, required this.product, required this.heroTag});

  @override
  State<DetailedPage> createState() => _DetailedPageState();
}

class _DetailedPageState extends State<DetailedPage> {
  bool isFavourite = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return PopScope(
      canPop: false,
      child: Scaffold(

        appBar: AppBar(
          title: Text(product.title),
          automaticallyImplyLeading: false,
          centerTitle: true,
          leading: Hero(
            tag: 'back_button', 
            child: IconButton(
              onPressed: () => Navigator.pop(context), 
              icon: const Icon(Icons.arrow_back_ios_rounded),
            )
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Hero(
                  tag: widget.heroTag,
                  child: Icon(product.icon, size: 220),
                ),
              ),

              const SizedBox(height: 16),

              Text(product.description),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() => isFavourite = !isFavourite);
                      },
                      child: Text(
                        isFavourite
                            ? 'Добавлено в избранное'
                            : 'Добавить в избранное',
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  IconButton(
                    onPressed: () {
                      setState(() => isFavourite = !isFavourite);
                    },
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? Colors.red : Colors.grey,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
