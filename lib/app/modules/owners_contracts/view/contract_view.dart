import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class ContractView extends StatelessWidget {
  final String url;

  const ContractView({Key? key, required this.url}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
      ),
      body: SfPdfViewer.network(url),
    );
  }
}
