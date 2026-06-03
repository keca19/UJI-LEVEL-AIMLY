import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  bool isLoaded = false;

  final PageController _controller = PageController();

  int currentIndex = 0;

  final List onboardingData = [

    {
      "image": "assets/images/onboard1.png",
      "title": "Atur tugas dan deadline\ndengan mudah",
      "subtitle":
          "Aimly membantu fokus mengerjakan\ntugas tepat waktu",
    },

    {
      "image": "assets/images/onboard2.png",
      "title": "Jangan lewatkan\ndeadline penting",
      "subtitle":
          "Dapatkan pengingat otomatis\nsebelum deadline tiba",
    },

    {
      "image": "assets/images/onboard3.png",
      "title": "Selesaikan tugas\nlebih teratur",
      "subtitle":
          "Tandai tugas yang sudah selesai\ndengan praktis",
    },

  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {

      Future.delayed(const Duration(milliseconds: 150), () {

        if (mounted) {
          setState(() {
            isLoaded = true;
          });
        }

      });

    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    precacheImage(
      const AssetImage("assets/images/onboard1.png"),
      context,
    );

    precacheImage(
      const AssetImage("assets/images/onboard2.png"),
      context,
    );

    precacheImage(
      const AssetImage("assets/images/onboard3.png"),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(

        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 700),
          opacity: isLoaded ? 1 : 0,

          child: Column(

            children: [

              Expanded(

                child: PageView.builder(

                  controller: _controller,

                  physics: const BouncingScrollPhysics(),

                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },

                  itemCount: onboardingData.length,

                  itemBuilder: (context, index) {

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 15,
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [

                          Flexible(
                            flex: 4,

                            child: Image.asset(
                              onboardingData[index]["image"],
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            onboardingData[index]["title"],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5A3E2B),
                              height: 1.3,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            onboardingData[index]["subtitle"],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                              height: 1.5,
                            ),
                          ),

                        ],
                      ),
                    );

                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: List.generate(
                  onboardingData.length,

                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),

                    width: currentIndex == index ? 20 : 8,
                    height: 8,

                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? const Color(0xFF8B5E3C)
                          : Colors.grey.shade300,

                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),

                child: SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B5E3C),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () {

                      if (currentIndex == onboardingData.length - 1) {

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );

                      } else {

                        _controller.nextPage(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                        );

                      }

                    },

                    child: Text(
                      currentIndex == onboardingData.length - 1
                          ? "Mulai"
                          : "Selanjutnya",

                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }
}