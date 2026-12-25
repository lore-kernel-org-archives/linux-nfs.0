Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220106;
	b=nqrjWrhGkI2UqKT2ocXRmXM36R3ddeK952YWqk0ui4VGWqMF1eiJ9ap+WVtSYO/KLcLI
	 YVFOMDPaz1XUBuGlwE4OvU+vpj11hBnQ6qQE/SwULqtSOACEkW5+2zCAE2SgAfeT9w2iG
	 0OpmZ7zt3uj9Fk9HUoTvIN3gmBv2xyPkBDDxFXpe15K9GcHh7dh3cPpmtk5Bqj0b+oDNC
	 Y2v5sqdKbfCIzXdF8gsZRj0PyWpPs3GYiAg5Ebrx9kbN9lHxxmz55FBBQcNInNNeN2Fhq
	 8ezKToRAadqlR9h+r/vXW8qWLNLnlghtB1GfSMRtXuZK5U81g/SAlEFkMw3DJeg5aug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220106;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gvat8+5k0RnjYrKAJcRyBzoOS/sXGr10h3+46Bt4w2A=;
	b=QZ4XOZAqzsIpb9reHZDPVV2nu68WHUDTD7btsXLExGJdVpm9+UVt6xt/4TaRgJ9bqLYi
	 /CYzoxRmz3VNzxFlV36uFQW6tAkKKhvN5QFVSDwxs8ivlEkolc0MxfB7y4l42pltA6OCb
	 91SJDJ6c0hSl3KX/m21oAKD0RQviVpLIHdlU4nPtvp8byP/LxaNn1SrL04dLjGzwHZhRU
	 z5rNxG/R32PLejnn3bPfd5o6S1rC8OwdnTNl4foP3zcnw/XoCo6yf+m8UMsZMicd5/UFa
	 XKVZ5y9tVZ7FQJvziJJF2g4UHo2SFQX+BgyENtYOIKBnQ/abSYRgtzF0jJ1C4S10ZFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyS0cSTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDE4606A336;
	Fri, 25 Dec 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyS0cSTA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220106;
	b=Z9BPzJdxCrtI1od1jR8CquuTHN2HqhwP4uS8BxVs163vHsYehczd0sGFHNs+OybPlq6K
	 6LB7VTXf52GEM5rDOFaJWgh5dAUI2fo9lUAPtwZx7zZ9KERULqovar+Qm5YHvhSi3NZZ9
	 96Xnur3iiYG/RuRVZUCy7BnQzEQO3VQQ3hE5jucaD7Fv7JslhSKdH/bdUxKcD/xN4r+hE
	 z/qxcMCke8ltdqjtkMwk3846Neep9KyNGE1ojgSgqXKGWo2LCxGebljwybU9P5ZWI0ZZj
	 J6BXMYnVB7i+j+yNB6v48Idz4sQOkMhyNC/L4+4/AV3Xp+cLn5ADQFrOH54eNFQet2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220106;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gvat8+5k0RnjYrKAJcRyBzoOS/sXGr10h3+46Bt4w2A=;
	b=fzJyL7MeNzqw/MGl2MUnI4et5w8ufxGhawo7LQGCLGR3fZx0EIBS/NdrcDsjEZ4i27kP
	 dnwPpjo0e2/q7BNSO5fB3Zwd8aIx0RIaaycJnO/0hO7dyxtV+TBYwfV+75IXC79UVqeUH
	 9zcAcRC6zXTzdJkbY0nWK6fC+MbyPt95/Yt6HPveHtMX9FuuyJVxdOUiH6UqJ19C3w6Vx
	 H64koGXQINX1lxlpeNQ/fyIsqo2Zb4I3vIJMe6yCHAjqRT0VTOZAjLZ8WuDhADdKEMtYL
	 hDsepuxgYMZ0Mqh9uBY+UEAfcgdSNYAh+EZ0pnN+1z9bS9jHRtAbPzOSxrm41LBLrwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AB671F000DD;
	Fri, 25 Dec 2026 17:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220106;
	bh=Gvat8+5k0RnjYrKAJcRyBzoOS/sXGr10h3+46Bt4w2A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MyS0cSTAu5GTecwI4wZNDW5D69I2UWDWSQwdTYC0LmG93TUd5+++pomBGYd/f5Y9G
	 pURL6UDcXEoBWqMY5xosqMOvYWPYeD+UpVVuCKLT3ibScHMOuJsvPw91jiM7hOxJmb
	 IeUTTMRiYRwqz5TnoctTUcl1iU0AF9GUuCfZrIvmRnpHsBwfMYWlQEDrKBP7rg8JB1
	 l9ejb6wEG4DXgXYVGDcgqewdQlt6vChbgKnqxcUvXcvPFnKt2vhqZ1b+wphuO3Qk3/
	 abzNZzsf+Jo4iH36x5mne7rhoeIfG1xlUKhnFChTUAl9OwpOOpl9wiZg0uFzV/cTcP
	 sI6iqb0ZMS0sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E1D579D8;
	Fri, 25 Dec 2026 17:35:05 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 25 Dec 2026 17:35:03 +0000
Subject: [PATCH v3] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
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
Message-Id: <20261225-sunrpc-ipmap-siphash-v3-1-f3fc9794ef16@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBQFr0K6tqQtUKIr72FclPJriwGafkAJ4
 e4W3LjQuJzkvZmFIAQHSE7JQgJMDl3fRcgOCdFWdTegro5MBBOSC5FRHLvgNXW+VZ6i81ahpYo
 XGTBZM8kViVcfwLjnrr1c34xj1YAeNte2sA6HPsx7d+Lb7k9i4pRTA7ISusxqZcy5US0gqscMI
 dV9Ot7JlprEpyz/IRNRdmTGlHlVAC/yb7J1XV/MrNctHwEAAA==
X-Change-ID: 20261223-sunrpc-ipmap-siphash-a153e06d061a
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220104; l=6290;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=LdrrcLcoYV4Wh44DdSUZGGlHqsaq9xt5q4wK2sYAqqg=;
 b=y/DUQKuw0lxuE6OYHyYBjcordQmnpeZw+1RwrXn09uggx0TxcSh2ZwRH1xXQmhKLOZVxnmC6a
 z0ofq0L/V6QC0dOzTgqYV+uVJTHNfcuasm7QT66oZR0R41C/T4W7eH3
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

hash_ip6() is hash_32(ipv6_addr_hash(ip), IP_HASHBITS). ipv6_addr_hash()
XOR-folds the four words of the address and hash_32() has no key, so a
client that owns a /64 can pick source addresses with the same fold and
put every one of them in the same one of the 256 buckets.

Entries are created for any client address that sends an RPC with a
non-zero procedure, before export permission is known: rpc.mountd
answers "no domain" and the negative entry stays for its ttl, 30
minutes by default. Every lookup of a new address walks the bucket,
and insertion walks it again under the cache-wide hash_lock.

On a 2 vCPU VM running Ubuntu's 7.0 kernel with nfs-kernel-server, after
20,000 NFSv3 GETATTR calls from different addresses of one /64, a lookup
for a new address took on average 14 us when the addresses were random
and 689 us when they shared a fold.

Hash the whole address with siphash and a random key, one key per net
namespace. Each namespace has its own auth.unix.ip cache, and its
channel and content files belong to the namespace owner. With one
global key, an unprivileged user could fill the cache in their own user
and net namespace, read content bucket by bucket to learn which
addresses collide, and use the same addresses against the host's table.

The problem was found with an AI coding assistant (Claude, Anthropic)
while auditing unkeyed hash tables in the kernel. The assistant also
wrote the patch and this changelog and ran the measurements above. I
have reviewed all of it.

Fixes: f15364bd4cf8 ("IPv6 support for NFS server export caches")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found by reading the source with LLM assistance. The timings above are
from a stock Ubuntu 7.0 kernel.

v3 was tested on a 7.4 kernel with KASAN and lockdep. NFSv3 over IPv4
and IPv6 worked from exported clients and was refused for others, with
one server in the initial net namespace and one in another. Results
matched the unpatched kernel, with no splats.
NFSv4 mounts over 127.0.0.1 and ::1 also worked on a non-KASAN v3
build, leaving one auth.unix.ip entry per address.

An unprivileged user in their own user and net namespace wrote 1000
addresses to channel and compared the order in content with the host's:
identical with v2, unrelated with v3. Writing 3000 same-fold addresses
took 916 ms unpatched and 120 ms with v3 (one run).
---
Changes in v3:
- Use a per-net-namespace key in struct sunrpc_net, set in
  ip_map_cache_create(), so one namespace's content file reveals nothing
  about another's buckets (Chuck Lever).
- Fixes: f15364bd4cf8, the commit that added hash_ip6() (Chuck Lever).
- Link to v2: https://patch.msgid.link/20261224-sunrpc-ipmap-siphash-v2-1-90ff74b5e154@jamessawyer.co.uk

Changes in v2:
- Disclose AI assistance in the changelog.
- Reword the comment to describe the current behaviour (Eric Biggers).
- Hash with siphash_4u32() over the four address words (Eric Biggers).
- Link to v1: https://patch.msgid.link/20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk
---
 net/sunrpc/netns.h        |  2 ++
 net/sunrpc/svcauth_unix.c | 24 ++++++++++++++++++++----
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/netns.h b/net/sunrpc/netns.h
index 4efb5f28d881..d9f9fc15a8cf 100644
--- a/net/sunrpc/netns.h
+++ b/net/sunrpc/netns.h
@@ -4,12 +4,14 @@
 
 #include <net/net_namespace.h>
 #include <net/netns/generic.h>
+#include <linux/siphash.h>
 
 struct cache_detail;
 
 struct sunrpc_net {
 	struct proc_dir_entry *proc_net_rpc;
 	struct cache_detail *ip_map_cache;
+	siphash_key_t ip_map_hash_key;
 	struct cache_detail *unix_gid_cache;
 	struct cache_detail *rsc_cache;
 	struct cache_detail *rsi_cache;
diff --git a/net/sunrpc/svcauth_unix.c b/net/sunrpc/svcauth_unix.c
index a68fe44d1f62..1a017d052204 100644
--- a/net/sunrpc/svcauth_unix.c
+++ b/net/sunrpc/svcauth_unix.c
@@ -11,6 +11,8 @@
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/hash.h>
+#include <linux/random.h>
+#include <linux/siphash.h>
 #include <linux/string.h>
 #include <linux/slab.h>
 #include <net/sock.h>
@@ -117,9 +119,22 @@ static void ip_map_put(struct kref *kref)
 	kfree_rcu(im, m_rcu);
 }
 
-static inline int hash_ip6(const struct in6_addr *ip)
+/*
+ * Hash the full address with a per-net secret key so that a client
+ * controlling a /64 cannot choose addresses that all land in the same
+ * bucket, and so that the bucket order visible in one net namespace's
+ * content file says nothing about another namespace's table.
+ */
+static inline int hash_ip6(const struct cache_detail *cd,
+			   const struct in6_addr *ip)
 {
-	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
+	struct sunrpc_net *sn = net_generic(cd->net, sunrpc_net_id);
+
+	return siphash_4u32((__force u32)ip->s6_addr32[0],
+			    (__force u32)ip->s6_addr32[1],
+			    (__force u32)ip->s6_addr32[2],
+			    (__force u32)ip->s6_addr32[3],
+			    &sn->ip_map_hash_key) & (IP_HASHMAX - 1);
 }
 static int ip_map_match(struct cache_head *corig, struct cache_head *cnew)
 {
@@ -300,7 +315,7 @@ static struct ip_map *__ip_map_lookup(struct cache_detail *cd, char *class,
 	ip.m_addr = *addr;
 	ch = sunrpc_cache_lookup_rcu(cd, &ip.h,
 				     hash_str(class, IP_HASHBITS) ^
-				     hash_ip6(addr));
+				     hash_ip6(cd, addr));
 
 	if (ch)
 		return container_of(ch, struct ip_map, h);
@@ -321,7 +336,7 @@ static int __ip_map_update(struct cache_detail *cd, struct ip_map *ipm,
 	ip.h.expiry_time = expiry;
 	ch = sunrpc_cache_update(cd, &ip.h, &ipm->h,
 				 hash_str(ipm->m_class, IP_HASHBITS) ^
-				 hash_ip6(&ipm->m_addr));
+				 hash_ip6(cd, &ipm->m_addr));
 	if (!ch)
 		return -ENOMEM;
 	cache_put(ch, cd);
@@ -1559,6 +1574,7 @@ int ip_map_cache_create(struct net *net)
 	struct cache_detail *cd;
 	int err;
 
+	get_random_bytes(&sn->ip_map_hash_key, sizeof(sn->ip_map_hash_key));
 	cd = cache_create_net(&ip_map_cache_template, net);
 	if (IS_ERR(cd))
 		return PTR_ERR(cd);

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-sunrpc-ipmap-siphash-a153e06d061a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


