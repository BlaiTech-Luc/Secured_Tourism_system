import "package:flutter/material.dart";

class AppBars extends StatelessWidget {
  const AppBars({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        //const automaticallyImplyLeading: false, 
        flexibleSpace: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0
            ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              const Icon(
                Icons.menu, 
                color: Colors.black,
                ),
              
              const Expanded(
                child: Text(
                  'skip',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 18
                      ),
                    ),
                  ),
                ],
              ),
          ),
      ),
    );
  }
}