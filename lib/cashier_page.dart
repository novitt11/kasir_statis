import 'package:flutter/material.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  final TextEditingController searchController = TextEditingController();

  int _totalItem = 0;
  int _totalHarga = 0;

  List<Map<String, dynamic>> products = [
    {
      "name": "Mie Sedap",
      "price": 3000,
      "stock": 9,
      "image": "assets/images/miesedap.jpg",
      "qty": 0,
    },
    {
      "name": "teh",
      "price": 5000,
      "stock": 18,
      "image": "assets/images/teh.jpg",
      "qty": 0,
    },
    {
      "name": "kopi",
      "price": 1500,
      "stock": 2,
      "image": "assets/images/kopi.jpg",
      "qty": 0,
    },
    {
      "name": "kecap",
      "price": 2000,
      "stock": 12,
      "image": "assets/images/kecap.jpg",
      "qty": 0,
    },
  ];

  void updateQty(int index, bool isTambah) {
    setState(() {
      if (isTambah) {
        products[index]["qty"]++;
        _totalItem++;
        _totalHarga += products[index]["price"] as int;
      } else {
        if (products[index]["qty"] > 0) {
          products[index]["qty"]--;
          _totalItem--;
          _totalHarga -= products[index]["price"] as int;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Cashier App",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Text(
                  "Semoga harimu menyenangkan :)",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),

                /// SEARCH
                TextFormField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: "Cari produk...",
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// LIST PRODUCT
                Expanded(
                  child: ListView.separated(
                     padding: const EdgeInsets.only(bottom: 100),
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            /// IMAGE
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: AssetImage(product["image"]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            /// INFO
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product["name"],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text("Stock = ${product["stock"]}"),
                                  Text("Rp. ${product["price"]}"),
                                ],
                              ),
                            ),

                            /// BUTTON QTY
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () =>
                                      updateQty(index, false),
                                  icon: const Icon(Icons.remove_circle),
                                  color: Colors.red,
                                ),
                                Text("${product["qty"]}"),
                                IconButton(
                                  onPressed: () =>
                                      updateQty(index, true),
                                  icon: const Icon(Icons.add_circle),
                                  color: Colors.green,
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        
          /// CHECKOUT BUTTON
          Align(
            alignment: Alignment.bottomCenter,
            child: InkWell(
              child: Container(
                margin: const EdgeInsets.all(20),
                height: 55,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total ($_totalItem item) = Rp. $_totalHarga",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}