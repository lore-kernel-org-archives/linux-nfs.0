Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000512;
	b=W4DAaRZ0bwpQVlI2LtbrpNfcdHMYLTUR69dyfTEPLFwQQaCyeO1JgHXS8yhZyaMgMNI7
	 XIRjqAc1k6RY8UZ25vj6CGPIODz2PPnCUQHc3esWXjUuwzwjEBtqiPJLqoXI2izdbd5Ji
	 fxuPS9fum89lglTOuXYVhfsu4egTID9LjOO3xJsgRnexMTMRIL9S6lv+gtE8x7xixCuUl
	 FqBQicoqAgQsN0Kn9xnYbU1jGvhtYSPDOTjIpYiQnLofEkVMz+L9jRPFFmmOcpt2DKJ04
	 7vnhUNG/OEkTTZW5BvtMcWhszA4hSZqRRLgpGtNE9hZk9iW8x5Ct53m8mBm67L9CX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000512;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZdXQli/1ZGGo65s3cBOr6ebhNZgUGeT/qi1nHaUwx20=;
	b=zWfeaKfrxho8JI8FR5OZuNPwlb0ETU5e7Sq4v0JeLdLZi2z16EeV6kyLbn1myJQLMgil
	 AiYLPV64OCQwpGh/GEwcMntYu1DyZ5E6ILLMoKbVJDjv8PAmCoBkkWXmbMEkJp9CIOevJ
	 MI5I3lcGgkkpkFGiVmMONqHdUjNjuup0RRaPWChD/l4rujvtG4XMz7lDSypBKsy7hMKe+
	 Wmj+JSUijbyB5MetZ55je/KMip1wJczcHulSrYzmnMshTt5ZaeLttZcTSInsyiJyTaZ4W
	 tyPJ3oI7QCWTjz7k/JlXMKTFKbHhP4tNyF+n05lkdv7WgHEiOWzf7j4XfGzB+Ps8r9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHHMsB+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E509606A325;
	Fri, 11 Dec 2026 14:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHHMsB+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1801F01570;
	Fri, 11 Dec 2026 14:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000512;
	bh=ZdXQli/1ZGGo65s3cBOr6ebhNZgUGeT/qi1nHaUwx20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PHHMsB+vwE5UTih06PYVtDemxVLLS3mLXPZsrVUkY79OV2iUX15vluccTVs1PFyp0
	 D7G75wIlIiV+Ci9dg42ngWJjsWi2hqOUP6Ii2JT9ZQ5LqBvKg75haw4oIUYHvHDpfR
	 y2wn2a7T01FpVkjZolHGzQ7Y3ID2IBIfsPQ3ZhmUG1jpuoDOicUuDvpSaNRl30C5iR
	 vXJ5UMs8ehU+QQrIg/xQ8kWt6q9SQmSshOXOzXb6nIYnOzkBULsr6zufFatrT76luB
	 b5FH92LvHhFVXZqS5IzFMBRm09g8zxApstpSRg6ctirpfNVWqFpCU9AO4VYvOKQP7U
	 DruuyMtsluq/g==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 09:48:07 -0500
Subject: [PATCH net-next v4 06/10] handshake: Add a kunit test for the
 completion gate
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
Message-Id: <20261211-tls-session-tags-v4-6-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
To: Donald Hunter <donald.hunter@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Sabrina Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org, 
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=5251; i=cel@kernel.org;
 h=from:subject:message-id; bh=3stAy0Dpg293WsiCKaA7k2zE3z91ksbEczikHQoEOmo=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHA0r8T2GGCGkpgGmYFNf5fHfkt4U4gZUCULqA
 7dVLQOHmMKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxwNKwAKCRAzarMzb2Z/
 l4ITEAC/ZSVc097V1jPvD5BMBoTJoCFwFIAXqEoWJkAUDV/pkoQ/evJbtqP4GOwnFvY0BiVl1EW
 lEN0q0/aWsw7Ft3bEZqUcA0j751o0gXIwxtdTXxO00Qtkt1wrDW8BMLFVxY8nl/NY60xyEZhwqI
 4Vd+kA5F32uLXLHKsHw2me/fvYWIt35nO+Q1won8hWTHLIXNRTvCubgaeiT8YFrzVgxshPwJAyK
 FH1d2ZFQ8FghHcZ933I57P8pwKFfWnH+2294Z5I5rWmGbT5KG655TwBxoIVGTyVzUHO4p2j1xkT
 S3lyz3JktQC4XylpVWYKKskiiTEHoKf2GJEBWqAG9qKKiy13bKh+5mtDGS2okeetClW3hRit/D7
 NIGFofEZ26ekmIZsLCjgwEGuVOA8EqFeZ/nrjBlg6F13DKKsXO3cOpXA50Rl3D7tpmZ8j5fG988
 yEaJMCVqKrHLPNHw+s5D0yS0kxXTYVMafssnYzMLdndUJGr/yzAwzmp0nLzZPgOlaSDFUHFQgqP
 52s/ThO9338vAM6alfC4vcH/yyVH+ZlB2JBrkrCSM8iVS5UUf5H0QQ0qdEiMCKYsiPX9ToR0cvP
 9jSaggaWSiscb37DWbUN2u2DP+26EwnuyC2VpAh+BZI3+0AWflXrP4TbE+LYPfFM0Z+8AWTdavV
 jI/Lijdp6rWiEBg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The genl family runs DONE with parallel_ops, so duplicate or
concurrent DONE downcalls for the same socket can both reach the
same handshake_req. The split try/finish pair guarantees that
exactly one caller drives completion to the consumer's hp_done
callback. Ownership of the collected session tags can then pass to
the request.

Exercise the gate's exclusivity with a kunit case: only the first
handshake_try_complete() wins, and a later handshake_complete() on
the same request leaves hp_done fired exactly once. The winner
passes a populated tag set to handshake_finish_complete(), and the
case checks that hp_done finds those tags on the request.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/handshake/handshake-test.c | 91 ++++++++++++++++++++++++++++++++++++++++++
 net/handshake/request.c        |  2 +
 2 files changed, 93 insertions(+)

diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-test.c
index b4a56c4350bd..d0d42caa6f3d 100644
--- a/net/handshake/handshake-test.c
+++ b/net/handshake/handshake-test.c
@@ -465,6 +465,93 @@ static void handshake_req_cancel_test3(struct kunit *test)
 	fput(filp);
 }
 
+static int handshake_try_complete_done_count;
+static bool handshake_try_complete_saw_tag;
+
+static void test_done_count_func(struct handshake_req *req, int status,
+				 struct genl_info *info)
+{
+	handshake_try_complete_done_count++;
+	if (stringset_is_member(&req->hr_tags, "alpha"))
+		handshake_try_complete_saw_tag = true;
+}
+
+static struct handshake_proto handshake_req_alloc_proto_count = {
+	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
+	.hp_accept		= test_accept_func,
+	.hp_done		= test_done_count_func,
+};
+
+static void handshake_try_complete_test1(struct kunit *test)
+{
+	unsigned long fcount_before;
+	struct handshake_req *req, *next;
+	struct handshake_net *hn;
+	struct socket *sock;
+	struct file *filp;
+	struct net *net;
+	DEFINE_STRINGSET(tags);
+	bool first, second;
+	int err;
+
+	/* Arrange */
+	handshake_try_complete_done_count = 0;
+	handshake_try_complete_saw_tag = false;
+
+	KUNIT_ASSERT_TRUE(test, stringset_alloc(&tags, 1, GFP_KERNEL));
+	KUNIT_ASSERT_TRUE(test, stringset_add_dup(&tags, "alpha", GFP_KERNEL));
+
+	req = handshake_req_alloc(&handshake_req_alloc_proto_count, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, req);
+
+	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
+			    &sock, 1);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	filp = sock_alloc_file(sock, O_NONBLOCK, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, filp);
+	KUNIT_ASSERT_NOT_NULL(test, sock->sk);
+	sock->file = filp;
+
+	fcount_before = file_count(filp);
+	err = handshake_req_submit(sock, req, GFP_KERNEL);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before + 1);
+
+	net = sock_net(sock->sk);
+	hn = handshake_pernet(net);
+	KUNIT_ASSERT_NOT_NULL(test, hn);
+
+	/* Pretend to accept this request */
+	next = handshake_req_next(hn, HANDSHAKE_HANDLER_CLASS_TLSHD);
+	KUNIT_ASSERT_PTR_EQ(test, req, next);
+	/* Simulate FD_PREPARE() consuming the file reference handed
+	 * off by handshake_req_next(); see handshake_nl_accept_doit().
+	 */
+	fput(filp);
+
+	/* Act */
+	first = handshake_try_complete(req);
+	second = handshake_try_complete(req);
+	handshake_finish_complete(req, 0, NULL, &tags);
+	/* handshake_finish_complete() drops the request's pin on the file. */
+	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
+	/* handshake_complete() re-enters the gate via
+	 * handshake_try_complete(). With the gate already taken,
+	 * hp_done must not fire a second time.
+	 */
+	handshake_complete(req, 0, NULL);
+
+	/* Assert */
+	KUNIT_EXPECT_TRUE(test, first);
+	KUNIT_EXPECT_FALSE(test, second);
+	KUNIT_EXPECT_EQ(test, handshake_try_complete_done_count, 1);
+	KUNIT_EXPECT_TRUE(test, handshake_try_complete_saw_tag);
+	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
+
+	fput(filp);
+}
+
 static struct handshake_req *handshake_req_destroy_test;
 
 static void test_destroy_func(struct handshake_req *req)
@@ -751,6 +838,10 @@ static struct kunit_case handshake_api_test_cases[] = {
 		.name			= "req_cancel after done",
 		.run_case		= handshake_req_cancel_test3,
 	},
+	{
+		.name			= "try_complete gate is exclusive",
+		.run_case		= handshake_try_complete_test1,
+	},
 	{
 		.name			= "req_destroy works",
 		.run_case		= handshake_req_destroy_test1,
diff --git a/net/handshake/request.c b/net/handshake/request.c
index 72515e5e8cc2..31a81b7cb7e9 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -340,6 +340,7 @@ bool handshake_try_complete(struct handshake_req *req)
 {
 	return !test_and_set_bit(HANDSHAKE_F_REQ_COMPLETED, &req->hr_flags);
 }
+EXPORT_SYMBOL_IF_KUNIT(handshake_try_complete);
 
 /**
  * handshake_finish_complete - Deliver completion to the consumer
@@ -372,6 +373,7 @@ void handshake_finish_complete(struct handshake_req *req, int status,
 
 	fput(file);
 }
+EXPORT_SYMBOL_IF_KUNIT(handshake_finish_complete);
 
 void handshake_complete(struct handshake_req *req, int status,
 			struct genl_info *info)

-- 
2.56.0

