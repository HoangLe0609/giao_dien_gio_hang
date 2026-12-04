import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/empty_state.dart';
import 'gd06_product_list_screen.dart';

// =====================================================
// DỮ LIỆU ĐƠN HÀNG
// =====================================================

class OrderItem {
  final String id;
  final String orderCode;
  final String productName;
  final String price;
  final String status;
  final String group;
  final Color statusColor;
  final IconData icon;

  const OrderItem({
    required this.id,
    required this.orderCode,
    required this.productName,
    required this.price,
    required this.status,
    required this.group,
    required this.statusColor,
    required this.icon,
  });
}

// =====================================================
// WIDGET ẢNH SẢN PHẨM DÙNG HERO
// =====================================================

Widget buildOrderImage(OrderItem order, {double size = 68}) {
  return Hero(
    tag: 'order-${order.id}',
    child: ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: size,
        height: size,
        color: AppColors.fieldBackground,
        child: Icon(
          order.icon,
          size: size * 0.5,
          color: AppColors.textSecondary,
        ),
      ),
    ),
  );
}

// =====================================================
// MÀN HÌNH ĐƠN HÀNG CÓ TAB
// =====================================================

class OrdersTabScreen extends StatefulWidget {
  const OrdersTabScreen({super.key});

  @override
  State<OrdersTabScreen> createState() => _OrdersTabScreenState();
}

class _OrdersTabScreenState extends State<OrdersTabScreen>
    with SingleTickerProviderStateMixin {
  // TAB CONTROLLER
  late TabController tabController;

  // DỮ LIỆU ĐƠN HÀNG MẪU
  final List<OrderItem> orders = const [
    // CHỜ XỬ LÝ
    OrderItem(
      id: 'order01',
      orderCode: '#DH-2026-0148',
      productName: 'iPhone 15 Pro Max 256GB',
      price: '21.990.000 ₫',
      status: 'Chờ xác nhận',
      group: 'pending',
      statusColor: Color(0xFFFF9800),
      icon: Icons.phone_iphone,
    ),

    OrderItem(
      id: 'order02',
      orderCode: '#DH-2026-0147',
      productName: 'Samsung Galaxy S24 Ultra',
      price: '22.990.000 ₫',
      status: 'Chờ lấy hàng',
      group: 'pending',
      statusColor: Color(0xFFFF9800),
      icon: Icons.smartphone,
    ),

    OrderItem(
      id: 'order03',
      orderCode: '#DH-2026-0146',
      productName: 'MacBook Air M3 13 inch',
      price: '24.990.000 ₫',
      status: 'Chờ xác nhận',
      group: 'pending',
      statusColor: Color(0xFFFF9800),
      icon: Icons.laptop,
    ),

    OrderItem(
      id: 'order04',
      orderCode: '#DH-2026-0145',
      productName: 'Tai nghe Bluetooth chống ồn',
      price: '990.000 ₫',
      status: 'Chờ lấy hàng',
      group: 'pending',
      statusColor: Color(0xFFFF9800),
      icon: Icons.headphones,
    ),

    OrderItem(
      id: 'order05',
      orderCode: '#DH-2026-0144',
      productName: 'Chuột không dây Logitech',
      price: '450.000 ₫',
      status: 'Chờ xác nhận',
      group: 'pending',
      statusColor: Color(0xFFFF9800),
      icon: Icons.mouse,
    ),

    // ĐANG GIAO
    OrderItem(
      id: 'order06',
      orderCode: '#DH-2026-0143',
      productName: 'Laptop Dell Inspiron 15',
      price: '15.990.000 ₫',
      status: 'Đang giao',
      group: 'shipping',
      statusColor: Color(0xFF2864D9),
      icon: Icons.laptop,
    ),

    OrderItem(
      id: 'order07',
      orderCode: '#DH-2026-0142',
      productName: 'Xiaomi Redmi Note 13 Pro',
      price: '7.490.000 ₫',
      status: 'Đang giao',
      group: 'shipping',
      statusColor: Color(0xFF2864D9),
      icon: Icons.smartphone,
    ),

    OrderItem(
      id: 'order08',
      orderCode: '#DH-2026-0141',
      productName: 'Tai nghe Bluetooth',
      price: '990.000 ₫',
      status: 'Đang giao',
      group: 'shipping',
      statusColor: Color(0xFF2864D9),
      icon: Icons.headphones,
    ),

    // ĐÃ GIAO
    OrderItem(
      id: 'order09',
      orderCode: '#DH-2026-0140',
      productName: 'iPhone 15 Pro Max',
      price: '21.990.000 ₫',
      status: 'Đã giao',
      group: 'delivered',
      statusColor: Color(0xFF28A745),
      icon: Icons.phone_iphone,
    ),

    OrderItem(
      id: 'order10',
      orderCode: '#DH-2026-0139',
      productName: 'Samsung Galaxy S24 Ultra',
      price: '22.990.000 ₫',
      status: 'Đã giao',
      group: 'delivered',
      statusColor: Color(0xFF28A745),
      icon: Icons.smartphone,
    ),

    OrderItem(
      id: 'order11',
      orderCode: '#DH-2026-0138',
      productName: 'MacBook Air M3',
      price: '24.990.000 ₫',
      status: 'Đã giao',
      group: 'delivered',
      statusColor: Color(0xFF28A745),
      icon: Icons.laptop,
    ),
  ];

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  // LẤY ĐƠN HÀNG THEO TRẠNG THÁI
  List<OrderItem> getOrders(String group) {
    return orders.where((order) => order.group == group).toList();
  }

  // THANH TIÊU ĐỀ
  Widget buildOrderTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: tabController,

        // MÀU CHỮ
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textSecondary,

        // GẠCH CHÂN TAB ĐƯỢC CHỌN
        indicatorColor: AppColors.primary,
        indicatorWeight: 3,

        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),

        unselectedLabelStyle: const TextStyle(fontSize: 13),

        tabs: const [
          Tab(text: 'Chờ xử lý'),
          Tab(text: 'Đang giao'),
          Tab(text: 'Đã giao'),
        ],
      ),
    );
  }

  // NỘI DUNG BA TAB
  Widget buildOrderTabView() {
    return TabBarView(
      controller: tabController,
      children: [
        OrderListTab(
          orders: getOrders('pending'),
          storageKey: 'pending-orders',
        ),

        OrderListTab(
          orders: getOrders('shipping'),
          storageKey: 'shipping-orders',
        ),

        OrderListTab(
          orders: getOrders('delivered'),
          storageKey: 'delivered-orders',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProductListScreen()),
              );
            }
          },
        ),
        title: const Text('Đơn hàng của tôi', style: TextStyle(fontSize: 18)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: buildOrderTabBar(),
        ),
      ),

      body: SafeArea(top: false, child: buildOrderTabView()),
    );
  }
}

// =====================================================
// DANH SÁCH ĐƠN HÀNG CỦA TỪNG TAB
// =====================================================

class OrderListTab extends StatefulWidget {
  final List<OrderItem> orders;
  final String storageKey;

  const OrderListTab({
    super.key,
    required this.orders,
    required this.storageKey,
  });

  @override
  State<OrderListTab> createState() => _OrderListTabState();
}

class _OrderListTabState extends State<OrderListTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  // MỞ CHI TIẾT ĐƠN HÀNG
  void openOrderDetail(OrderItem order) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderDetailScreen(order: order)),
    );
  }

  // NHÃN TRẠNG THÁI
  Widget buildStatusLabel(OrderItem order) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: order.statusColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        order.status,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: order.statusColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // MỘT THẺ ĐƠN HÀNG
  Widget buildOrderCard(OrderItem order) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          openOrderDetail(order);
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // ẢNH HERO
              buildOrderImage(order),

              const SizedBox(width: 12),

              // THÔNG TIN ĐƠN HÀNG
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderCode,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      order.productName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      order.price,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // TRẠNG THÁI
              buildStatusLabel(order),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // GIỮ TRẠNG THÁI TAB KHI CHUYỂN QUA LẠI
    super.build(context);

    // TAB KHÔNG CÓ ĐƠN HÀNG
    if (widget.orders.isEmpty) {
      return EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'Không có đơn hàng ở đây',
        description:
            'Các đơn hàng thuộc trạng thái này '
            'sẽ xuất hiện tại đây.',
        buttonText: 'Tiếp tục mua sắm',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductListScreen()),
          );
        },
      );
    }

    // DANH SÁCH ĐƠN HÀNG
    return ListView.builder(
      key: PageStorageKey(widget.storageKey),
      padding: const EdgeInsets.all(12),
      itemCount: widget.orders.length,
      itemBuilder: (context, index) {
        return buildOrderCard(widget.orders[index]);
      },
    );
  }
}

// =====================================================
// MÀN HÌNH CHI TIẾT ĐƠN HÀNG
// =====================================================

class OrderDetailScreen extends StatelessWidget {
  final OrderItem order;

  const OrderDetailScreen({super.key, required this.order});

  // NHÃN TRẠNG THÁI
  Widget buildStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: order.statusColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        order.status,
        style: TextStyle(color: order.statusColor, fontWeight: FontWeight.w600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết đơn hàng', style: TextStyle(fontSize: 18)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ẢNH HERO ĐƯỢC CHUYỂN TỪ THẺ ĐƠN HÀNG
            Center(child: buildOrderImage(order, size: 210)),

            const SizedBox(height: 24),

            // MÃ ĐƠN
            Text(
              order.orderCode,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),

            // TÊN SẢN PHẨM
            Text(
              order.productName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // TRẠNG THÁI
            buildStatus(),

            const SizedBox(height: 24),

            const Divider(),

            const SizedBox(height: 12),

            // GIÁ ĐƠN HÀNG
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tổng giá trị đơn hàng',
                  style: TextStyle(color: AppColors.textSecondary),
                ),

                Text(
                  order.price,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // NÚT QUAY LẠI
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Quay lại đơn hàng'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
