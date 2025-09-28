import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IcecreamView extends StatelessWidget {
  const IcecreamView({super.key});

  Future<Map<String, dynamic>> loadIcecreams() async {
    final rawIcecreams = await rootBundle.loadString("assets/icecream.json");
    await Future.delayed(const Duration(seconds: 1));
    final decodedIcecreams = jsonDecode(rawIcecreams);
    return decodedIcecreams; //Future<Map<String, dynamic>>

    // print(decodedIcecreams);
    // setState(() {
    //   //hamre ui ko rebuild karo//
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "icecreams",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            "We have something yummy for you",
            style: Theme.of(context).textTheme.bodySmall!,
          ),
          //text ka theme chahiye jo hamre wale theme se match kare
          Expanded(
            child: Center(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.center, //har tarap se centre ho jayega
                mainAxisAlignment:
                    MainAxisAlignment.center, //har tarap se centre
                children: [
                  FutureBuilder(
                    future: loadIcecreams(),
                    builder: (context, snapshot) {
                      /////circle icon ///
                      if (snapshot.connectionState == ConnectionState.done) {
                        final icecreams = snapshot.data as Map<String, dynamic>;
                        return  Text(icecreams["icecreams"][0]["flavor"]);
                      } else {
                        return const Center(
                          child: CircularProgressIndicator.adaptive(),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
