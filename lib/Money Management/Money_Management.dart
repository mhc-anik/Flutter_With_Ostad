import 'package:flutter/material.dart';

class MoneyManagement extends StatefulWidget {
  const MoneyManagement({super.key});

  @override
  State<MoneyManagement> createState() => _MoneyManagementState();
}

class _MoneyManagementState extends State<MoneyManagement>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Map<String, dynamic>> _Expanse = [];
  List<Map<String, dynamic>> _Income = [];

  double get totalExpanse => _Expanse.fold(0, (sum, item) => sum + item['amount']);
  double get totalIncome => _Income.fold(0, (sum, item) => sum + item['amount']);
  double get balance => totalIncome - totalExpanse;


  void _addEntry(String title, double amount, DateTime date, bool isIncome) {
    setState(() {
      if (isIncome) {
        _Income.add({"title": title, "amount": amount, "date": date});
      } else {
        _Expanse.add({"title": title, "amount": amount, "date": date});
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _showFABOption(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  Navigator.pop(context);
                  _showForm(isIncome: true);
                },
                child: Text("Add Earning"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.pop(context);
                  _showForm(isIncome: false);
                },
                child: Text("Add Expanse"),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showForm({required bool isIncome}) {
    TextEditingController titleController = TextEditingController();
    TextEditingController amountController = TextEditingController();
    DateTime entryDate = DateTime.now();
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                isIncome ? "Add Income" : "Add Expanse",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Amount",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty &&
                        amountController.text.isNotEmpty) {
                      _addEntry(
                        titleController.text,
                        double.parse(amountController.text),
                        entryDate,
                        isIncome,
                      );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isIncome ? Colors.green : Colors.red,
                  ),
                  child: Text(
                    isIncome ? "Add Income" : "Add Expanse",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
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
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          "Money Management",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              icon: Icon(
                Icons.account_balance_wallet,
                color: Colors.white,
                size: 40,
              ),
              child: Text(
                "Income",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Tab(
              icon: Icon(
                Icons.monetization_on_rounded,
                color: Colors.white,
                size: 40,
              ),
              child: Text(
                "Expanse",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSummayCard(
                title: "Income",
                value: totalIncome,
                color: Colors.green,
              ),
              _buildSummayCard(title: "Expanse", value: totalExpanse, color: Colors.red),
              _buildSummayCard(
                title: "Balance",
                value: balance,
                color: Colors.blue,
              ),
            ],
          ),

          Expanded(
            child: TabBarView(
                controller: _tabController,
                children: [
              _buidList(_Income, Colors.green, true),
              _buidList(_Expanse, Colors.red, false),
            ]),
          )
          
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFABOption(context),
        child: Icon(Icons.add, color: Colors.blueAccent),
      ),
    );
  }
}

Widget _buildSummayCard({
  required String title,
  required double value,
  required Color color,
}) {
  return Card(
    color: color,
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            value.toString(),
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  );
}

Widget _buidList(List<Map<String, dynamic>> items, Color color, bool isIncome) {
  return ListView.builder(
    itemCount: items.length,
    itemBuilder: (context, index) {
      return Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(isIncome ? Icons.account_balance_wallet : Icons.monetization_on_rounded),
          ),
          title: Text((items[index]['title'])),
          subtitle: Text(items[index]["date"].toString()),
          trailing: Text(
            "Taka ${items[index]['amount']}",
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      );
    },
  );
}
