import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const AddressApp());
}

class AddressApp extends StatelessWidget {
  const AddressApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Address App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PagInicial(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ApiConfig {
  static const String baseeUrl =
      "https://easy-address-app15d989ca7c47.herokuapp.com";

  static String addresses() => "$baseeUrl/addresses";

  static String addressById(int id) => "$baseeUrl/addresses/$id";

  static String cep(String cep) => "$baseeUrl/cep/$cep";
}

class Address {
  final int id;
  final String nomeUsuario;
  final String cep;
  final String logradouro;
  final String bairro;
  final String cidade;
  final String uf;
  final String tipo;

  Address({
    required this.id,
    required this.nomeUsuario,
    required this.cep,
    required this.logradouro,
    required this.bairro,
    required this.cidade,
    required this.uf,
    required this.tipo,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      nomeUsuario: json['nomeUsuario'],
      cep: json['cep'],
      logradouro: json['logradouro'],
      bairro: json['bairro'],
      cidade: json['cidade'],
      uf: json['uf'],
      tipo: json['tipo'],
    );
  }
}

class PagInicial extends StatefulWidget {
  const PagInicial({super.key});

  @override
  State<PagInicial> createState() => _PagInicialState();
}

class _PagInicialState extends State<PagInicial> {
  List<Address> addresses = [];

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  @override
  void _initState() {
    super.initState();
    fetchAddresses();
  }

  Future<void> fetchAddresses() async {
    final response = await http.get(Uri.parse(ApiConfig.addresses()));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        addresses = data.map((e) => Address.fromJson(e)).toList();
      });
    }
  }


void goToForm({Address? address}) async {
  await Navigator.push(context,
  MaterialPageRoute(builder: (_) => 
  AddressFormPage(address: address)),
  );
  
  fetchAddresses());
}









}
