import 'package:eaqarat/app/modules/%20auction/bindings/auction_binding.dart';
import 'package:eaqarat/app/modules/%20auction/views/auction_view.dart';
import 'package:eaqarat/app/modules/add_service/bindings/service_add_binding.dart';
import 'package:eaqarat/app/modules/add_service/views/service_add_view.dart';
import 'package:eaqarat/app/modules/app_contract/bindings/app_contract_binding.dart';
import 'package:eaqarat/app/modules/app_contract/view/app_contract_view.dart';
import 'package:eaqarat/app/modules/area_ads/bindings/area_ads_binding.dart';
import 'package:eaqarat/app/modules/area_ads/views/area_ads_view.dart';
import 'package:eaqarat/app/modules/areas/bindings/areas_binding.dart';
import 'package:eaqarat/app/modules/areas/views/areas_view.dart';
import 'package:eaqarat/app/modules/chat/bindings/main_chat_binding.dart';
import 'package:eaqarat/app/modules/chat/views/main_chat_view.dart';
import 'package:eaqarat/app/modules/cities/views/cities_view.dart';
import 'package:eaqarat/app/modules/items_list/bindings/items_binding.dart';
import 'package:eaqarat/app/modules/items_list/views/items_list_view.dart';
import 'package:eaqarat/app/modules/marketer_profile/bindings/marketer_profile_binding.dart';
import 'package:eaqarat/app/modules/marketer_profile/views/marketer_profile_view.dart';
import 'package:eaqarat/app/modules/order/bindings/order_list_binding.dart';
import 'package:eaqarat/app/modules/order/views/add_order_view.dart';
import 'package:eaqarat/app/modules/owners_contracts/bindings/owners_contract_binding.dart';
import 'package:eaqarat/app/modules/owners_contracts/view/owners_contracts_view.dart';
import 'package:eaqarat/app/modules/search/bindings/search_binding.dart';
import 'package:eaqarat/app/modules/search/views/search_view.dart';
import 'package:eaqarat/app/modules/setting/bindings/edit_info_binding.dart';
import 'package:eaqarat/app/modules/setting/views/edit_info_view.dart';
import 'package:get/get.dart';
import 'package:eaqarat/app/modules/account/bindings/account_binding.dart';
import 'package:eaqarat/app/modules/account/views/account_view.dart';
import 'package:eaqarat/app/modules/chat/views/chat_view.dart';
import 'package:eaqarat/app/modules/forgetPassword/bindings/forget_password_binding.dart';
import 'package:eaqarat/app/modules/forgetPassword/views/forget_password_view.dart';
import 'package:eaqarat/app/modules/home/bindings/home_binding.dart';
import 'package:eaqarat/app/modules/home/views/home_view.dart';
import 'package:eaqarat/app/modules/login/bindings/login_binding.dart';
import 'package:eaqarat/app/modules/login/views/login_view.dart';
import 'package:eaqarat/app/modules/notifaction/bindings/notifaction_binding.dart';
import 'package:eaqarat/app/modules/notifaction/views/notifaction_view.dart';
import 'package:eaqarat/app/modules/orderList/bindings/order_list_binding.dart';
import 'package:eaqarat/app/modules/orderList/views/order_list_view.dart';
import 'package:eaqarat/app/modules/otp/bindings/otp_binding.dart';
import 'package:eaqarat/app/modules/otp/views/otp_view.dart';
import 'package:eaqarat/app/modules/property_add/bindings/property_add_binding.dart';
import 'package:eaqarat/app/modules/property_add/views/property_add_view.dart';
import 'package:eaqarat/app/modules/property_edit/bindings/property_edit_binding.dart';
import 'package:eaqarat/app/modules/property_edit/views/property_edit_view.dart';
import 'package:eaqarat/app/modules/property_view/bindings/property_view_binding.dart';
import 'package:eaqarat/app/modules/property_view/views/property_view_view.dart';
import 'package:eaqarat/app/modules/register/bindings/register_binding.dart';
import 'package:eaqarat/app/modules/register/views/register_view.dart';
import 'package:eaqarat/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:eaqarat/app/modules/reset_password/views/reset_password_view.dart';
import 'package:eaqarat/app/modules/setting/bindings/setting_binding.dart';
import 'package:eaqarat/app/modules/setting/views/setting_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.FORGET_PASSWORD,
      page: () => ForgetPasswordView(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () =>
          OtpView(Get.arguments['phone'], Get.arguments['forgetPassword']),
      binding: OtpBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => ResetPasswordView(Get.arguments),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT,
      page: () => AccountView(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_LIST,
      page: () => OrderListView(),
      binding: OrderListBinding(),
    ),
    GetPage(
      name: _Paths.ITEMS_LIST,
      page: () => ItemsListView(),
      binding: ItemsListBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH,
      page: () => SearchView(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: _Paths.SETTING,
      page: () => SettingView(),
      binding: SettingBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFACTION,
      page: () => NotifactionView(),
      binding: NotifactionBinding(),
    ),
    GetPage(
      name: _Paths.PROPERTY_ADD,
      page: () => PropertyAddView(),
      binding: PropertyAddBinding(),
    ),
    GetPage(
      name: _Paths.PROPERTY_VIEW,
      page: () => PropertyViewView(),
      binding: PropertyViewBinding(),
    ),
    GetPage(
      name: _Paths.PROPERTY_EDIT,
      page: () => PropertyEditView(),
      binding: PropertyEditBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_ACCOUNT,
      page: () => EditInfoView(),
      binding: EditInfoBinding(),
    ),
    GetPage(
      name: _Paths.ADD_ORDER,
      page: () => AddOrderView(),
      binding: AddOrderBinding(),
    ),
    GetPage(
      name: _Paths.MAIN_CHAT,
      page: () => MainChatView(),
      binding: MainChatBinding(),
    ),
    GetPage(
      name: _Paths.CHAT,
      page: () => ChatView(Get.arguments),
    ),
    GetPage(name: _Paths.cities, page: () => CitiesView()),
    GetPage(
      name: _Paths.areas,
      page: () => AreasView(),
      binding: AreasBinding(),
    ),
    GetPage(
      name: _Paths.areas,
      page: () => AreasView(),
      binding: AreasBinding(),
    ),
    GetPage(
      name: _Paths.areaAds,
      page: () => AreaAdsView(),
      binding: AreaAdsBinding(),
    ),
    GetPage(
      name: _Paths.marketerProfile,
      page: () => MarketerProfileView(),
      binding: MarketerProfileBinding(),
    ),
    GetPage(
      name: _Paths.appContract,
      page: () => AppContract(),
      binding: AppContractBinding(),
    ),
    GetPage(
      name: _Paths.ownersContracts,
      page: () => OwnersContractsView(),
      binding: OwnersContracts(),
    ),
    GetPage(
      name: _Paths.addService,
      page: () => ServiceAddView(),
      binding: ServiceAddBinding(),
    ),
    GetPage(
      name: _Paths.auction,
      page: () => AuctionView(),
      binding: AuctionBinding(),
    ),
  ];
}
