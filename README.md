Daraz-Style Product Listing App
This project is a Flutter application that mimics the complex scrolling behavior of e-commerce platforms like Daraz. The primary focus is on solving scroll/gesture conflicts while maintaining a single vertical scroll surface across multiple tabs.

🛠 Scroll Architecture & Implementation
1. Vertical Scroll Ownership
   The entire screen's vertical scrolling is managed by a NestedScrollView.

Header: The collapsible banner and search area are placed within the headerSliverBuilder using a SliverAppBar.

Sticky TabBar: I implemented a custom SliverPersistentHeaderDelegate to ensure the TabBar pins to the top once the header collapses.

Body: To maintain a single scrollable area, I used SliverOverlapAbsorber in the header and SliverOverlapInjector in each tab's body. This ensures that the inner list knows exactly how much space the pinned header occupies.

2. Horizontal Navigation
   Horizontal switching is implemented using a TabBarView synced with a TabController.

Gesture Coordination: The TabBarView handles horizontal swipes independently of the vertical scroll. Since the vertical scroll is owned by the outer NestedScrollView, there is no jitter or conflict when moving between tabs or scrolling down lists.

3. State & Data Management
   State Management: Used Provider for both Authentication and Product data state.

Data Fetching: Products are fetched from the FakeStoreAPI.

Pull-to-Refresh: Implemented via a RefreshIndicator wrapping the NestedScrollView, allowing users to refresh data from any active tab.

📝 Trade-offs & Decisions
Sliver Architecture: I chose a Sliver-based layout over simple ListViews because it is the only robust way to achieve a "sticky" effect and a collapsible header in a single scrollable area.

Performance: Used SliverMasonryGrid (Staggered Grid) for a modern UI look while ensuring lazy loading of items to keep memory usage low.

🚀 Run Instructions
Clone or extract the repository.

Run flutter pub get in the terminal.

Run the app using flutter run.

Test Credentials:

Username: mor_2314

Password: 83r5^_