
import 'dart:convert';

/// status : true
/// message : "Login successfully."
/// user : {"id":28,"name":"Manoj","last_name":"Patdiya","company_name":"TechFirst Technologies","mobile":"9316633704","email":"patadiyamanoj4@admin.com","status":"1","role":"Owner","company_profile":{"id":21,"user_id":28,"parent_id":0,"user_type":"O","indiamart_key":"ghgghgg","justdial_key":null,"business_name":"IT","is_indiamart":0,"is_justdial":0,"address":"Rajkot Gujarat","state_name":"Gujarat","city_name":"Rajkot"}}
/// token : "8|pumAHNsjppuS8lUOGy5E9oR9zqekQ"

LoginRes loginResFromJson(String str) => LoginRes.fromJson(json.decode(str));
String loginResToJson(LoginRes data) => json.encode(data.toJson());
class LoginRes {
  LoginRes({
      this.status, 
      this.message, 
      this.user, 
      this.token,
      this.version,
      this.menu,
  });

  LoginRes.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
    version = json['version'];
    menu = json['menu'] != null ? Menu.fromJson(json['menu']) : null;
  }

  bool? status;
  String? message;
  User? user;
  String? token;
  String? version;
  Menu? menu;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['token'] = token;
    map['version'] = version;
    if (menu != null) {
      map['menu'] = menu?.toJson();
    }
    return map;
  }

}

/// lead : {"list":1,"add":1,"edit":1,"delete":1}
/// sales_quotation : {"list":0,"add":0,"edit":0,"delete":0}
/// sales_order : {"list":0,"add":0,"edit":0,"delete":0}
/// payment : {"list":0,"add":0,"edit":0,"delete":0}

Menu menuFromJson(String str) => Menu.fromJson(json.decode(str));
String menuToJson(Menu data) => json.encode(data.toJson());
class Menu {
  Menu({
    this.lead,
    this.salesQuotation,
    this.salesOrder,
    this.payment,});

  Menu.fromJson(dynamic json) {
    lead = json['lead'] != null ? Lead.fromJson(json['lead']) : null;
    salesQuotation = json['sales_quotation'] != null ? SalesQuotation.fromJson(json['sales_quotation']) : null;
    salesOrder = json['sales_order'] != null ? SalesOrder.fromJson(json['sales_order']) : null;
    payment = json['payment'] != null ? Payment.fromJson(json['payment']) : null;
  }
  Lead? lead;
  SalesQuotation? salesQuotation;
  SalesOrder? salesOrder;
  Payment? payment;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (lead != null) {
      map['lead'] = lead?.toJson();
    }
    if (salesQuotation != null) {
      map['sales_quotation'] = salesQuotation?.toJson();
    }
    if (salesOrder != null) {
      map['sales_order'] = salesOrder?.toJson();
    }
    if (payment != null) {
      map['payment'] = payment?.toJson();
    }
    return map;
  }

}

/// list : 0
/// add : 0
/// edit : 0
/// delete : 0

Payment paymentFromJson(String str) => Payment.fromJson(json.decode(str));
String paymentToJson(Payment data) => json.encode(data.toJson());
class Payment {
  Payment({
    this.list,
    this.add,
    this.edit,
    this.delete,});

  Payment.fromJson(dynamic json) {
    list = json['list'];
    add = json['add'];
    edit = json['edit'];
    delete = json['delete'];
  }
  num? list;
  num? add;
  num? edit;
  num? delete;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['list'] = list;
    map['add'] = add;
    map['edit'] = edit;
    map['delete'] = delete;
    return map;
  }

}

/// list : 0
/// add : 0
/// edit : 0
/// delete : 0

SalesOrder salesOrderFromJson(String str) => SalesOrder.fromJson(json.decode(str));
String salesOrderToJson(SalesOrder data) => json.encode(data.toJson());
class SalesOrder {
  SalesOrder({
    this.list,
    this.add,
    this.edit,
    this.delete,});

  SalesOrder.fromJson(dynamic json) {
    list = json['list'];
    add = json['add'];
    edit = json['edit'];
    delete = json['delete'];
  }
  num? list;
  num? add;
  num? edit;
  num? delete;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['list'] = list;
    map['add'] = add;
    map['edit'] = edit;
    map['delete'] = delete;
    return map;
  }

}

/// list : 0
/// add : 0
/// edit : 0
/// delete : 0

SalesQuotation salesQuotationFromJson(String str) => SalesQuotation.fromJson(json.decode(str));
String salesQuotationToJson(SalesQuotation data) => json.encode(data.toJson());
class SalesQuotation {
  SalesQuotation({
    this.list,
    this.add,
    this.edit,
    this.delete,});

  SalesQuotation.fromJson(dynamic json) {
    list = json['list'];
    add = json['add'];
    edit = json['edit'];
    delete = json['delete'];
  }
  num? list;
  num? add;
  num? edit;
  num? delete;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['list'] = list;
    map['add'] = add;
    map['edit'] = edit;
    map['delete'] = delete;
    return map;
  }

}

/// list : 1
/// add : 1
/// edit : 1
/// delete : 1

Lead leadFromJson(String str) => Lead.fromJson(json.decode(str));
String leadToJson(Lead data) => json.encode(data.toJson());
class Lead {
  Lead({
    this.list,
    this.add,
    this.edit,
    this.delete,});

  Lead.fromJson(dynamic json) {
    list = json['list'];
    add = json['add'];
    edit = json['edit'];
    delete = json['delete'];
  }
  num? list;
  num? add;
  num? edit;
  num? delete;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['list'] = list;
    map['add'] = add;
    map['edit'] = edit;
    map['delete'] = delete;
    return map;
  }

}

/// id : 28
/// name : "Manoj"
/// last_name : "Patadiya"
/// company_name : "TechFirst Technologies"
/// mobile : "9316633704"
/// email : "patadiyamanoj4@admin.com"
/// status : "1"
/// role : "Owner"
/// company_profile : {"id":21,"user_id":28,"parent_id":0,"user_type":"O","indiamart_key":"ghgghgg","justdial_key":null,"business_name":"IT","is_indiamart":0,"is_justdial":0,"address":"Rajkot Gujarat","state_name":"Gujarat","city_name":"Rajkot"}

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());
class User {
  User({
      this.id, 
      this.name, 
      this.lastName, 
      this.companyName, 
      this.mobile, 
      this.email, 
      this.status, 
      this.userLimit,
      this.role});

  User.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    lastName = json['last_name'];
    companyName = json['company_name'];
    mobile = json['mobile'];
    email = json['email'];
    status = json['status'];
    role = json['role'];
    userLimit = json['user_limit'];
  }
  num? id;
  String? name;
  String? lastName;
  String? companyName;
  String? mobile;
  String? email;
  String? status;
  String? role;
  num? userLimit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['last_name'] = lastName;
    map['company_name'] = companyName;
    map['mobile'] = mobile;
    map['email'] = email;
    map['status'] = status;
    map['role'] = role;
    map['user_limit'] = userLimit;
    return map;
  }

}