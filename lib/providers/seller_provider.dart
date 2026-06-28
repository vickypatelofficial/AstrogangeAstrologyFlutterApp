import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/models/dashborad_respose.dart';
import 'package:sjdvs/models/order_detail_modal.dart';
import 'package:sjdvs/models/orders_list_modal.dart';
import 'package:sjdvs/models/seller_order_detail_res.dart';
import 'package:sjdvs/models/seller_orders_res.dart';
import 'package:sjdvs/models/seller_product_res.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/constents.dart';

class SellerProvider extends ChangeNotifier {
  final BaseClient _baseClient = BaseClient();
  final box = Constants.box;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  late SellerProductResponse _sellerProductResponse;
  SellerProductResponse get sellerProductResponse => _sellerProductResponse;

  late DashboardResponse _dashboardResponse;
  DashboardResponse get dashboardResponse => _dashboardResponse;

  late OrderDetailModel _orderDetailModel;
  OrderDetailModel get orderDetailModel=>_orderDetailModel;

  late SellerOrderDetailRes _sellerOrderDetailRes;
  SellerOrderDetailRes get sellerOrderDetailRes => _sellerOrderDetailRes;

  late SellerOrdersResponse _sellerOrdersResponse;
  SellerOrdersResponse get sellerOrdersResponse => _sellerOrdersResponse;

  late OrderListModel _userOrdersResponse;
  OrderListModel get userOrdersResponse => _userOrdersResponse;

  SellerProvider() {
    _sellerProductResponse = SellerProductResponse();
    _sellerOrdersResponse = SellerOrdersResponse();
    _userOrdersResponse = OrderListModel();

    _dashboardResponse = DashboardResponse();
    _sellerOrderDetailRes = SellerOrderDetailRes();
    _orderDetailModel=OrderDetailModel();
  }

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> fetchDashboard() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.sellerDashboard,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _dashboardResponse = dashboardResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.sellerProducts,
      );
      ;
      if (response != null) {
        var jsonData = jsonDecode(response);
        print("===jsonData=====${jsonData}==");

        if (jsonData['success']) {
          _sellerProductResponse = sellerProductResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchProducts2() async {
    try {
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.sellerProducts,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _sellerProductResponse = sellerProductResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {}
    notifyListeners();
  }

  Future<void> fetchUserOrders(api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.userOrders + api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _userOrdersResponse = orderListModelFromJson(response);
        }
      } else {
        _userOrdersResponse = OrderListModel();
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchOrders(api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.sellerOrders + api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _sellerOrdersResponse = sellerOrdersResponseFromJson(response);
        }
      } else {
        _sellerOrdersResponse = SellerOrdersResponse();
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchOrdersDetail(api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.sellerOrders + api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _sellerOrderDetailRes = sellerOrderDetailResFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

    Future<void> fetchUserOrdersDetail(api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        true,
        Constants.baseUrl,
        Constants.userOrders + api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);


        print("===jsonData=====$jsonData=====");

        if (jsonData['success']) {
          _orderDetailModel = orderDetailModelFromJson(response);
                  print("===_orderDetailModel=====$_orderDetailModel=====");

        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }
}
