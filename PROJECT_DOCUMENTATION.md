# HCS Employees App — Project Documentation

HCS (High Class Services) Employees App is an internal mobile app used by HCS **supervisors** to book cleaning and maintenance services for customers.
A supervisor picks a service, picks or creates a customer, assigns available employees (or service items), chooses a driver and payment method, then submits the order and follows it in **My Orders** (today / tomorrow / any date), with WhatsApp sharing and a financial report.

| | |
|---|---|
| Package | `hcs` — Android/iOS id `qa.app.hcs` |
| Version | `1.0.1+3` (`pubspec.yaml`) |
| Platforms | Android, iOS (portrait only) |
| Languages | English (Arabic translation file exists but is incomplete and not switchable in the UI, see [§14](#14-known-issues--tech-debt)) |
| Backend | Frappe / ERPNext (custom app `highclass`), endpoints `highclass.api.*` |
| Repo | https://github.com/akwadqa/hcs_app — branches `main`, `refactor` (also `master` on remote) |

---

## Contents
1. [Tech Stack](#1-tech-stack)
2. [Project Structure](#2-project-structure)
3. [App Startup](#3-app-startup)
4. [Navigation](#4-navigation)
5. [Networking](#5-networking)
6. [State Management (Riverpod)](#6-state-management-riverpod)
7. [Data Models (Freezed)](#7-data-models-freezed)
8. [Features](#8-features)
9. [Business Rules](#9-business-rules)
10. [Localization, Theme & UI Conventions](#10-localization-theme--ui-conventions)
11. [Push Notifications](#11-push-notifications)
12. [Getting Started](#12-getting-started)
13. [Build & Release](#13-build--release)
14. [Known Issues & Tech Debt](#14-known-issues--tech-debt)

---

## 1. Tech Stack

| Area | Packages |
|---|---|
| State | `flutter_riverpod` ^2.6.1, `riverpod_annotation`, `riverpod_generator`, `riverpod_lint` |
| Models | `freezed`, `json_serializable`, `equatable` (state classes and params) |
| Networking | `dio` ^5.7.0, `pretty_dio_logger` |
| Navigation | `auto_route` ^9.2.2, `auto_route_generator` |
| Localization | `easy_localization`, `intl` |
| UI | `flutter_screenutil`, `flutter_svg`, `syncfusion_flutter_datepicker`, `timeline_tile`, `pull_to_refresh` |
| Config | `flutter_dotenv` (loads `lib/src/constants/Api/app.env`) |
| Storage | `shared_preferences` (token, user name) |
| Platform | `url_launcher` (WhatsApp, maps, SkipCash links), `package_info_plus` (version check) |
| Splash / Icons | `flutter_native_splash`, `flutter_launcher_icons` |
| Codegen | `build_runner`, `freezed`, `json_serializable`, `riverpod_generator`, `auto_route_generator`, `flutter_gen_runner` (assets → `lib/gen/`) |
| OTA | Shorebird (`shorebird.yaml`, bundled as an asset) |

---

## 2. Project Structure

```text
lib/
├── main.dart
├── gen/                          # flutter_gen output (assets.gen.dart, fonts.gen.dart)
├── features/
│   ├── app/                      # App widget, IntroScreen (auth gate), MainScreen (tabs), version check
│   ├── Auth/                     # Login, logout, token storage (UserData)
│   ├── Home/                     # Order booking flow, split into sub-features:
│   │   ├── Customer/             # Home grid of services, customer list/search/add
│   │   ├── Availability/         # Packages, shift, dates, visit generation (ServiceConfigState)
│   │   ├── Employees/            # Available employees, filter sheet, visit assignment
│   │   ├── deep_clean/           # Deep Clean & Maintenance (service items) flow
│   │   ├── Driver_Payment/       # Driver, discount, cleaning supplies, payment, balance
│   │   └── Submit_Service/       # Builds the order body and calls create_service_order
│   ├── MyOrders/                 # Orders by date, order details, cancel, appointment logs, share
│   ├── report/                   # Orders financial report (totals + paginated list)
│   └── settings/                 # Settings tab (Report link + Logout)
└── src/
    ├── constants/                # ApiConstance (all URLs), Keys, ServicesUrls, Api/ (ApiResponse, Pagination, DotenvKeys, app.env)
    ├── di/                       # AppInitializer (dotenv, splash, localization); services_locator.dart (dead GetIt code)
    ├── enums/                    # ServiceType, ShiftType, ServiceCategory, PaymentMethod, HomeServiceMode, OrderStatus, ShiftTypeEnum, RequestStates
    ├── error/                    # Failure classes (unused)
    ├── extenssions/              # BuildContext, int spacing (.verticalSpace), String, Widget padding/alignment
    ├── localization/             # CurrentLanguage provider
    ├── manager/                  # AppStrings (translation keys), AppIcons, AppImages, FontFamily, Validator, extensions
    ├── network/                  # Dio provider, NetworkService, RemoteInterceptor, exceptions
    ├── routing/                  # AppRouter (auto_route) + appRouterProvider
    ├── shared_widgets/           # CustomAppbar, CustomButton, CustomNavBar, AppDialogs, loaders, error widgets
    ├── theme/                    # AppColors, AppSizes, AppTheme
    ├── utils/                    # AppMessages, AppAlert, input formatters, scroll physics (mostly unused)
    └── riverpod_observer.dart    # Logs provider lifecycle
```

### Feature anatomy
The project does **not** follow one layout. Two styles exist side by side:

```text
# Newer style (MyOrders, report, deep_clean, app)
features/<feature>/
├── data/
│   ├── datasources/            # Calls NetworkService with ApiConstance URLs, returns ApiResponse<T>
│   └── repositories/           # Wraps datasource, checks hasFailed, throws Exception/AppException
├── domain/
│   └── model(s)/               # Freezed models (one folder per model in MyOrders)
└── presentation/
    ├── controller(s)/          # AsyncNotifier controllers
    ├── pages/ or screen/
    └── widgets/

# Older style (Auth, Home/*, settings)
features/<feature>/
├── data/
│   ├── models/                 # json_serializable classes + Equatable params
│   └── repo/ or repositories/  # Calls NetworkService directly (no datasource), parses response.data
└── presentation/
    ├── controllers/            # Notifier + Equatable state with RequestStates enum
    ├── pages/
    └── widgets/
```

**Data flow:** `Screen → Controller → Repository → (DataSource) → NetworkService (Dio) → Frappe API`

---

## 3. App Startup

`main.dart` runs these in order:

1. `AppInitializer.init()` ([lib/src/di/app_initializer.dart](lib/src/di/app_initializer.dart)):
   - `WidgetsFlutterBinding.ensureInitialized()`;
   - loads `lib/src/constants/Api/app.env` with `flutter_dotenv`;
   - `ServicesUrls.init()` reads `BASE_URL` and `IMAGE_BASE_URL`;
   - `FlutterNativeSplash.preserve(...)`;
   - `EasyLocalization.ensureInitialized()`.
2. `initializeProviders()` (defined in `main.dart`) creates a `ProviderContainer` with `RiverpodObserver` and awaits `sharedPreferencesProvider`.
3. `handleSplashScreen()` keeps the splash for at least 2 s, then waits another 2 s, then removes it (≈ 4 s total).
4. Locks orientation to portrait.
5. `runApp`, with the widget tree:
   - `ScreenUtilInit(designSize: 393×852)`
   - → `UncontrolledProviderScope(container)`
   - → `EasyLocalization(supportedLocales: en, ar, path: assets/translations)`
   - → `App`.

`App` ([lib/features/app/app.dart](lib/features/app/app.dart)):
- Builds `MaterialApp.router` with `appRouterProvider`, `appThemeProvider` and the current locale from `currentLanguageProvider`.
- On start it:
  - sets the language from `context.locale`, then calls `getLanguage` (which always resets to `en`);
  - calls `AppController.checkAppVersion()` → fetches `highclass.api.api.app_version` and shows an optional or forced update dialog (`AppDialogs.showUpdateDialog`).

---

## 4. Navigation

- `auto_route` (not go_router). Config in [lib/src/routing/app_router.dart](lib/src/routing/app_router.dart), generated `app_router.gr.dart`, exposed as `appRouterProvider` (keepAlive).
- Routes are typed classes (`XxxRoute`); arguments are constructor params, not `extra`.
- **Auth gate:**
  - `IntroScreen` (initial route) watches `isAuthinticatedProvider` (token + user id in SharedPreferences) and `replace`s with `MainRoute` or `LoginRoute`.
  - Expired session: `RemoteInterceptor.onError` treats status `401` or a Frappe `exc_type` containing `PermissionError` as expired → `authController.logout()` + `appRouter.replaceAll([LoginRoute()])`.
  - Logout from Settings → `context.router.replaceAll([IntroRoute()])`.

Route tree:

```text
IntroRoute (initial)
├── LoginRoute
├── ReportRoute
└── MainRoute (AutoTabsScaffold)
    ├── HomeRoute
    │   ├── HomeContentRoute (initial)
    │   ├── CustomerRoute
    │   ├── ServiceConfigurationRoute   (registered, not reached)
    │   ├── DaysSelectionRoute          (registered, not reached)
    │   ├── EmployeesRoute
    │   ├── DeepCleanRoute
    │   ├── ServiceDetailsRoute
    │   ├── OrderSummaryRoute           (deep clean summary)
    │   └── DriverPaymentRoute
    ├── MyOrdersRoute
    │   ├── MyOrdersContentRoute (initial)
    │   ├── OrderDetailsRoute
    │   └── AppoinmentRoute
    └── SettingsRoute
        └── SettingsContentRoute        (never rendered: SettingsScreen has no AutoRouter)
```

| Route | Screen | Args |
|---|---|---|
| `LoginRoute` | `LoginScreen` | – |
| `HomeContentRoute` | `HomeContentScreen` | – |
| `CustomerRoute` | `CustomerScreen` | `ServiceType serviceType` |
| `EmployeesRoute` | `EmployeesScreen` | – |
| `DeepCleanRoute` | `DeepCleanScreen` | – |
| `ServiceDetailsRoute` | `ServiceDetailsScreen` | – |
| `OrderSummaryRoute` | `OrderSummaryScreen` (deep clean) | – |
| `DriverPaymentRoute` | `DriverPaymentScreen` | – |
| `MyOrdersContentRoute` | `MyOrdersContentScreen` | – |
| `OrderDetailsRoute` | `OrderDetailsScreen` | `String serviceOrderID` |
| `AppoinmentRoute` | `AppoinmentScreen` | `String serviceOrderID` |
| `ReportRoute` | `ReportScreen` | – |
| *(MaterialPageRoute)* | `OrderSummaryPage` (packages summary) | `OrderSummary order` |

> **Convention:** booking-flow screens take no arguments. They read the shared flow state from Riverpod providers (`availabilityControllerProvider`, `customerControllerProvider`, `employeesControllerProvider`, `driversPaymentControllerProvider`, `deepCleanControllerProvider`). After a successful submit these providers are invalidated and the router goes back to `MainRoute(children: [HomeRoute()])`.

### Bottom navigation
`MainScreen` ([lib/features/app/main_screen.dart](lib/features/app/main_screen.dart)) uses `AutoTabsScaffold` + `CustomNavBar`; the active tab comes from `AutoTabsRouter.of(context).activeIndex`:

| Index | Tab |
|---|---|
| 0 | Home (`HomeRoute`) |
| 1 | My Orders (`MyOrdersRoute`) |
| 2 | Settings (`SettingsRoute`) |

---

## 5. Networking

| Piece | File | Notes |
|---|---|---|
| Dio | [lib/src/network/services/dio_client.dart](lib/src/network/services/dio_client.dart) | `dioProvider` (keepAlive). Base URL `ServicesUrls.baseUrl` (env `BASE_URL`). Connect/receive/send timeouts 120 s. Interceptors: `RemoteInterceptor`, `PrettyDioLogger`. |
| NetworkService | [lib/src/network/services/network_service.dart](lib/src/network/services/network_service.dart) | `DioNetworkService`: `get/post/put/delete` wrapper returning raw `Response`. Provided by `networkServiceProvider()` (family with optional `Dio`). |
| Interceptor | [lib/src/network/services/dio_remote_interceptor.dart](lib/src/network/services/dio_remote_interceptor.dart) | Adds `Authorization: token <token>` (Frappe token auth) and `Accept-Language`. Logs requests. On error: handles expired session (see §4) and **throws** a typed `ApiException`. |
| ApiResponse | [lib/src/constants/Api/api_response.dart](lib/src/constants/Api/api_response.dart) | Fields `status`, `message`, `data`, `pagination`, `error`. `fromJson` treats `error == 1` or `status_code != 200` as failure. Optional `dataKey` reads `data[dataKey]`. `hasSucceeded` = status 200, `hasFailed` = `error == 1`. |
| Endpoints | [lib/src/constants/api_constance.dart](lib/src/constants/api_constance.dart) | `ApiConstance` holds every URL as `'$baseUrl/highclass.api.<module>.<method>'`. (`Api/end_points.dart` is an unused copy from another project.) |
| Exceptions | [lib/src/network/exception/dio_exceptions.dart](lib/src/network/exception/dio_exceptions.dart) | `AppException` (plain), `ApiException extends DioException` with subclasses per status (400, 401, 403, 404, 409, 422, 500, timeout, no internet, …). Server `message` is used when present. |

**Important:**
- HTTP errors are **thrown** by the interceptor, they never come back as a normal `Response`.
- Older repositories (Auth, Home/*) only check `response.statusCode == 200` and parse `response.data`. Their `else` branch is effectively dead.
- Newer datasources (MyOrders, report) **catch** everything and return `ApiResponse.error(error: e)`. Since `hasFailed` only checks `error == 1`, repositories do not throw; controllers must check `response.data == null` themselves.
- The Frappe body can still contain `status_code != 200` with HTTP 200 (e.g. `create_service_order`), so always check the body.
- Most list endpoints need `action=supervisor`.

### Endpoints by area
All paths are prefixed with `$BASE_URL/`.

| Area | Endpoints |
|---|---|
| Auth | `highclass.api.authentication.login` (POST form: `email`, `password`, `action=supervisor`), `frappe.core.doctype.user.user.reset_password` |
| App | `highclass.api.api.app_version` |
| Customers | `highclass.api.customer.customers` (`page`, `limit=100`, `search`), `highclass.api.customer.customer` (POST create), `highclass.api.customer.get_customer_balances` (`customer`) |
| Packages | `highclass.api.service_type.service_types` |
| Service items | `highclass.api.service_type.service_items` (`service_type=Deep Clean` / `Maintenance`) |
| Employees | `highclass.api.employee.employees` (`service_type`, `date`, `shift`, `days`, `service_category`, `employee_name`, `overtime_hours`, `page`, `limit=10`) |
| Drivers / Discounts | `highclass.api.driver.drivers` (`limit=25`), `highclass.api.discount_type.discount_types` |
| Orders | `highclass.api.service_order.create_service_order` (POST JSON), `highclass.api.service_order.service_orders` (`page`, `limit`, `status`, `search`, `date_type`, `for_date`, `shift_type`, `action`), `highclass.api.service_order.service_order_details` (`service_order_id`), `highclass.api.service_order.cancel_service_order` (POST form) |
| Appointments | `highclass.api.staff_appointment_log.staff_appointment_logs` (`page`, `limit=10`, `order_id`) |
| Report | `highclass.api.service_order.service_orders` (`action=supervisor`, `page`) |
| Unused | `highclass.api.deep_clean.create_order` |

---

## 6. State Management (Riverpod)

All providers use **code generation** (`@riverpod` / `@Riverpod`). After changing one, run `build_runner` (see [§7](#7-data-models-freezed)).

### Conventions
Two patterns are used today:

- **Booking flow (Home/\*)**: `Notifier` returning a hand-written `Equatable` state class with `copyWith` and a `RequestStates` enum per request (`init`, `loading`, `loaded`, `error`).
  - Screens react with `ref.listen` on the state (e.g. `SubmitServiceState`) to show success/error dialogs and navigate.
- **MyOrders, report, app**: `AsyncNotifier` returning `AsyncValue<T>`; pagination is kept in private fields (`_currentPage`, `_totalPages`, `_list`) inside the notifier.
  - `ref.listen` on `AsyncValue`:
    - `AsyncLoading` → loading indicator / disabled button;
    - `AsyncData` → success dialog (e.g. order cancelled);
    - `AsyncError` → error dialog / `SnackBar`.
- **Which `ref` call to use:**
  - `ref.watch(provider.select(...))` in build;
  - `ref.read` in callbacks;
  - `ref.listen` for dialogs, toasts and navigation.
  - Note: several controllers call `ref.watch` inside methods; prefer `ref.read` there.

### Lifetime rules
| Use | Annotation | Examples |
|---|---|---|
| Screen/flow state | `@riverpod` (autoDispose) | `AvailabilityController`, `CustomerController`, `EmployeesController`, `DriversPaymentController`, `DeepCleanController`, `SubmitServiceController`, `TodayOrdersController`, `TomorrowOrdersController`, `CustomDateOrdersController`, `OrderDetailsController`, `CancellingOrderController`, `AppointmentController`, `ReportController`, `AuthController` |
| App-wide state | `@Riverpod(keepAlive: true)` | `UserData`, `CurrentLanguage`, `AppController`, `MyOrdersController` (filters + search dispatcher) |
| Singletons | keepAlive functional provider | `sharedPreferences`, `dio`, `networkService`, `appRouter`, all repositories (except `deepCleanRepository`, autoDispose) |
| One instance per id | family | `networkServiceProvider([Dio? dio])` only |

### Key providers
| Provider | Feature | Purpose |
|---|---|---|
| `sharedPreferencesProvider` | Auth | Preloaded in `main` so `requireValue` is safe everywhere |
| `userDataProvider` | Auth | `(token, userName, userId)?` from SharedPreferences; `setData` / `removeData` |
| `isAuthinticatedProvider` | Auth | `userData != null`, used by `IntroScreen` |
| `availabilityControllerProvider` | Home/Availability | Central booking state: service type, package, shift, part time, dates, days, generated/assigned visit dates, employees per date |
| `customerControllerProvider` | Home/Customer | Customer list, search, pagination, selected customer, add customer |
| `employeesControllerProvider` | Home/Employees | Employee list, service category, overtime hours, selected employees |
| `deepCleanControllerProvider` | Home/deep_clean | Service items, selected items + quantities, shift, date |
| `driversPaymentControllerProvider` | Home/Driver_Payment | Drivers, discounts, cleaning supplies, costs, payment method, note, customer balance |
| `submitServiceControllerProvider` | Home/Submit_Service | Builds `SubmitServiceParams` from all the above and submits |
| `myOrdersControllerProvider` | MyOrders | Holds `OrdersFilterState`; dispatches search/filters to the tab controller by index |
| `today/tomorrow/customDateOrdersControllerProvider` | MyOrders | Paginated orders per tab |
| `appControllerProvider` / `appServiceProvider` | app | Version check + update dialog |

**Sync between providers:**
- `EmployeesController.fetchEmployees` and `SubmitServiceController.submitService` read `availabilityControllerProvider` to build their requests.
- `DriversPaymentController` reads employees, availability and deep clean state to compute cost.
- After a successful submit, `SubmitServiceController` invalidates the employees, customer, availability, payment and deep clean providers.

---

## 7. Data Models (Freezed)

- Newer models are `@freezed` with `fromJson` and `@JsonKey(name: 'snake_case')`:
  - `MyOrders/domain/models/<model>/` (one folder per model), `deep_clean/domain/models/`, `app/domain/`, `Pagination`.
- Older models are plain `@JsonSerializable()` classes in `data/models/` (Auth, Customer, Employees, Driver_Payment, Availability, report, settings). Many wrap the full envelope (`status_code`, `error`, `message`, `data`, `pagination`).
- Request params are `Equatable` classes (`LoginParams`, `AddCustomerParams`, `GetEmployeesParams`) or have a `toMap()` (`SubmitServiceParams`).
- Lists in Freezed models use `@Default([])`.

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated files (`*.g.dart`, `*.freezed.dart`, `app_router.gr.dart`, `lib/gen/*`) **are** committed.

Main models:
- `VersionUpdate`: `android_version`, `ios_version`, `app_update_required`, `app_update_message`, `android_url`, `ios_url`.
- `Customers`: `customer_id`, `customer_name`.
- `PackagesData`: `id` (e.g. `Daily`, package names), `number_of_visits`.
- `Employee`: `name` (id), `employee_name`, `designation`, `service_cost`, `shift`. Equality is by `employee_name` + `shift`.
- `ServiceItemModel`: `item_code`, `item_name`, `rate`.
- `Driver`: `driver_id`, `full_name`. `Discount`: `id`, `title`, `discount_percentage`. `CustomerBalanceData`: `outstanding_balance`, `advance_balance`.
- `OrderSummary` / `VisitSummary` (local only): visit number, date, shift, service category, employees.
- `ServicesOrder`: `orders: List<Order>`, `totals` (outstanding / net / received).
- `Order`: `service_order_id`, `status`, `posting_date`, `service_type`, `method_of_payment`, amounts, `customer_name`, `supervisor_name`, `visit_number`, `total_number_of_visits`, `service_shift`.
- `OrderDetails`: `status`, `supervisor`, `customer` (location, `location_url`, zone, phone), `driver` (+ status timeline), `date`, `service_type`, `shift_type`, `with_cleaning_supplies`, discount, amounts, `method_of_payment`, `skipcash_link`, `staff_appointment`, `note`, `days`.
- `Appointment`: `log_id`, `employee`, `employee_name`, `date`, `service_type`, `service_shift`, `driver_status`, `log_status`, `supervisor_name`.
- `OrdersReport`: `orders: List<ReportModel>`, `totals`.

---

## 8. Features

### Auth: Login & session
| Screen | What it does |
|---|---|
| `LoginScreen` | Email + password login for supervisors |

- Controllers:
  - `AuthController` (autoDispose): `login`, `logout`, `forgotPassword`.
  - `UserData` (keepAlive): stores `token`, `user_name`, `user_id` in SharedPreferences.
- Flow:
  1. POST `authentication.login` as form data with `action=supervisor`.
  2. Save `data.token` and `full_name` (user id is always saved as `0`).
  3. `isAuthinticatedProvider` turns true → `IntroScreen` replaces with `MainRoute`.
- Notes: `forgotPassword` exists in the repository but has no UI.

### Home: Service selection & customer
| Screen | What it does |
|---|---|
| `HomeContentScreen` | Five service cards: On Call, Packages, Deep Clean, Maintenance, Overtime |
| `CustomerScreen` | Searchable, paginated customer list; add customer dialog; select one customer |

- Controllers:
  - `CustomerController` (autoDispose): `fetchCostumers`, `onLoadMoreCostumers`, `searchCustomer`, `toggleCustomer`, `addCustomer`.
- Flow:
  1. Tap a service → `availabilityController.selectService('<Service name>')` → `CustomerRoute(serviceType)`.
  2. Select (or add) a customer. Add customer sends type (`Company` / `Individual` / `On Call`), name, QID, phone, zone, location, location URL.
  3. **Next**: Deep Clean / Maintenance → `DeepCleanRoute`; On Call / Packages / Overtime → `EmployeesRoute`.

### Home: Employees & visits (On Call / Packages)
| Screen | What it does |
|---|---|
| `EmployeesScreen` | Opens the filter sheet on first load, lists available employees (paginated, searchable), lets the user select employees |
| Filter sheet (`showServiceFilterSheet`) | Service category, package (Packages only), shift / part time / overtime hours, week days, start date or calendar dates |
| `OrderSummaryPage` | Packages only: visit-by-visit summary before payment |

- Controllers:
  - `AvailabilityController` (autoDispose): `fetchPackages`, `selectShift`, `selectDate`, `selectPackage`, `toggleDaySelection`, `updateManualSelection`, `assignEmployees`, `buildOrderSummary`, `resetAllSelections`.
  - `EmployeesController` (autoDispose): `fetchEmployees`, `onLoadMoreEmployees`, `searchEmployee`, `selectServiceCategory`, `setOvertimeHours`, `resetOvertimeHours`, `selectEmployee` / `unSelectEmployee`.
- Flow (On Call / "Daily"):
  1. Pick category, shift and date in the filter → fetch employees with `service_type=Daily`. Overtime follows the same flow with `service_type=Overtime` plus `overtime_hours`.
  2. Select employees → **Next** → `DriverPaymentRoute`.
- Flow (Packages / "Flexible"):
  1. Pick a package (number of visits), shift, week days and start date → dates are generated (see §9).
  2. Fetch employees with `service_type=Flexible`, select, **Save** → employees are locked to the remaining dates (`assignEmployees`).
  3. Repeat filter + Save until every visit has employees (a dialog shows how many are missing).
  4. **Next** → `OrderSummaryPage` → `DriverPaymentRoute`.

### Home: Deep Clean & Maintenance
| Screen | What it does |
|---|---|
| `DeepCleanScreen` | Pick shift (Morning / Evening) and date |
| `ServiceDetailsScreen` | Add one or more service item cards (from `service_items`); Maintenance also asks for quantity (number of devices) |
| `OrderSummaryScreen` | Items, quantities and subtotal → **Next** to payment |

- Controllers:
  - `DeepCleanController` (autoDispose): `fetchServices`, `selectShift`, `selectDate`, `addServiceCard`, `selectServiceAt`, `setQty`, `removeServiceCard`, `removeChosenService`, `reset`.
- Notes: the mode (`HomeServiceMode.deepClean` / `.maintenance`) comes from the selected service type and decides the `service_type` query and whether the qty field shows.

### Home: Driver & payment, submit
| Screen | What it does |
|---|---|
| `DriverPaymentScreen` | Driver (paginated dropdown, first one preselected), cleaning supplies yes/no + editable fee, discount type or manual total, payment method (SkipCash / Cash), use advance balance, note, customer outstanding/advance balance, **Submit** |

- Controllers:
  - `DriversPaymentController` (autoDispose): `fetchDrivers`, `onLoadMoreDrivers`, `getDiscountType`, `getCustomerBalance`, `selectDiscount`, `overrideTotalCost`, `withCleaningSupplies`, `editFeesAmount`, `selectPaymentMethod`, `idAdvancedToggle`, `setNote`, `calculateTotalCost`.
  - `SubmitServiceController` (autoDispose): `submitService()`.
- Flow:
  1. `submitService` builds `SubmitServiceParams` from customer, availability, employees, deep clean and payment states.
  2. POST JSON to `create_service_order`; success only if body `status_code == 200`.
  3. On success: invalidate flow providers, `replaceAll([MainRoute(children: [HomeRoute()])])`, success dialog. On error: error dialog with the server message.

### MyOrders: Orders, details, appointments
| Screen | What it does |
|---|---|
| `MyOrdersContentScreen` | Search field + 3 tabs: **Pick date** (opens date picker), **Today** (default), **Tomorrow**; status + shift filter menu |
| `OrderDetailsScreen` | Customer, driver status timeline, service, amounts, SkipCash link, map link; **Share to WhatsApp**; **Appointments**; **Cancel order** with confirm dialog |
| `AppoinmentScreen` | Paginated staff appointment logs for one order; each log can be shared to WhatsApp |

- Controllers:
  - `MyOrdersController` (keepAlive): `searchOrder(tabIndex)`, `updateStatus`, `updateShiftType`, `clearFilters`, `applyFilters(tabIndex)`.
  - `CustomDateOrdersController`, `TodayOrdersController`, `TomorrowOrdersController` (autoDispose): fetch / load more / refresh / search / filters, using `for_date` or `date_type=today|tomorrow`.
  - `OrderDetailsController`, `CancellingOrderController`, `AppointmentController` (autoDispose).
- Notes: tab widgets are named `CustomDateOrdersScreen`, `AcceptedOrdersScreen` (= Today) and `CanceledOrdersScreen` (= Tomorrow).

### report: Orders report
| Screen | What it does |
|---|---|
| `ReportScreen` | Header with total net / received / outstanding amounts and a paginated list of orders |

- Controllers:
  - `ReportController` (autoDispose): `getReport(page)`, `loadNextPage`, `refreshOrders`.
- Notes: opened from Settings → **Report**.

### settings: Settings
| Screen | What it does |
|---|---|
| `SettingsScreen` | "Report" menu item and **Log out** button |

- Notes: profile, language and settings controller/repo code is fully commented out.

---

## 9. Business Rules

| Topic | Rule |
|---|---|
| Users | Only supervisors use the app; login and order lists send `action=supervisor`. |
| Service types | `On Call`, `Packages`, `Deep Clean`, `Maintenance`, `Overtime` (`ServiceType`). On Call → backend `service_type=Daily`; Packages → `Flexible`; Overtime → `Overtime` with a real shift; Deep Clean / Maintenance → their own name with `service_items`. |
| Packages | `number_of_visits` from `service_types`. Visits = generated dates. Body sends `flexible_option: "<visits> visits"` and employees per date. |
| Visit generation | Starting the day **after** the selected date, take each day whose weekday is selected until the package's visit count is reached (max 365 days scanned). Already assigned dates are kept. Manual calendar selection is capped at the remaining slots. Part time cannot use the same date twice. |
| Shifts | `Morning Shift` (default), `Evening Shift`, `Full Day`, `Part Time` (needs a sub-shift). The Overtime service also sends `overtime_hours` (Morning / Evening 1–5, default 5; Full Day default 10) and no `service_category`. Orders created before the change have `service_type=Daily` + `shift_type=OverTime` and are only displayed. Deep clean: Morning / Evening. |
| Service category | `Flexible` (default), `on Call`, `Stay - In`, `Company`. Stored per visit date. |
| Cleaning supplies | Not for Packages (0). Full Day = 100 QR, other shifts = 50 QR. The fee can be edited. |
| Cost | On Call / Packages: sum of `service_cost` of selected/assigned employees. Deep Clean / Maintenance: Σ `rate × qty`. Net = total − discount% + cleaning fee. |
| Discount | Choose a discount type (percentage), or type a new total: the percentage is recalculated `(base − new) / base × 100`, clamped 0–100. |
| Payment | `SkipCash` (default) or `Cash`. Optional "use advance payment". Customer outstanding and advance balances are shown. |
| Order status | `Completed`, `Pending for Outstanding Balance` (shown as **POB**), `Cancelled`, `Closed`. Filter "All" sends no status. |
| Order lists | `date_type=today` / `tomorrow`, or `for_date=yyyy-MM-dd`; optional `shift_type`, `search`. Page size 10. |
| WhatsApp share | Message includes booking no., supervisor, customer, zone/location, phone, map URL, driver, date, service, shift, duration (**Full Day = 10 h, else 5 h**), days, cleaners, cleaning material, note, amount in **QR**, and the SkipCash link when paid by SkipCash. |
| App version | Compares the installed version with `android_version` / `ios_version`. Lower → update dialog; forced when `app_update_required` is true. |
| Session | HTTP 401 or Frappe `PermissionError` → logout and go to Login. |
| Dates | All API dates are `yyyy-MM-dd`. |

---

## 10. Localization, Theme & UI Conventions

**Localization:**
- Use `easy_localization` with `assets/translations/{en,ar}.json`.
- Keys are constants in `AppStrings` ([lib/src/manager/app_strings.dart](lib/src/manager/app_strings.dart)). Use `context.tr(AppStrings.key)` / `AppStrings.key.tr()`; never hard-code user-facing text.
- Change the language with `currentLanguageProvider.notifier.changeLanguage(context, code)` (no UI calls it today).
- `ar.json` has about half the keys of `en.json`; many dialogs still have hard-coded English text.

**Theme:**
- `AppColors` ([lib/src/theme/app_colors.dart](lib/src/theme/app_colors.dart)): primary `#1E71A3`, scaffold `#E9EFFE`, dark blue `#003A5D`, green `#0BA366`, red `#F0453F`, grey text `#7C7F88`. Never hard-code colors.
- `AppTheme` ([lib/src/theme/app_theme.dart](lib/src/theme/app_theme.dart)), exposed as `appThemeProvider`:
  - Uses Material `TextTheme` (`displayLarge/Medium/Small`, `bodyLarge/Medium`, …) + ScreenUtil `.sp`.
  - Read styles with `Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 20.sp)` or `context.textTheme`.
- Fonts are local assets: **Poppins** (default) and **InstrumentSans** (`FontFamily`). No `google_fonts`.
- Sizes use ScreenUtil (`.w .h .sp .r`) on a **393×852** design. Spacing helpers: `24.verticalSpace`, `10.horizontalSpace`.
- Assets are accessed through `flutter_gen`: `Assets.images.xxx.svg()`.

**Widgets:**
- Keep widgets small and stateless where possible.
- Name them `ScreenName + Description`.
- Put them in `presentation/widgets/` of the feature (the report feature uses `widgets/report_page/report_page_<widget>.dart`).

**Helpers:**
- Messages: `ScaffoldMessenger` `SnackBar` (`AppMessages` with `bot_toast` exists but is unused)
- Dialogs: `AppDialogs` (`loading`, `close`, `success`, `error`, `confirm`, `showUpdateDialog`); many screens still use inline `AlertDialog`
- Buttons and app bar: `CustomButton` (extends `ElevatedButton`, `onPressed: null` = disabled), `CustomAppbar` (`isHome`, `hasBackArrow`, `withTabs`, `tabController`, `onTabTap`), `CustomBackArrowWidget`
- States (error / empty): `AppErrorWidget`, `SimpleErrorWidget`; loading `FadeCircleLoadingIndicator`
- Lists: `AppPaginationWidget` (`pull_to_refresh`) with `onLoadMore` / `onRefresh`
- Spacing: `int.verticalSpace` / `int.horizontalSpace`, `Widget` padding/alignment extensions

---

## 11. Push Notifications

- No push notifications are active.
- Firebase and `notificationServiceProvider` initialization are commented out in `AppInitializer`.
- **Not finished:** N/A (no FCM token is sent; `EndPoints.sendFcmToken` belongs to another project).

---

## 12. Getting Started

**Requirements:** Flutter ≥ 3.47 (Dart ≥ 3.13, per `pubspec.lock`), Android Studio, Xcode (macOS). Shorebird CLI only if you ship OTA patches.

```bash
git clone https://github.com/akwadqa/hcs_app.git
cd hcs_app
git checkout refactor
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

**Config you need:**

| File / setting | Purpose |
|---|---|
| `lib/src/constants/Api/app.env` | `BASE_URL` (Frappe `…/api/method`), `IMAGE_BASE_URL`. Loaded at startup and bundled as an asset |
| `android/key.properties` | `keyAlias`, `keyPassword`, `storePassword`, `storeFile` for release signing (ask the team lead) |
| `shorebird.yaml` | Shorebird `app_id` for OTA patches |
| Backend user | A Frappe user with the supervisor role |

**Permissions used:**
- Android: `INTERNET`, `ACCESS_NETWORK_STATE`
- iOS: `LSApplicationQueriesSchemes` → `whatsapp` (for WhatsApp sharing)

---

## 13. Build & Release

- **Versioning:** bump `version:` in `pubspec.yaml` (`x.y.z+build`). Keep it in line with `app_version` on the backend, or users will see the update dialog.
- **Android:** `flutter build appbundle --release`. `applicationId`/`namespace` `qa.app.hcs`, `targetSdk 36`. Release uses `key.properties`; without it, it **falls back to debug signing**.
- **iOS:** `flutter build ipa --release`. Bundle id `qa.app.hcs`, display name `HCS`.
- **OTA:** Shorebird (`shorebird release` / `shorebird patch`).
- **Icons:** `flutter_launcher_icons` from `assets/images/logo.png` (`dart run flutter_launcher_icons`).
- **Splash:** `flutter_native_splash.yaml` (`splash_logo.png` on `background.png`, Android 12 color `#EBF4FF`) → `dart run flutter_native_splash:create`.
- **Commit style:** free text, often a list: `- Add deep clean feature. - Add maintenance. - Handle app version checker.`

---

## 14. Known Issues & Tech Debt

**Security:**
- `app.env` is committed to git and bundled in the APK/IPA as an asset, so the backend URL is public. Never put secrets in it.
- The auth token is stored in plain `SharedPreferences`.
- `PrettyDioLogger` and `RemoteInterceptor` log headers (including `Authorization`) and bodies in **all** build modes; guard them with `kDebugMode`.
- Release builds silently use debug signing when `key.properties` is missing.

**Platform:**
- Import paths mix case (`features/Auth` vs `features/auth`, `constants/Api` vs `constants/api`). This works on Windows/macOS but **fails on case-sensitive file systems** (Linux CI), and Dart may treat them as two libraries (two copies of the same provider).
- Build output `android/build/reports/problems/problems-report.html` is tracked in git.
- Splash lasts ≈ 4 s because `main.dart` adds a fixed extra 2 s delay.

**Code quality:**
- Two state patterns (Equatable + `RequestStates` vs `AsyncNotifier`) and two layer layouts (with/without datasource). Pick one for new code (the MyOrders style).
- Booking flow state is spread across 5 autoDispose providers that read each other; easy to break.
- `Pagination` is redefined in 4 model files; there is also a shared Freezed `Pagination`.
- `initializeProviders` / `handleSplashScreen` exist in both `main.dart` and `app_initializer.dart`.
- Many `debugPrint`s, `print`s and large commented blocks.
- Misspelled names: `appoitnment_model`, `add_cutomer_mdoel`, `submit_servcie_repo`, `AppoinmentRoute`, `isAuthinticated`, `orderCancelltion`, `extenssions`, `fetchCostumers`.
- Misleading names: `AcceptedOrdersScreen` = Today tab, `CanceledOrdersScreen` = Tomorrow tab.
- Hard-coded English strings in dialogs and enums; `ar.json` is incomplete.
- No tests besides the default `test/widget_test.dart`.

**Bugs:**
- `CurrentLanguage.getLanguage` always ends with `state = 'en'`, so a saved locale is ignored.
- `RemoteInterceptor.onError` reads `responseData['exc_type']` even when there is no response (timeout / no internet) → `NoSuchMethodError` instead of the typed exception. `transformTimeout` throws `UnimplementedError`.
- Old repositories use `response.message` on a Dio `Response` (no such field) in their error branch.
- `SubmitServiceParams.toMap`: `outstanding_balance` is always `1` (`== true || != null` on a non-null bool).
- `overrideTotalCost` uses `state.discountType[6]` → `RangeError` if the backend returns fewer than 7 discount types.
- `fetchDrivers` reads `data[0]` → crashes when there are no drivers.
- `CustomerState.copyWith` / `DriverPaymentState.copyWith` reset `selectedCustomer` / `currentCustomersPage` / `currentDriversPage` when not passed (e.g. reloading customers clears the selection).
- `UserData.setData` always saves user id `0`; `removeData` does not remove `user_name`.
- `SubmitServiceController.submitService` rethrows `""` after setting the error state.

**Unused code** (candidates for removal):
- `src/di/services_locator.dart` (GetIt, fully commented), `src/error/failure.dart`, `src/constants/Api/end_points.dart` (`ehtezam` endpoints), `src/constants/Api/services_urls.dart` (commented).
- `ServiceConfigurationScreen` and `DaysSelectionScreen` (registered, no navigation reaches them), `SettingsContentScreen`.
- `PendingOrdersScreen` + `PendingOrdersController`.
- Deep clean: `deep_clean_mock.dart`, `deep_clean_customer_screen.dart` (commented), `DeepCleanServiceModel`, `ServiceField`, `DeepCleanServicesResponse`, `DeepCleanOrderParams`, `DeepCleanRepository.createOrder` (returns a fake success on error).
- Settings: `settings_repo.dart`, `settings_controller.dart` (commented), `settings_state.dart`, `profile_model.dart`, `profile_params.dart`, `language_selector.dart`.
- Utils/widgets: `AppMessages`, `AppAlert`, `CustomButtonWidget`, `MagneticScrollPhysics`, `ArabicNumberInputFormatter`, `CardNumberInputFormatter`, `app_empty_data_widget.dart` (commented).
- Packages: `cached_network_image`, `bcrypt`, `dotenv` (non-Flutter), `bot_toast` (only used by unused `AppMessages`).
