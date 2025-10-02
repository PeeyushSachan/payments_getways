import 'package:flutter/material.dart';
// पैकेज को इम्पोर्ट करें
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'PayPal Test',
      home: PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // यहाँ अपनी Sandbox Credentials डालें जो आपने Step 1 में कॉपी की थीं
  final String _clientId = "AZVjIhWpIOhjCdW7kzmPqogo2hcC6rrQ2f2CaWMqXRwULXH3xU9XEq6q_18bMEkOFR7kZ2QUUFkKbRt5";
  final String _secretKey = "EDaQQcSZsb2Pvooihb9Ngcdj7jvJqz8uzSQoK3hNEAiHQKxqtddatgamS2_L3w2sStjH1SdpkX7YJGl3";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PayPal Payment Test"),
      ),
      body: Center(
        child: TextButton(
          onPressed: () {
            // Pay Now बटन पर क्लिक करने पर यह नेविगेट करेगा
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (BuildContext context) => PaypalCheckoutView(
                  sandboxMode: true, // टेस्टिंग के लिए true रखें
                  clientId: _clientId,
                  secretKey: _secretKey,
                  transactions: const [
                    {
                      "amount": {
                        "total": '10.00', // पेमेंट की राशि
                        "currency": 'USD', // करेंसी
                        "details": {
                          "subtotal": '10.00',
                          "shipping": '0',
                          "shipping_discount": 0
                        }
                      },
                      "description": "यह एक टेस्ट पेमेंट है।", // पेमेंट का विवरण
                      "item_list": {
                        "items": [
                          {
                            "name": "Test Item",
                            "quantity": 1,
                            "price": '10.00',
                            "currency": 'USD'
                          },
                        ],
                      }
                    }
                  ],
                  note: "Contact us for any questions on your order.",
                  
                  // पेमेंट सफल होने पर
                  onSuccess: (Map params) async {
                    print("onSuccess: $params");
                    // यहाँ आप अपनी ऐप में वापस आकर सक्सेस मैसेज दिखा सकते हैं
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Payment Successful!"))
                    );
                    Navigator.pop(context); // पेमेंट स्क्रीन को बंद करें
                  },
                  
                  // पेमेंट यूजर द्वारा कैंसिल करने पर
                  onCancel: () {
                    print('onCancel');
                    // यहाँ आप यूजर को बता सकते हैं कि पेमेंट कैंसिल हो गया है
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Payment Cancelled"))
                    );
                    Navigator.pop(context); // पेमेंट स्क्रीन को बंद करें
                  },
                  
                  // कोई एरर आने पर
                  onError: (error) {
                    print("onError: $error");
                     // यहाँ आप एरर मैसेज दिखा सकते हैं
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: $error"))
                    );
                    Navigator.pop(context); // पेमेंट स्क्रीन को बंद करें
                  },
                ),
              ),
            );
          },
          style: TextButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: const BeveledRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(1),
              ),
            ),
          ),
          child: const Text('Pay Now'),
        ),
      ),
    );
  }
}