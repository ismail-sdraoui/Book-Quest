import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter/services.dart';

class BookReader extends StatefulWidget {
  final String pdfUrl;
  final String title;
  final String author;

  const BookReader(
      {Key? key,
      required this.pdfUrl,
      required this.title,
      required this.author})
      : super(key: key);

  @override
  _BookReaderState createState() => _BookReaderState();
}

class _BookReaderState extends State<BookReader> {
  late PdfViewerController _pdfViewerController;
  bool _isHorizontal = false;
  int _currentPage = 1;
  int _totalPages = 0;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
    // Enter full-screen mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    // Exit full-screen mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _toggleReadingMode() {
    setState(() {
      _isHorizontal = !_isHorizontal;
    });
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20.0)),
          ),
          child: Wrap(
            children: [
              Container(
                decoration: BoxDecoration(
                  color:
                      Theme.of(context).colorScheme.primary, // Background color
                  borderRadius: BorderRadius.circular(15.0), // Rounded edges
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.0), // Adjust padding as needed
                  leading: Icon(
                    _isHorizontal
                        ? Iconsax.arrow_swap
                        : Iconsax.arrow_swap_horizontal,
                    color: Theme.of(context)
                        .colorScheme
                        .inversePrimary, // Adjust icon color to contrast with the background
                  ),
                  title: Text(
                    'Toggle Reading Mode',
                    style: TextStyle(
                      color: Theme.of(context)
                          .colorScheme
                          .inversePrimary, // Text color to contrast with the background
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _toggleReadingMode();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.title,
                style: GoogleFonts.almarai(
                  textStyle: TextStyle(
                    fontSize: 16.5, // Adjust the font size as needed
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context)
                        .colorScheme
                        .inversePrimary, // Adjust text color if needed
                  ),
                )),
            const SizedBox(height: 4), // Space between title and subtitle
            Text('للكاتب ${widget.author}', // Replace with your actual text
                style: GoogleFonts.almarai(
                  textStyle: TextStyle(
                    fontSize: 12, // Adjust the font size for the small text
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                )),
          ],
        ),
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .inversePrimary
                  .withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: IconButton(
              iconSize: 18,
              icon: Icon(Iconsax.arrow_left_2,
                  color: Theme.of(context).colorScheme.inversePrimary),
              onPressed: () {
                Navigator.pop(context);
                SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
              },
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .inversePrimary
                    .withOpacity(0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: IconButton(
                iconSize: 15,
                icon: Icon(Iconsax.more,
                    color: Theme.of(context).colorScheme.inversePrimary),
                onPressed: _showBottomSheet,
              ),
            ),
          ),
        ],
      ),
      body: SfPdfViewer.network(
        maxZoomLevel: 6,
        widget.pdfUrl,
        controller: _pdfViewerController,
        pageLayoutMode: _isHorizontal
            ? PdfPageLayoutMode.single
            : PdfPageLayoutMode.continuous,
        onDocumentLoaded: (PdfDocumentLoadedDetails details) {
          setState(() {
            _totalPages = details.document.pages.count;
          });
        },
        onPageChanged: (PdfPageChangedDetails details) {
          setState(() {
            _currentPage = details.newPageNumber;
          });
        },
      ),
      bottomNavigationBar: BottomAppBar(
        height: 60,
        color: Theme.of(context).colorScheme.primary.withOpacity(0.9),
        shape: const CircularNotchedRectangle(),
        child: SizedBox(
          height: 20,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 0), // Adjust padding as needed
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Iconsax.save_2,
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 21,
                      ),
                      onPressed: () {},
                    ),
                    const SizedBox(width: 20), // Space between icons
                    IconButton(
                      icon: Icon(
                        Iconsax.message,
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 21,
                      ),
                      onPressed: () {},
                    ),
                    const SizedBox(width: 20), // Space between icons
                    IconButton(
                      icon: Icon(
                        Iconsax.heart,
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 21,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize
                      .min, // Ensure the row takes only as much space as needed
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '$_currentPage',
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .inversePrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          TextSpan(
                            text: ' of $_totalPages',
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .tertiary
                                    .withOpacity(0.7),
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Iconsax.arrow_right_1,
                        color: Theme.of(context).colorScheme.inversePrimary,
                      ),
                      onPressed: () {
                        if (_currentPage < _totalPages) {
                          _pdfViewerController.nextPage();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
