import 'package:flutter/material.dart';
import 'package:frontend/components/appBAr.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBars(),
      ),
      
      body:  Center(
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'gabbageFolder/blshoplogo-bg.PNG',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                //create the transition or side sliding buttons to allow image changes within some time.
                
                const Text(
                  'Welcome to the Home Screen!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Navigate to another screen or perform an action
                  },
                  child: const Text('Go to Next Screen'),
                ),
              ],
            ),
          ),
        )
      ),
    );
  }
}

class CircularDotSwitcher extends StatefulWidget {
  const CircularDotSwitcher({supper.key});

  @override
  State<CircularDotSwitcher> createState() => _CircularDotSwitcherState();
}

class _CircularDotSwitcherState extends State<CircularDotSwitcher> {
  //track which buttton is currently active
  int _selectedIndex = 0;

  //Content to displayu for each button
  final List<String> _contents = [
    'button one',
    'button two',
    'button three',
  ];

  @override
  // TODO: implement context
  Widget build(BuildContext context){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //1. Dynamic content area
        Container(
          height: 150,
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _contents[_selectedIndex],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 16
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_contents.length, (index){
              bool isSelected = _selectedIndex == index;

              return GestureDetector(
                onTop: () {
                  setState( (){
                    _selectedIndex = index; //move the field to the tap button
                  });
                };
                child: AnimatedContent(
                  duration: const Duration(
                    miliseconds: 250,
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    //fill if selected, transparent if not seleccted
                    color: isSelected ? Colors.blue: Colors.transparent,
                    border: Border.all(
                      color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
              )
            }),
          )
        )
      ],
    );
  }
}



