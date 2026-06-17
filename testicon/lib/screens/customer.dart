import 'package:flutter/material.dart';
import 'package:testicon/models/customer_model.dart';
import '../services/databaseservices.dart';

class Customer extends StatefulWidget {
  const Customer({super.key});

  @override
  State<Customer> createState() => _CustomerState();
}

class _CustomerState extends State<Customer> {
  //controller for form input
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  // customers list
  List<CustomerModel> customers = [];

  Future<void> loadCustomers() async{
    try{
      final data = await Databaseservices().cusGetAll() ;
      // print('Customer count ${data.length}');R
      setState(() {
        customers = data;
      });
    }catch(e){
      print(e);
    }
  }

  CustomerModel ? editingCustomer;

  @override
  void initState(){
    super.initState();
    loadCustomers();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('Customer Management'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16.0),
              margin: EdgeInsets.all(16.0),
              alignment: Alignment.center,
              color: const Color.fromARGB(255, 246, 228, 228),
              width: double.infinity,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Enter Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: nameController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Enter Phone',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: phoneController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Enter Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: emailController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () async {
                      if(editingCustomer == null){
                        CustomerModel c = CustomerModel(
                          id: 0, 
                          name: nameController.text, 
                          email: emailController.text, 
                          phone: phoneController.text
                        );

                        await Databaseservices().cusSave(c);
                      // print('customer id ${id}');
                      }else{
                        CustomerModel c = CustomerModel(
                          id: editingCustomer!.id, 
                          name: nameController.text, 
                          email: emailController.text, 
                          phone: phoneController.text
                        );
                        await Databaseservices().cusUpdate(c);
                      }

                      nameController.clear();
                      emailController.clear();
                      phoneController.clear();

                      await loadCustomers();
                    }, 
                    child: Text(editingCustomer == null ? 'Add Customer': 'Edit Customer')
                    ),
                  )
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount:  customers.length, //fix count for temporary
                itemBuilder:(context, index) {
                  final c = customers[index];
                  return ListTile(
                    title: Text(c.name,style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.phone),
                        Text(c.email)
                      ],
                    ),
                    trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: (){
                            setState(() {
                              editingCustomer = c;
                              nameController.text = c.name;
                              phoneController.text = c.phone;
                              emailController.text = c.email;
                            });
                            
                          }, 
                          icon: Icon(Icons.edit)
                          ),
                          // SizedBox(width: 5.0,),
                          IconButton(onPressed: () async{
                            await Databaseservices().cusDelete(c.id);
                            await loadCustomers();
                          }, 
                          icon: Icon(Icons.delete)
                          ),
                        ],
                    )
                  );
                },
              )
            )
          ],
        ),
      ),
    );
  }
}