# Route 53 Routing Policies

- **Simple**: Directs traffic to a single resource; use for single-server setups.

- **Weighted**: Distributes traffic across multiple resources based on assigned weights; ideal for load balancing and testing new versions.

- **Latency-based**: Routes traffic to the resource with the lowest latency for the user; great for optimizing global application performance.

- **Failover**: Directs traffic to a primary resource, falling back to a secondary if the primary fails; essential for high-availability setups.

- **Geolocation**: Routes traffic based on the geographic location of your users; useful for content localization or regulatory compliance.

- **Geoproximity**: Directs traffic based on the geographic location of resources and optionally shifts traffic to resources in proximity to users.

- **Multivalue Answer**: Returns multiple healthy records in response to DNS queries; similar to simple routing, but with health checking.