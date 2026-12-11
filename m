Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971517;
	b=AYhVgKCNgFAfBThBGhBM9hhlksRuwAtBujMAYoEywVKL1imHGzlum32RKHnMrcEXjoQN
	 nGbAnDyX7Sd/zM41lN9FDCGnbqObWjwFgIltJDLSs6Dl7Tat0uQB2VvA6qEKxoqr/AOaE
	 mAH3ZlsM4TScNJALiPsi5C+JxNTa68qFAQcnNkVNiZCZpaYuOWTGZJuzAMWm0qc+IlK2k
	 HIVECIL1wUQWQIBJpRqLIyojiMf4YREvWsZGrNZxL3rDaN/rl4G1QiF/Hu1DkvKMLnewm
	 0N67I+KGoEOQ1hx4yN362T2b2e/NjwMhIHBF6+SpiVC7z1bz8pGzdHUfL4y4RFNDdHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971517;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=B7UEgTjsqZR4X5IFTvxGIzH0gyYhVB8TQS6XQVToijg=;
	b=q1IAgpvmiseSkfVIACyjTvDBtYXRFyWSvc89MyiP7MMUQCg+0qq55VBUelKeUpndGVTn
	 ePbkxL4BXZFAdwKbVce2H3AVkGt1R2zQAXrRdcsYF4aUvxSKWBkQqi9GYRh9nb91eXRfz
	 67ayE9sWdm39G9NF8Q1W0+1iiC/GADGmfIQ50CsRoirOapP0B/9hEpnf7w5dm4ze9nm/p
	 hEa2dQ6bVjaPkrIsPHjg/BP7Vp9ZcxYI+syt2GcrULJd1Db1B6cTeDzZJmRN8ee8CzykU
	 /CnsUluLDzzCWOlWELRJidjU6mjSMBUynMULqDhAufSbB1kyPU7eTbYFTFG7uCT17cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIH0Q4BQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ECC606A68B;
	Fri, 11 Dec 2026 06:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIH0Q4BQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971517;
	b=br7f7foYHQ6FiJwvrCk3L09vfP8KhEaLrCkrs+z3VKDntp/79uXJ0BRIPEXyXnR0Ob0v
	 Fjs7IAz6fFy0HGHZmTjWdrA80OqPFkV6Cndn7lhmW3ISBNJllpxiz+CHFwhFFd64fTQp/
	 0T9wgXzop+tywa49ywX8j9okDVCPALJECLZpDwYERJLZM2T69292vbOYL73qsrYzovuSH
	 itWyNwIrDuNislSNE0KibQdLCkQvPWxwc3HMWnjUmYCiX2vvRaYxBaoW1Ybpu4IBrDaU/
	 FNW92k6uzRkCgilK7j8JXGXRLXlRaycdXk7NaBdEB8/zMvCDuoE1Gqg38s8oROWAgWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971517;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=B7UEgTjsqZR4X5IFTvxGIzH0gyYhVB8TQS6XQVToijg=;
	b=CFU8+doloH3P5dJLevsbtSdgFNHR5B4iYf14BqM0fUOyD8+3K5KAB4aNdVAgax8nWBDh
	 OrzFsxYgGoCRGgG7V3D21u8zPkxEOoI6tMeIicRQpcJtq5TlbdhbApJx+8gv0hrfBXKYg
	 1H/bcOnpnBEUE5nP+ZTd0euV8cNS7Pp7K0J1rjYXmMHDG2fBDRlF9Ig9DIXT53daCtfLF
	 y7Qo6ZVcP7TMaZoATQoTxBKCU1ubztK8H1u2AeBijulP4umD8ffVDDaIXIFbiTZemfMKq
	 xgsLzDbKx6fpFU5pvntBsWBHdVXD9Ed1ma2SsYDBAXuAqWyaEZN/MaAi+XuAlFr3iXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B2E61F00A10;
	Fri, 11 Dec 2026 06:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971517;
	bh=B7UEgTjsqZR4X5IFTvxGIzH0gyYhVB8TQS6XQVToijg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mIH0Q4BQMPh/dxDkh7Lcb7lp7JjjApOOovKUQKR+33FBf1DfQE8g76J/FPTRy2JH6
	 lDrHs5mjaK/IxfnWRsYkGVTt+pyA1x+qH8KJeNTqKDXWF4CH5VJFf9afwnovuzyROz
	 CJHaWCZE3zqPX6mEtGfrVmyIlDz8urFv49zc1qyvI1RXKdCLaER5stonUZs4deB7lS
	 73p8vs7EYgfoEs41sK872YFl99qCoIJkwo2X3udX0Rn+wMUz4foTUFf/3KrWeo7x6j
	 eNGR75bz2khhCFRJPgpFA8RFpdj0QtKnFmGjjFHs44L8fqYCLBhzujPLsnIVpOP5Eb
	 JCW5xDzaJWw9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1A9F5258F;
	Fri, 11 Dec 2026 06:45:15 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:43:10 +0000
Subject: [PATCH 6.1.y 2/2] bonding: prevent potential infinite loop in
 bond_header_parse()
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rdma-bond-61-v1-2-8ef750bfa8b9@certik.com>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
In-Reply-To: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
To: stable@vger.kernel.org
Cc: Chris Mason <clm@meta.com>, Chuck Lever <chuck.lever@oracle.com>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>, linux-nfs@vger.kernel.org, 
 linux-rdma@vger.kernel.org, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jay Vosburgh <jv@jvosburgh.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, 
 linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
 linux-wpan@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971388; l=11035;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=ZiTB7yjwTQmiZah5FQANmENfIvVJ4yf7UhNSVzK1hTE=;
 b=8BueovcUJ0TJzXtIwJ5wTPg23MSdUQH0fmEFyN8XBzk4Ad3fOeq6BygcvGehTOqXnwnVlA3af
 pZYSvorkDsnAuoc6vT0IDxNamZsdD4YZc7JyOiUJvKmoAt3wiVmwbY3
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Eric Dumazet <edumazet@google.com>

commit b7405dcf7385445e10821777143f18c3ce20fa04 upstream.

bond_header_parse() can loop if a stack of two bonding devices is setup,
because skb->dev always points to the hierarchy top.

Add new "const struct net_device *dev" parameter to
(struct header_ops)->parse() method to make sure the recursion
is bounded, and that the final leaf parse method is called.

Fixes: 950803f72547 ("bonding: fix type confusion in bond_setup_by_slave()")
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@shopee.com>
Tested-by: Jiayuan Chen <jiayuan.chen@shopee.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Link: https://patch.msgid.link/20260315104152.1436867-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.1.y: update team, airo, and hostap callbacks ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y still has header_ops->parse() users in team, airo and hostap,
so those callbacks take the new dev argument as well.

Tested on v6.1.194:
- x86_64 W=1 builds of all nine touched objects, base vs patched, no
  new warnings
- under QEMU/KVM with stacked bonds over GRE: the base kernel recurses
  in bond_header_parse() through tpacket_rcv() until the stack guard
  panics; the patched kernel receives the inner packet on the top bond
  and tears the devices down cleanly. The team, airo and hostap
  callbacks were built but not run.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/firewire/net.c                             | 5 +++--
 drivers/net/bonding/bond_main.c                    | 8 +++++---
 drivers/net/team/team.c                            | 6 +++---
 drivers/net/wireless/cisco/airo.c                  | 3 ++-
 drivers/net/wireless/intersil/hostap/hostap_main.c | 1 +
 include/linux/etherdevice.h                        | 3 ++-
 include/linux/if_ether.h                           | 3 ++-
 include/linux/netdevice.h                          | 6 ++++--
 net/ethernet/eth.c                                 | 9 +++------
 net/ipv4/ip_gre.c                                  | 3 ++-
 net/mac802154/iface.c                              | 4 +++-
 net/phonet/af_phonet.c                             | 5 ++++-
 12 files changed, 34 insertions(+), 22 deletions(-)

diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
index 75fdda6171df..0119413d4e52 100644
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -257,9 +257,10 @@ static void fwnet_header_cache_update(struct hh_cache *hh,
 	memcpy((u8 *)hh->hh_data + HH_DATA_OFF(FWNET_HLEN), haddr, net->addr_len);
 }
 
-static int fwnet_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int fwnet_header_parse(const struct sk_buff *skb, const struct net_device *dev,
+			      unsigned char *haddr)
 {
-	memcpy(haddr, skb->dev->dev_addr, FWNET_ALEN);
+	memcpy(haddr, dev->dev_addr, FWNET_ALEN);
 
 	return FWNET_ALEN;
 }
diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 3944217d090f..d97d62f69626 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1564,9 +1564,11 @@ static int bond_header_create(struct sk_buff *skb, struct net_device *bond_dev,
 	return ret;
 }
 
-static int bond_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int bond_header_parse(const struct sk_buff *skb,
+			     const struct net_device *dev,
+			     unsigned char *haddr)
 {
-	struct bonding *bond = netdev_priv(skb->dev);
+	struct bonding *bond = netdev_priv(dev);
 	const struct header_ops *slave_ops;
 	struct slave *slave;
 	int ret = 0;
@@ -1576,7 +1578,7 @@ static int bond_header_parse(const struct sk_buff *skb, unsigned char *haddr)
 	if (slave) {
 		slave_ops = READ_ONCE(slave->dev->header_ops);
 		if (slave_ops && slave_ops->parse)
-			ret = slave_ops->parse(skb, haddr);
+			ret = slave_ops->parse(skb, slave->dev, haddr);
 	}
 	rcu_read_unlock();
 	return ret;
diff --git a/drivers/net/team/team.c b/drivers/net/team/team.c
index f96b1d581716..c48a7038c052 100644
--- a/drivers/net/team/team.c
+++ b/drivers/net/team/team.c
@@ -2217,9 +2217,9 @@ static int team_header_create(struct sk_buff *skb, struct net_device *team_dev,
 	return ret;
 }
 
-static int team_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int team_header_parse(const struct sk_buff *skb,
+			     const struct net_device *dev, unsigned char *haddr)
 {
-	const struct net_device *dev = skb->dev;
 	const struct header_ops *port_ops;
 	struct team_port *port;
 	int ret = 0;
@@ -2238,7 +2238,7 @@ static int team_header_parse(const struct sk_buff *skb, unsigned char *haddr)
 			dev = port->dev;
 			continue;
 		}
-		ret = port_ops->parse(skb, haddr);
+		ret = port_ops->parse(skb, port->dev, haddr);
 		break;
 	}
 	rcu_read_unlock();
diff --git a/drivers/net/wireless/cisco/airo.c b/drivers/net/wireless/cisco/airo.c
index f6362429b735..6f49facdcc0e 100644
--- a/drivers/net/wireless/cisco/airo.c
+++ b/drivers/net/wireless/cisco/airo.c
@@ -2437,7 +2437,8 @@ void stop_airo_card(struct net_device *dev, int freeres)
 
 EXPORT_SYMBOL(stop_airo_card);
 
-static int wll_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int wll_header_parse(const struct sk_buff *skb,
+			    const struct net_device *dev, unsigned char *haddr)
 {
 	memcpy(haddr, skb_mac_header(skb) + 10, ETH_ALEN);
 	return ETH_ALEN;
diff --git a/drivers/net/wireless/intersil/hostap/hostap_main.c b/drivers/net/wireless/intersil/hostap/hostap_main.c
index 787f685e70b4..8ba1a709fe47 100644
--- a/drivers/net/wireless/intersil/hostap/hostap_main.c
+++ b/drivers/net/wireless/intersil/hostap/hostap_main.c
@@ -575,6 +575,7 @@ void hostap_dump_tx_header(const char *name, const struct hfa384x_tx_frame *tx)
 
 
 static int hostap_80211_header_parse(const struct sk_buff *skb,
+				     const struct net_device *dev,
 				     unsigned char *haddr)
 {
 	memcpy(haddr, skb_mac_header(skb) + 10, ETH_ALEN); /* addr2 */
diff --git a/include/linux/etherdevice.h b/include/linux/etherdevice.h
index 83806b3be348..be27d0d9d8b3 100644
--- a/include/linux/etherdevice.h
+++ b/include/linux/etherdevice.h
@@ -70,7 +70,8 @@ extern const struct header_ops eth_header_ops;
 
 int eth_header(struct sk_buff *skb, struct net_device *dev, unsigned short type,
 	       const void *daddr, const void *saddr, unsigned len);
-int eth_header_parse(const struct sk_buff *skb, unsigned char *haddr);
+int eth_header_parse(const struct sk_buff *skb, const struct net_device *dev,
+		     unsigned char *haddr);
 int eth_header_cache(const struct neighbour *neigh, struct hh_cache *hh,
 		     __be16 type);
 void eth_header_cache_update(struct hh_cache *hh, const struct net_device *dev,
diff --git a/include/linux/if_ether.h b/include/linux/if_ether.h
index 8a9792a6427a..47a0feffc121 100644
--- a/include/linux/if_ether.h
+++ b/include/linux/if_ether.h
@@ -37,7 +37,8 @@ static inline struct ethhdr *inner_eth_hdr(const struct sk_buff *skb)
 	return (struct ethhdr *)skb_inner_mac_header(skb);
 }
 
-int eth_header_parse(const struct sk_buff *skb, unsigned char *haddr);
+int eth_header_parse(const struct sk_buff *skb, const struct net_device *dev,
+		     unsigned char *haddr);
 
 extern ssize_t sysfs_format_mac(char *buf, const unsigned char *addr, int len);
 
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 5ef240eec445..c1492ac97352 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -306,7 +306,9 @@ struct header_ops {
 	int	(*create) (struct sk_buff *skb, struct net_device *dev,
 			   unsigned short type, const void *daddr,
 			   const void *saddr, unsigned int len);
-	int	(*parse)(const struct sk_buff *skb, unsigned char *haddr);
+	int	(*parse)(const struct sk_buff *skb,
+			 const struct net_device *dev,
+			 unsigned char *haddr);
 	int	(*cache)(const struct neighbour *neigh, struct hh_cache *hh, __be16 type);
 	void	(*cache_update)(struct hh_cache *hh,
 				const struct net_device *dev,
@@ -3124,7 +3126,7 @@ static inline int dev_parse_header(const struct sk_buff *skb,
 
 	if (!dev->header_ops || !dev->header_ops->parse)
 		return 0;
-	return dev->header_ops->parse(skb, haddr);
+	return dev->header_ops->parse(skb, dev, haddr);
 }
 
 static inline __be16 dev_parse_header_protocol(const struct sk_buff *skb)
diff --git a/net/ethernet/eth.c b/net/ethernet/eth.c
index 1ee90b52f9e0..3b652bf654ca 100644
--- a/net/ethernet/eth.c
+++ b/net/ethernet/eth.c
@@ -195,14 +195,11 @@ __be16 eth_type_trans(struct sk_buff *skb, struct net_device *dev)
 }
 EXPORT_SYMBOL(eth_type_trans);
 
-/**
- * eth_header_parse - extract hardware address from packet
- * @skb: packet to extract header from
- * @haddr: destination buffer
- */
-int eth_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+int eth_header_parse(const struct sk_buff *skb, const struct net_device *dev,
+		     unsigned char *haddr)
 {
 	const struct ethhdr *eth = eth_hdr(skb);
+
 	memcpy(haddr, eth->h_source, ETH_ALEN);
 	return ETH_ALEN;
 }
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 3648b9ca7441..c10b77afb480 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -882,7 +882,8 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 	return -(t->hlen + sizeof(*iph));
 }
 
-static int ipgre_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int ipgre_header_parse(const struct sk_buff *skb, const struct net_device *dev,
+			      unsigned char *haddr)
 {
 	const struct iphdr *iph = (const struct iphdr *) skb_mac_header(skb);
 	memcpy(haddr, &iph->saddr, 4);
diff --git a/net/mac802154/iface.c b/net/mac802154/iface.c
index 6f1e583e9f5b..137486fa6781 100644
--- a/net/mac802154/iface.c
+++ b/net/mac802154/iface.c
@@ -476,7 +476,9 @@ static int mac802154_header_create(struct sk_buff *skb,
 }
 
 static int
-mac802154_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+mac802154_header_parse(const struct sk_buff *skb,
+		       const struct net_device *dev,
+		       unsigned char *haddr)
 {
 	struct ieee802154_hdr hdr;
 
diff --git a/net/phonet/af_phonet.c b/net/phonet/af_phonet.c
index 2b582da1e88c..e38fad4144e4 100644
--- a/net/phonet/af_phonet.c
+++ b/net/phonet/af_phonet.c
@@ -129,9 +129,12 @@ static int pn_header_create(struct sk_buff *skb, struct net_device *dev,
 	return 1;
 }
 
-static int pn_header_parse(const struct sk_buff *skb, unsigned char *haddr)
+static int pn_header_parse(const struct sk_buff *skb,
+			   const struct net_device *dev,
+			   unsigned char *haddr)
 {
 	const u8 *media = skb_mac_header(skb);
+
 	*haddr = *media;
 	return 1;
 }

-- 
2.43.0


