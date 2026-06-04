import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: (){
          showModalBottomSheet(context: context, builder: (context){
            return MyBottomSheet();

          },showDragHandle: true,isScrollControlled: true);
        }, child: Text('Open',style: TextStyle(color: Colors.black),)),
      ),
    );
  }
}



class MyBottomSheet extends StatefulWidget {
  const MyBottomSheet({super.key});

  @override
  State<MyBottomSheet> createState() => _MyBottomSheetState();
}

class _MyBottomSheetState extends State<MyBottomSheet> {
    final Color primary=Color(0xff0B103A);
    final Color secondary=Color(0xff3C4061);
  @override
  Widget build(BuildContext context) {
    final data=[{
      'title':'Card Number',
      'val':"xxxxxx3434"
    },
    {
      'title':'Time',
      'val':" 6 May 2025 | 3:42 PM"
    },  {
      'title':'Device ID',
      'val':"XYZ123"
    },  {
      'title':'Corporate Name',
      'val':"Alaan Technologies LLC"
    },
    ];
    return Expanded(
      child: Container(
        padding: const .symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: .circular(24)
        ),
        child: Column(
          children: [
            SizedBox(height: 20,),
            SvgPicture.asset('assets/Frame 1321318538.svg',),
            const SizedBox(height: 20,),
            Text('Did you add this card to <Apple/Google Wallet Name>',style: TextStyle(fontSize: 20,fontWeight: .w600,color: primary),),
            const SizedBox(height: 16,),
            Text('To start spending with this card, confirm that you added it to <Apple/Google Wallet Name>.',style: TextStyle(fontSize: 12,fontWeight: .w400,color: secondary),),
            SizedBox(height: 20,),
            Padding(padding: const .symmetric(vertical: 14,horizontal: 16),
            child: Column(
              children: data.map((d)=>_detailRow(d['title'], d['val'])).toList(),
            )
              ,),
            SizedBox(height: 16,),
            Padding(padding: const .symmetric(horizontal: 24),
              child: MyButton(onSwap: (){
                print('swapped');
              })
              ),
            SizedBox(height: 16,),
            GestureDetector(
              onTap: (){
                //ToDO:
              },
                child: Text('No, it was not me',style: TextStyle(fontSize: 14,fontWeight: .w500,color: Color(0xff755EB8)),)),
            const SizedBox(height: 20,),
      
          ],
        ),
      ),
    );
  }


  Widget _detailRow(String? title,String? val){
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(title??'N/A',style: TextStyle(fontSize: 10,fontWeight: .w400,color: secondary),),
        Text(val??'N/A',style: TextStyle(fontSize: 12,fontWeight: .w500,color: secondary),),

      ],
    );
  }
}


class MyButton extends StatefulWidget {
  final VoidCallback onSwap;
  const MyButton({super.key,required this.onSwap});

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  bool completed=false;
  double pos=0;
  @override

  Widget build(BuildContext context) {
    return  LayoutBuilder(
      builder: (context,constraints){
        final maxWidth=constraints.maxWidth;

        return Container(
          height: 64,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: completed ? const Color(0xffE8F5E9) : const Color(0xffEEEEF5),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Text(
                  completed ? "Confirmed" : 'Slide to confirm',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: completed ? const Color(0xff5FAD56) : const Color(0xff0B103A),
                    letterSpacing: 0.2,
                  ),
                ),
              ),

              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                left: completed ? maxWidth - 56 - 4 : pos.clamp(0.0, maxWidth - 56 - 8),
                top: 0,
                bottom: 0,
                child: GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    if (completed) return;
                    setState(() {
                      pos = (pos + details.delta.dx).clamp(0.0, maxWidth - 56 - 8);
                    });
                  },
                  onHorizontalDragEnd: (_) {
                    if (pos > maxWidth * 0.7) {
                      setState(() {
                        completed = true;
                      });
                      widget.onSwap();
                    } else {
                      setState(() {
                        pos = 0;
                      });
                    }
                  },
                  child: _swapContainer(completed),
                ),
              ),
            ],
          ),
        );
      },

    );
  }



  Widget _swapContainer(bool completed) {
    return Center(
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: completed
                ? [const Color(0xff1B4332), const Color(0xff5FAD56)]
                : [const Color(0xff0B103A), const Color(0xff755EB8)],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: completed
                  ? const Color(0xff5FAD56).withOpacity(0.35)
                  : const Color(0xff755EB8).withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.keyboard_double_arrow_right,
          size: 22,
          color: Colors.white,
        ),
      ),
    );
  }
}
