class PriceBreakdown {
  double finalPrice;
  double gstAmount;
  double gstRate;
  double platformFee;
  double platformFeeRate;
  double priceWithGst;

  PriceBreakdown.fromJson(Map<String, dynamic> json)
    : finalPrice = json["final_price"] ?? 0.0,
      gstAmount = json["gst_amount"] ?? 0.0,
      gstRate = json["gst_rate"] ?? 0.0,
      platformFee = json["platform_fee"] ?? 0.0,
      platformFeeRate = json["platform_fee_rate"] ?? 0.0,
      priceWithGst = json["price_with_gst"] ?? 0.0;
}