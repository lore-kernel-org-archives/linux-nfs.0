Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121466;
	b=3fDTXyLP0fBmAcTPL7jnMW9oUNF0wiEKYxCdOyNvh9lhlkGUhOAnsorXKIJT7x7Vr96M
	 ltZAudDywVr6o4XnIKKLyY/FJHUIlkHRtxqyfNuVhEsvupTDZVmGX51BF/V6u8Tli9vuT
	 kANwdO9dBDvUiyZezL4WGQQx3jUr5U0E5qtQSZnhkw8bo2j17gb/+Qae8vlG+sknHseRp
	 Py83d2XEGnMf8K+vWQIlBQa7rmBFEv4HXiVH0WpR2tjGRHefoU/WtIIhhDYyPZPl4tLYM
	 MEoq63soQWEyKdYjtuvqJlQGYRoC41s8ZSxOaaIHTjs+XEwXPqC33WI1qIYYP+SaY+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mITTHq4WIM+Lx7Dlnt5O06THR8k84E7qXypxArXxgi0=;
	b=vVnE4sj6RgIrR6H9ldZynb1d878Lk1N5sJwhZLfM/jLCUgqNeH7mR/cQNP9Rl1MGnrJ3
	 VsPj3rVSNnWMpQtYlD63vXIGjnMbFNonWy6F1184lns9TtAPqALH4gAHMGHWtQsKAH+Vx
	 EwjNOGFlbLsIZWZjvmMN3E91ZbqXN7exmUQN7ULLuXnbyWLukNyB2U8gUxoeHXskvAJqN
	 eVssheQ+9DtkPJj6qMh7yYCUbx+s9sGAePYtSGPGJ7gh1n7y7YsCrAet/OrO+mJRmKHJP
	 yAl3Mxw44mou+eGDybRmTcdNC8cx26wXz+98RXHWNEobYxUOpwRm4uo2I5+5kQ7TgbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUqRafTf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCE606A31A;
	Thu, 24 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUqRafTf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798121465;
	b=zG46UC2jYRcjAPY4qhSnYDKR+ZQy9aCX3DWW4RunKRjNQ3zpPCtAeXjErvsFWTo97cRz
	 CK1HW7LvL5EI+KEgHxVkYyokyvKT2slpTYNPQNcyhYjUIbfBg16WhVAB4dM8zLkodGlhl
	 aZG2NE8Rx/Huphba5SXJ1/t5Iy7D6Trq6Y+2WWc4agDCAoy1qTwOgvfCRNMHqmRMmmcAk
	 LBOMDhkvBbCZMspbbU2Pyc+kXCuaX1ip7/34GAq1yh9R8/1Iq+rtDNWE9fGJ7JYDfXWBG
	 6qAwwEfZHSTClzPdCseUxEHn5R18Tc4VBsCs3KWBZaiGRi//dDDN3jOiKlnKMbKAbWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121465;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mITTHq4WIM+Lx7Dlnt5O06THR8k84E7qXypxArXxgi0=;
	b=ayfiiJN8AXylCyEXfZuE9MYxo7zGlKxpbc16pMAfeXb+/J5B4Zv7q2XsDfO2PEGGsV8X
	 XhffzKpBp/hU/R0Pvits3muPoGdcygTJ4IDSey06Y2mP8TJIz7QhE1yp06s7BectPRzcv
	 dpxsg9QQWY2gUuKNxzz93J3DRjwMtI1SR7WLxccqjWcE5WTF89dKQuqY6MEYBArOH3cr3
	 mH43jEkxOUGF6syzGdGfuWbyGqlTLMgzJ2py4jCMVm2zpWLUTo4SQf+WFYZ6JmYT5BxQt
	 iP8ofz0B/+uLYaTnNj65c3labsLgiEzTkxY9hww1l0YqXHTkcYwG5xA5LyIC8ak0hUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 567651F000D9;
	Thu, 24 Dec 2026 14:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121465;
	bh=mITTHq4WIM+Lx7Dlnt5O06THR8k84E7qXypxArXxgi0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gUqRafTfbgSJzAghlsVM6W35ohAxysV7BcA0NhYgOPYApzDtC0DstT0KNJDhxbS/9
	 bIJSmUSrVa+kTdhJXSK8/ZpIAF7WXWor0MuYKrfQRAkbNaQaaO7bR5AEaOw52JRRA0
	 RZUywzdbkXx4xge00mtoGUs9nBQ0kYgmu5k7OGHL8I+yv8c/+4sryS7QVDc/vU3Ool
	 BsR54b6sndzSSperWvkkDo1sm8dlrXGWhqXNxLECuEn2/9cPZ8wcVwce7vIbl3Ze0u
	 MVKnYHLTwZ4EaqP9Ry2zhA0A7FRW8P2pFO9IwzJmllFObAXft2ZFmENIJ/Q5Hlj3VV
	 syMRAga4zPIyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D818B5758A;
	Thu, 24 Dec 2026 14:11:04 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 14:11:03 +0000
Subject: [PATCH v2] SUNRPC: hash auth.unix.ip entries with a keyed hash of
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
Message-Id: <20261224-sunrpc-ipmap-siphash-v2-1-90ff74b5e154@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr2K6dggtsSauvIdhMZSpHQzQdAAlh
 LsLeACXL3n//UUJJSZRt9OiEk0s3HcbmPNJuYDdk4DrjZXJjdXGFCBjl6IDji1GEI4BJQDqS0G
 5rXOrUW3TmMjz58g+yh/LWDXkhr21G4Fl6NN8/E569/5cTBo0eLKVcdeiRu/vDbYkgu+ZUub6b
 Hypcl3XL6EhC/nSAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798121464; l=3337;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=p4SeQG9bmowxMvB8OKOagJnV4t6u898Nw1i+qfzzqM8=;
 b=aKBnXbs1g1mHZrSJoncyUE8f+QIPjRAr5XnLL+wFv1QEEzkpTYj9qZUnvmRLAUlgdpm27fQD0
 Wnp0CY2/pHIAyzXZpAqX0OpL8PFMoxneAI/sFja3yxs8mcgUoYUPaf0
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

The problem was found with an AI coding assistant (Claude, Anthropic)
while auditing unkeyed hash tables in the kernel. The assistant also
wrote the patch and this changelog and ran the measurements above. I
have reviewed all of it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found by reading the source with LLM assistance. The timings above are
from a stock Ubuntu 7.0 kernel; the patched kernel was built from
v7.4-rc1 and booted in a VM serving NFSv3, but I have no in-kernel
timing comparison between patched and unpatched kernels.
---
Changes in v2:
- Disclose AI assistance in the changelog.
- Reword the comment to describe the current behaviour (Eric Biggers).
- Hash with siphash_4u32() over the four address words (Eric Biggers).
- Link to v1: https://patch.msgid.link/20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk
---
 net/sunrpc/svcauth_unix.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svcauth_unix.c b/net/sunrpc/svcauth_unix.c
index a68fe44d1f62..dd259da7dcdf 100644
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
@@ -117,9 +119,20 @@ static void ip_map_put(struct kref *kref)
 	kfree_rcu(im, m_rcu);
 }
 
+static siphash_key_t ip_map_hash_key __read_mostly;
+
+/*
+ * Hash the full address with a secret key so that a client controlling
+ * a /64 cannot choose addresses that all land in the same bucket.
+ */
 static inline int hash_ip6(const struct in6_addr *ip)
 {
-	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
+	net_get_random_once(&ip_map_hash_key, sizeof(ip_map_hash_key));
+	return siphash_4u32((__force u32)ip->s6_addr32[0],
+			    (__force u32)ip->s6_addr32[1],
+			    (__force u32)ip->s6_addr32[2],
+			    (__force u32)ip->s6_addr32[3],
+			    &ip_map_hash_key) & (IP_HASHMAX - 1);
 }
 static int ip_map_match(struct cache_head *corig, struct cache_head *cnew)
 {

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-sunrpc-ipmap-siphash-a153e06d061a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


