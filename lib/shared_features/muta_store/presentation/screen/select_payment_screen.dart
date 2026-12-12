import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/shared_features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/shared_features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/checkout_bloc/checkout_bloc_state.dart';
import 'package:muta_app/shared_features/paystack/paystack_webview.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/muta_store/data/dto/order_price_response_dto.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import '../routes/coach_muta_store_route.dart';
import '../routes/muta_store_routes.dart';

const Map<String, List<String>> _nigeriaStatesAndCities = {
  'Abia': ['Aba', 'Umuahia', 'Ohafia', 'Arochukwu', 'Bende'],
  'Adamawa': ['Yola', 'Mubi', 'Jimeta', 'Numan', 'Ganye'],
  'Akwa Ibom': ['Uyo', 'Eket', 'Ikot Ekpene', 'Oron', 'Abak'],
  'Anambra': ['Awka', 'Onitsha', 'Nnewi', 'Ekwulobia', 'Ihiala'],
  'Bauchi': ['Bauchi', 'Azare', 'Misau', 'Jama\'are', 'Katagum'],
  'Bayelsa': ['Yenagoa', 'Brass', 'Ogbia', 'Sagbama', 'Nembe'],
  'Benue': ['Makurdi', 'Gboko', 'Otukpo', 'Katsina-Ala', 'Vandeikya'],
  'Borno': ['Maiduguri', 'Biu', 'Dikwa', 'Bama', 'Kukawa'],
  'Cross River': ['Calabar', 'Ugep', 'Ikom', 'Obudu', 'Ogoja'],
  'Delta': ['Asaba', 'Warri', 'Sapele', 'Ughelli', 'Agbor'],
  'Ebonyi': ['Abakaliki', 'Afikpo', 'Onueke', 'Ishieke', 'Uburu'],
  'Edo': ['Benin City', 'Ekpoma', 'Auchi', 'Uromi', 'Igueben'],
  'Ekiti': ['Ado-Ekiti', 'Ikere', 'Ise', 'Omuo', 'Ilawe'],
  'Enugu': ['Enugu', 'Nsukka', 'Awgu', 'Udi', 'Oji River'],
  'Gombe': ['Gombe', 'Billiri', 'Kaltungo', 'Dukku', 'Bajoga'],
  'Imo': ['Owerri', 'Orlu', 'Okigwe', 'Mbaise', 'Oguta'],
  'Jigawa': ['Dutse', 'Hadejia', 'Gumel', 'Kazaure', 'Birnin Kudu'],
  'Kaduna': ['Kaduna', 'Zaria', 'Kafanchan', 'Saminaka', 'Birnin Gwari'],
  'Kano': ['Kano', 'Wudil', 'Gwarzo', 'Bichi', 'Rano'],
  'Katsina': ['Katsina', 'Daura', 'Funtua', 'Dutsin-Ma', 'Malumfashi'],
  'Kebbi': ['Birnin Kebbi', 'Argungu', 'Jega', 'Yauri', 'Zuru'],
  'Kogi': ['Lokoja', 'Okene', 'Idah', 'Kabba', 'Anyigba'],
  'Kwara': ['Ilorin', 'Offa', 'Jebba', 'Omu-Aran', 'Patigi'],
  'Lagos': ['Ikeja', 'Lagos Island', 'Ikorodu', 'Epe', 'Badagry'],
  'Nasarawa': ['Lafia', 'Keffi', 'Akwanga', 'Karu', 'Doma'],
  'Niger': ['Minna', 'Suleja', 'Bida', 'Kontagora', 'New Bussa'],
  'Ogun': ['Abeokuta', 'Ijebu Ode', 'Sagamu', 'Ota', 'Ilaro'],
  'Ondo': ['Akure', 'Ondo Town', 'Owo', 'Ikare', 'Okitipupa'],
  'Osun': ['Osogbo', 'Ilesa', 'Ife', 'Ikirun', 'Iwo'],
  'Oyo': ['Ibadan', 'Ogbomoso', 'Oyo Town', 'Saki', 'Iseyin'],
  'Plateau': ['Jos', 'Barkin Ladi', 'Shendam', 'Pankshin', 'Langtang'],
  'Rivers': ['Port Harcourt', 'Obio-Akpor', 'Bonny', 'Omoku', 'Ahoada'],
  'Sokoto': ['Sokoto', 'Tambuwal', 'Bodinga', 'Wurno', 'Gwadabawa'],
  'Taraba': ['Jalingo', 'Wukari', 'Bali', 'Gembu', 'Ibi'],
  'Yobe': ['Damaturu', 'Potiskum', 'Nguru', 'Gashua', 'Geidam'],
  'Zamfara': ['Gusau', 'Kaura Namoda', 'Talata Mafara', 'Anka', 'Maru'],
  'FCT': ['Abuja', 'Gwagwalada', 'Kuje', 'Bwari', 'Karu'],
};

class SelectPaymentScreen extends StatefulWidget {
  static const coachPath = 'coach/select-payment';

  final int totalItems;
  final num amount;
  final num deliveryFee;
  final String? orderId;

  const SelectPaymentScreen({
    super.key,
    required this.amount,
    required this.orderId,
    required this.totalItems,
    required this.deliveryFee,
  });

  @override
  State<SelectPaymentScreen> createState() => _SelectPaymentScreenState();
}

class _SelectPaymentScreenState extends State<SelectPaymentScreen>
    with FormValidationMixin {
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneNumberController;
  late final TextEditingController _deliveryAddressController;
  late final TextEditingController _deliveryNoteController;
  late final List<String> _states;
  String? selectedState;
  String? selectedCity;
  PaymentMethod? selectedPaymentMethod;

  GlobalKey<FormState> formKey = GlobalKey();

  /// Itemised price from the server so every charge is labelled (#31)
  OrderPriceResponseDto? _price;

  Future<void> _loadPriceBreakdown() async {
    if (widget.orderId != null) return; // existing order: amounts are fixed
    try {
      final price = await sl<OrdersRepository>().getCurrentOrderPrice();
      if (mounted) setState(() => _price = price);
    } catch (_) {
      // fall back to the amounts passed in
    }
  }

  CheckoutBloc get checkoutBloc => context.read<CheckoutBloc>();

  @override
  void initState() {
    super.initState();

    _fullNameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _deliveryAddressController = TextEditingController();
    _deliveryNoteController = TextEditingController();
    _states = _nigeriaStatesAndCities.keys.toList()..sort();
    _loadPriceBreakdown();
    _fullNameController.addListener(_onFormChanged);
    _phoneNumberController.addListener(_onFormChanged);
    _deliveryAddressController.addListener(_onFormChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final deliveryInfo = checkoutBloc.state.deliveryAddressInfo;
      if (deliveryInfo != null) {
        _fullNameController.text = deliveryInfo.fullName;
        _phoneNumberController.text = deliveryInfo.phoneNumber;
        _deliveryAddressController.text = deliveryInfo.address;
        selectedState = deliveryInfo.city;
        selectedCity = deliveryInfo.region;
      }
    });
  }

  List<OrderPriceLine> _priceLines() {
    final price = _price;
    if (price != null && price.breakdown.isNotEmpty) return price.breakdown;
    return [
      OrderPriceLine(
        key: 'subtotal',
        label: "Items subtotal",
        amount: widget.amount - widget.deliveryFee,
      ),
      OrderPriceLine(
        key: 'delivery',
        label: "Delivery fee",
        amount: widget.deliveryFee,
      ),
    ];
  }

  @override
  void dispose() {
    _fullNameController.removeListener(_onFormChanged);
    _phoneNumberController.removeListener(_onFormChanged);
    _deliveryAddressController.removeListener(_onFormChanged);
    _fullNameController.dispose();
    _phoneNumberController.dispose();
    _deliveryAddressController.dispose();
    _deliveryNoteController.dispose();
    super.dispose();
  }

  void _onFormChanged() {
    if (mounted) setState(() {});
  }

  bool get _isPlaceOrderEnabled {
    final fullNameValid = _fullNameController.text.trim().isNotEmpty;
    final phoneNumber = _phoneNumberController.text.trim();
    final phoneValid = validateNigerianPhoneNumber(phoneNumber) == null;
    final addressValid = _deliveryAddressController.text.trim().isNotEmpty;
    final stateValid = selectedState != null && selectedState!.isNotEmpty;
    final cityValid = selectedCity != null && selectedCity!.isNotEmpty;
    final isEnabled =
        fullNameValid && phoneValid && addressValid && stateValid && cityValid;
    return isEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutBlocState>(
      listener: (context, state) {
        if (state.stateStatus == StateStatus.success &&
            state.paymentInfo != null) {
          context.read<CartBloc>().add(LoadCart());
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return PaystackWebview(
                  appBarName: 'Pay with paystack',
                  authorizationUrl: state.paymentInfo!.authorizationUrl,
                  onComplete: (isSuccess) {
                    // Cancelled: stay on this page (it used to show
                    // "payment confirmed" even when the user cancelled).
                    if (!isSuccess) return;
                    switch (AppConfig.userType) {
                      case .coach:
                        CoachPaymentConfirmedRoute(
                          amount: (_price?.totalAmount ?? widget.amount)
                              .toString(),
                        ).replace(context);
                        break;
                      default:
                        PaymentConfirmedRoute(
                          amount: (_price?.totalAmount ?? widget.amount)
                              .toString(),
                        ).replace(context);
                    }
                  },
                );
              },
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Select Payment'),
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Color(0xffFCFCFC),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xffE5E7EB)),
                  ),
                  child: Column(
                    spacing: 18,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "ORDER SUMMARY",
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Divider(height: 0, color: Color(0xffE5E7EB)),
                      ..._priceLines().map(
                        (line) => Row(
                          children: [
                            Expanded(
                              child: Text(
                                line.key == 'subtotal'
                                    ? "Item's total (${widget.totalItems})"
                                    : line.label,
                                style: AppText.bodyBase,
                              ),
                            ),
                            Gap(20),
                            Text(
                              line.amount.formatToNaira(),
                              style: AppText.smallText.copyWith(
                                fontWeight: FontWeight.w600,
                                fontFamilyFallback: [
                                  'Inter',
                                  'Roboto',
                                  'AlbertSans',
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 0, color: Color(0xffE5E7EB)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            (_price?.totalAmount ?? widget.amount)
                                .formatToNaira(),
                            style: TextStyle(
                              fontFamilyFallback: [
                                'Inter',
                                'Roboto',
                                'AlbertSans',
                              ],
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(16),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xffFCFCFC),
                    border: Border.all(color: Color(0xffE5E7EB)),
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "1. ENTER YOUR DELIVERY ADDRESS",
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Gap(18),
                        AppTextField(
                          hintText: "Full Name",
                          controller: _fullNameController,
                        ),
                        Gap(14),
                        AppTextField(
                          hintText: "Phone Number",
                          controller: _phoneNumberController,
                          validator: validateNigerianPhoneNumber,
                          autovalidateMode: .always,
                        ),
                        Gap(14),
                        AppTextField(
                          hintText: "Enter Delivery Address",
                          controller: _deliveryAddressController,
                        ),
                        Gap(14),
                        SizedBox(
                          height: 46,
                          child: DropdownButtonFormField<String>(
                            initialValue:
                                selectedState != null &&
                                    _states.contains(selectedState)
                                ? selectedState
                                : null,
                            items: _states
                                .map(
                                  (state) => DropdownMenuItem(
                                    value: state,
                                    child: Text(state),
                                  ),
                                )
                                .toList(),
                            style: AppText.bodyBase,
                            onChanged: (value) {
                              setState(() {
                                selectedState = value;
                                selectedCity = null;
                              });
                            },
                            isExpanded: true,
                            decoration: InputDecoration(
                              hintStyle: AppText.bodyBase.copyWith(
                                color: Color(0xff9CA3AF),
                              ),
                              hintText: 'State',
                              isDense: true,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Color(0xffD1D5DB),
                                  width: 1.5,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Color(0xffD1D5DB),
                                  width: 1.5,
                                ),
                              ),
                              fillColor: Color(0xffF3F4F6),
                              filled: true,
                            ),
                          ),
                        ),
                        Gap(14),
                        SizedBox(
                          height: 46,
                          child: DropdownButtonFormField<String>(
                            initialValue:
                                selectedCity != null &&
                                    selectedState != null &&
                                    (_nigeriaStatesAndCities[selectedState!]
                                            ?.contains(selectedCity) ??
                                        false)
                                ? selectedCity
                                : null,
                            items:
                                (selectedState == null
                                        ? const <String>[]
                                        : _nigeriaStatesAndCities[selectedState!] ??
                                              const <String>[])
                                    .map(
                                      (city) => DropdownMenuItem(
                                        value: city,
                                        child: Text(city),
                                      ),
                                    )
                                    .toList(),
                            style: AppText.bodyBase,
                            onChanged: selectedState == null
                                ? null
                                : (value) {
                                    setState(() {
                                      selectedCity = value;
                                    });
                                  },
                            isExpanded: true,
                            decoration: InputDecoration(
                              hintStyle: AppText.bodyBase.copyWith(
                                color: Color(0xff9CA3AF),
                              ),
                              hintText: 'Town / City',
                              isDense: true,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Color(0xffD1D5DB),
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Color(0xffD1D5DB),
                                  width: 1.5,
                                ),
                              ),
                              fillColor: Color(0xffF3F4F6),
                              filled: true,
                            ),
                          ),
                        ),
                        Gap(14),
                        AppTextField(
                          hintText: 'Delivery Note (Optional)',
                          controller: _deliveryNoteController,
                        ),
                      ],
                    ),
                  ),
                ),

                Gap(30),
                IgnorePointer(
                  ignoring: !_isPlaceOrderEnabled,
                  child: BlocBuilder<CheckoutBloc, CheckoutBlocState>(
                    builder: (context, state) {
                      return AppPrimaryButton(
                        showLoading: state.stateStatus == StateStatus.loading,
                        isDisabled: !_isPlaceOrderEnabled,
                        child: Text('Place Order', style: AppText.buttonText),
                        onTap: () {
                          if (!_isPlaceOrderEnabled) return;

                          checkoutBloc.placeOrder(
                            orderId: widget.orderId,
                            deliveryNote:
                                _deliveryNoteController.text.trim().isEmpty
                                ? null
                                : _deliveryNoteController.text.trim(),
                            fullName: _fullNameController.text,
                            address: _deliveryAddressController.text,
                            phoneNumber: _phoneNumberController.text,
                            region: selectedCity!,
                            city: selectedState!,
                          );
                        },
                      );
                    },
                  ),
                ),
                Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
