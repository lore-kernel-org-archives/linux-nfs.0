Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035055;
	b=naNAT33e9HEg1HCEmENhbxJMJ8BHPCDExi0PzvqFOfKbp+MDb3j5eZPQSwvQpaNRYGG1
	 UyO8xrAbEbISHoxZi6B7wQA7XbS+mZ7kDvxXg1gMdxF3PNvzY83Zym53OfCdaLDUXAlM0
	 +Ph8XGzAPXJECT9M1sgFcg6lTAzSP8EIbWo/CLcMBvfLWwKvGFS3aW+eJrAkodvjjPN3h
	 NEJ3LR+Eo490I+sulyqQL6jjjPMJLA6vt+P3VKtL/nlGBUom8vwm92ti7pjrXF4rYdC7K
	 fNzJPC743IfniTxBVwn5vEM+6BvLg+mqvn5YW+ehhOBJU7uEXB10tjbygi0lQQoK00A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=edE4wdx9/QL1Udb3zUbixZFhONIaLc/rQVlpE4qHEVY=;
	b=mMWY5z/MsYDRKDbfJY1NmclWO55jDO9vc592pcOQti3h5HBiLhznwEd7KZApMxqfYEZI
	 qoFnpYMyIG7nmMfpoq5xerltYCDf15Yx9WgqLYFcz75yYz9bUhHW9SUS5uqrcgL5cvvJD
	 vDbZjUKs8dEW1I5K/9wxsbSUjbkPu8/1xWRrkSCvNo9trabTiscgYR2+lZLgIOrD1hJGy
	 sNH3c8Nm/wyTPl0XhOcnOLIUt80yu54lvchCCLWthSWtvnP9V/4u7JxbOvhdR+elDpUWd
	 7mj/adkFGBmj4ZdqPHwVPF7VyuGy9ISjCQPYO7NGyCjLeJkHo5rjEU7UTpdQ2XvnQ4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDejJLJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E482606A31F;
	Wed, 23 Dec 2026 14:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDejJLJK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798035055;
	b=RX2NnbDUUVUASvVQ9zvZT0REIiUqOwsNinG9FDmdSExyTZ1LMuN0lrEK5yIia365/XPP
	 fClTWd79hD8zNWaHKtwfFxgEAn4EdCveudii7BI007FqyljI4afftoP+bCMVdqQhFwNbZ
	 k2jkIOoN/v8v+SmJAHZ1h3PJXQo2+s4SvPqHFdc+tsHTPGFKMrJ1RiPjH8l5fj6Hk8C8T
	 f56vqX6VWPjZjf1mpBgKodJ5pff/jDbQDf0Sb4lb5iJlGfiYY5/AZvrw0VmXRqZPSh3b/
	 OfwteqjoGcqF+4wywbIZ0/El66f3dpeakfYuQZTbr2xh68QU+X/ANuvCVOXFGCojmSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=edE4wdx9/QL1Udb3zUbixZFhONIaLc/rQVlpE4qHEVY=;
	b=Y8LK30bkKedA9gsVfBlv9tLeFJoYwGfXj/RRMt9N/195cxO/YgaLsDkuYCYMmo/SAqnT
	 tz7eZNb6002+68EuB+4WxK7rSygyj6mS1kFpL3keAj3f/ZQehD59eM+sYqGBNVft96E16
	 Kd1Bz7DK778LENZJ6D4KFG1r7/Gs9V6yAKCqDystx8dD+BHFNH8JA7peRKdJdxYBRs2aL
	 qsX7Q/XAWMVJI4Hi/i6CsH+KihRJWipqCd1lGuKq53W6kkyXMfpRSIYzuQnFJ3MLCKY+U
	 tKfHN/ZHUB07RUwkihg7yVdspVZigACPsqjvkbGGgrSxXt3AKipTxBNj2l4SGjyu7cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656711F000DA;
	Wed, 23 Dec 2026 14:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035055;
	bh=edE4wdx9/QL1Udb3zUbixZFhONIaLc/rQVlpE4qHEVY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mDejJLJKYiom9MSlktc+zawMWpUGt3uTWklLRQtTgx1flXJY/Qy+RSKdxZcC8mDOd
	 RRxkoBmJFGUwCJ7ioGRZWFTxvM+e2e1Ea5dNj7GZfxkDuK7+oLKxjbl2FedqhCX/Ts
	 UHAL1AzqQOwLYYKlisc1LGbhhMrBkE0BexkApPhpl8qmcpXfb5ubLZC9gCfZ8Z0nuT
	 hEm9+pJf7k8HLdOmLoteD/4TU2PCVUDGqmg6/PwQy8bh1WJ/pahV+IUjZKWs+3CyIK
	 ppfTyAXZMa03JF/7ODjFHB6k6QGFjcJydI+32wyPhz5VRa7yIgb8TN4Vq9x8q5XzOb
	 P7Nqytjjh+YNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B54CC56FEE;
	Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 14:10:53 +0000
Subject: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of the
 whole address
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
Message-Id: <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBdoK+vBV5EdsprZCHahmWMgv
 vu6efwO/7+DcRU2GLodKr/F5Fka/KWDlKnMjDI1Q3Ah+hB6tK1UTSi6kqKJZrKM5K89uzi56Al
 aqpUf8vlvx9tp2+4Lp9fvBcfxBVNVZRR4AAAA
X-Change-ID: 20261223-sunrpc-ipmap-siphash-a153e06d061a
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798035053; l=2722;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=ri/sohsY2Qszsvnpq7F8FCizvoR6A8YV0a7cZXPG8wA=;
 b=vTQhLLCGzji+C0xx3wOoAUiy3jIHUCqWzk3NrGfL4w0f40nxjk886dFVUWCGspufp4zsmDahz
 qnN3AV65S9DDgS1KokAAxh9AdC2to8QNy7pzvjnb8VcAhVZhYagYYpk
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

Hash the whole address with siphash and a random key.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found by reading the source with LLM assistance. The timings above are
from a stock Ubuntu 7.0 kernel; the patched kernel was built from
v7.4-rc1 and booted in a VM serving NFSv3, but I have no in-kernel
timing comparison between patched and unpatched kernels.
---
 net/sunrpc/svcauth_unix.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svcauth_unix.c b/net/sunrpc/svcauth_unix.c
index a68fe44d1f62..2bd206c3165b 100644
--- a/net/sunrpc/svcauth_unix.c
+++ b/net/sunrpc/svcauth_unix.c
@@ -11,6 +11,8 @@
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/hash.h>
+#include <linux/net.h>
+#include <linux/siphash.h>
 #include <linux/string.h>
 #include <linux/slab.h>
 #include <net/sock.h>
@@ -117,9 +119,17 @@ static void ip_map_put(struct kref *kref)
 	kfree_rcu(im, m_rcu);
 }
 
+static siphash_key_t ip_map_hash_key __read_mostly;
+
+/*
+ * The address comes from whoever connects, so hash all of it with a secret
+ * key: ipv6_addr_hash() XOR-folds the address and hash_32() has no key, which
+ * let a client that owns a /64 put all of its addresses in one bucket.
+ */
 static inline int hash_ip6(const struct in6_addr *ip)
 {
-	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
+	net_get_random_once(&ip_map_hash_key, sizeof(ip_map_hash_key));
+	return siphash(ip, sizeof(*ip), &ip_map_hash_key) & (IP_HASHMAX - 1);
 }
 static int ip_map_match(struct cache_head *corig, struct cache_head *cnew)
 {

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-sunrpc-ipmap-siphash-a153e06d061a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


