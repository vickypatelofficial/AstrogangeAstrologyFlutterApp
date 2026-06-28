// To parse this JSON data, do
//
//     final dashboardResponse = dashboardResponseFromJson(jsonString);

import 'dart:convert';

DashboardResponse dashboardResponseFromJson(String str) => DashboardResponse.fromJson(json.decode(str));

String dashboardResponseToJson(DashboardResponse data) => json.encode(data.toJson());

class DashboardResponse {
    String? message;
    bool? success;
    Data? data;

    DashboardResponse({
        this.message,
        this.success,
        this.data,
    });

    factory DashboardResponse.fromJson(Map<String, dynamic> json) => DashboardResponse(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data?.toJson(),
    };
}

class Data {
    int? products;
    int? orders;
    OrderStatus? orderStatus;

    Data({
        this.products,
        this.orders,
        this.orderStatus,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: json["products"],
        orders: json["orders"],
        orderStatus: json["order_status"] == null ? null : OrderStatus.fromJson(json["order_status"]),
    );

    Map<String, dynamic> toJson() => {
        "products": products,
        "orders": orders,
        "order_status": orderStatus?.toJson(),
    };
}

class OrderStatus {
    int? pending;
    int? confirm;
    int? cancelled;
    int? delivered;
    int? returned;

    OrderStatus({
        this.pending,
        this.confirm,
        this.cancelled,
        this.delivered,
        this.returned,
    });

    factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        pending: json["Pending"],
        confirm: json["Confirm"],
        cancelled: json["Cancelled"],
        delivered: json["Delivered"],
        returned: json["Returned"],
    );

    Map<String, dynamic> toJson() => {
        "Pending": pending,
        "Confirm": confirm,
        "Cancelled": cancelled,
        "Delivered": delivered,
        "Returned": returned,
    };
}
