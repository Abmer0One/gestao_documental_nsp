import 'package:flutter/material.dart';

class BookCover extends StatelessWidget {
  final String coverUrl;

  const BookCover({Key? key, required this.coverUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 225,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child:
          coverUrl.isNotEmpty
              ? ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  "https://scontent.flad8-1.fna.fbcdn.net/v/t39.30808-6/279012937_117559500921020_636407872746803587_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeElXffPl0uH8YaKDCr1DWGmtxHnRH3o7qy3EedEfejurDyymSE82lFQr0P1M8pQWX-O8H9g26ZrCcReocxLDlKk&_nc_ohc=FApYc93DfOIQ7kNvwGkPnWI&_nc_oc=AdlNI4CteLq7_NgEbvNDcY_XXguiOQxNGsJYPs5RGxNNw3KUNrFJdXUmUPULoZLw5QI&_nc_zt=23&_nc_ht=scontent.flad8-1.fna&_nc_gid=4UEdgwYc_qyrX17nsPYU0w&oh=00_AfU7CJzP-rrzlsDhYUHutmd0CFCH3PAC8glfWooM9ulrCA&oe=68A0C5B6",
                  fit: BoxFit.cover,
                ),
              )
              : const Icon(Icons.book, size: 50, color: Colors.grey),
    );
  }
}
