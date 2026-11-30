class PendingTransactionModel {
  bool? status;
  String? search;
  int? totalCount;
  String? message;
  List<PendingTransactionData>? data;

  PendingTransactionModel({
    this.status,
    this.search,
    this.totalCount,
    this.message,
    this.data,
  });

  PendingTransactionModel.fromJson(Map<String, dynamic> json) {
    final statusVal = json['status'] ?? json['Status'];
    if (statusVal is bool) {
      status = statusVal;
    } else if (statusVal is String) {
      status = statusVal.toLowerCase() == 'true' || statusVal == '1';
    } else if (statusVal is num) {
      status = statusVal == 1;
    } else {
      status = null;
    }

    search = (json['Search'] ?? json['search'])?.toString();

    final totalVal = json['TotalCount'] ?? json['totalCount'];
    if (totalVal is int) {
      totalCount = totalVal;
    } else if (totalVal is num) {
      totalCount = totalVal.toInt();
    } else if (totalVal is String) {
      totalCount = int.tryParse(totalVal);
    } else {
      totalCount = null;
    }

    message = (json['message'] ?? json['Message'])?.toString();

    final dataList = json['data'] ?? json['Data'];
    if (dataList != null && dataList is List) {
      data = <PendingTransactionData>[];
      for (var v in dataList) {
        if (v is Map<String, dynamic>) {
          data!.add(PendingTransactionData.fromJson(v));
        }
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['Search'] = search;
    data['TotalCount'] = totalCount;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PendingTransactionData {
  String? uniqueId;
  String? productCnt;
  String? girviId;
  String? givenAmt;
  String? dueDate;
  String? paidAmount;
  String? paidInterestAmt;
  String? tranDate;
  String? tillDate;
  String? girviDate;
  String? givenMonth;
  String? interest;
  String? month;
  num? balance;
  String? custName;
  String? isStartingCarry;
  num? tillInterest;
  num? monthInterset;
  int? tillMonth;

  PendingTransactionData({
    this.uniqueId,
    this.productCnt,
    this.girviId,
    this.givenAmt,
    this.dueDate,
    this.paidAmount,
    this.paidInterestAmt,
    this.tranDate,
    this.tillDate,
    this.girviDate,
    this.givenMonth,
    this.interest,
    this.month,
    this.balance,
    this.custName,
    this.isStartingCarry,
    this.tillInterest,
    this.monthInterset,
    this.tillMonth,
  });

  PendingTransactionData.fromJson(Map<String, dynamic> json) {
    uniqueId = (json['UniqueId'] ?? json['uniqueId'])?.toString();
    productCnt = (json['ProductCnt'] ?? json['productCnt'])?.toString();
    girviId = (json['GirviId'] ?? json['girviId'])?.toString();
    givenAmt = (json['GivenAmt'] ?? json['givenAmt'])?.toString();
    dueDate = (json['DueDate'] ?? json['dueDate'])?.toString();
    paidAmount = (json['PaidAmount'] ?? json['paidAmount'])?.toString();
    paidInterestAmt = (json['PaidInterestAmt'] ?? json['paidInterestAmt'])?.toString();
    tranDate = (json['TranDate'] ?? json['tranDate'])?.toString();
    tillDate = (json['TillDate'] ?? json['tillDate'])?.toString();
    girviDate = (json['GirviDate'] ?? json['girviDate'])?.toString();
    givenMonth = (json['GivenMonth'] ?? json['givenMonth'])?.toString();
    interest = (json['Interest'] ?? json['interest'])?.toString();
    month = (json['Month'] ?? json['month'])?.toString();

    final bal = json['Balance'] ?? json['balance'];
    if (bal is num) {
      balance = bal;
    } else if (bal is String) {
      balance = num.tryParse(bal);
    } else {
      balance = null;
    }

    custName = (json['CustName'] ?? json['custName'])?.toString();
    isStartingCarry = (json['IsStartingCarry'] ?? json['isStartingCarry'])?.toString();

    final tillInt = json['TillInterest'] ?? json['tillInterest'];
    if (tillInt is num) {
      tillInterest = tillInt;
    } else if (tillInt is String) {
      tillInterest = num.tryParse(tillInt);
    } else {
      tillInterest = null;
    }

    final monthInt = json['MonthInterset'] ?? json['monthInterset'] ?? json['MonthInterest'] ?? json['monthInterest'];
    if (monthInt is num) {
      monthInterset = monthInt;
    } else if (monthInt is String) {
      monthInterset = num.tryParse(monthInt);
    } else {
      monthInterset = null;
    }

    final tillM = json['TillMonth'] ?? json['tillMonth'];
    if (tillM is int) {
      tillMonth = tillM;
    } else if (tillM is num) {
      tillMonth = tillM.toInt();
    } else if (tillM is String) {
      tillMonth = int.tryParse(tillM);
    } else {
      tillMonth = null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UniqueId'] = uniqueId;
    data['ProductCnt'] = productCnt;
    data['GirviId'] = girviId;
    data['GivenAmt'] = givenAmt;
    data['DueDate'] = dueDate;
    data['PaidAmount'] = paidAmount;
    data['PaidInterestAmt'] = paidInterestAmt;
    data['TranDate'] = tranDate;
    data['TillDate'] = tillDate;
    data['GirviDate'] = girviDate;
    data['GivenMonth'] = givenMonth;
    data['Interest'] = interest;
    data['Month'] = month;
    data['Balance'] = balance;
    data['CustName'] = custName;
    data['IsStartingCarry'] = isStartingCarry;
    data['TillInterest'] = tillInterest;
    data['MonthInterset'] = monthInterset;
    data['TillMonth'] = tillMonth;
    return data;
  }
}
