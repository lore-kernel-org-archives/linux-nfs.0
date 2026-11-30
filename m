Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051334;
	b=pPFPxSCiXPqGlcrfGCAxOoZx0wtnivuHqTDcUDWL8VxefXc/0BmzbjqhLCmL0avciXmw
	 W667D36fTiLtrtXkIK7JeUgdajG7E9JJrOxxFuqHLS++BpZQacAz122tGTfgF5qTM4O9x
	 10vmJh55F3DjMfyeJR2dm18eKGk1xW3ODQc1+Cwm7O5oE9y0+9NlQxAJIQf3RJyPwRPco
	 HzWZ8ojf/KArb5oNxHZsBQ75A/DvKbgS8EqOZh85GMg3KeD3BxmscI1X5Jw9zsjHBnNu3
	 oqiCPUYTNUgu4gmNnLKrQbbEDdnMzhhkjSZIAO6vBzM6HUmtXa8QUuFCAKoR/7Fuo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051334;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2F6uucrWP1NsoYMyadZi0ctFwFGLpCOaO8D1OubPp5o=;
	b=AbBZMDp9zFef9wGRAyLHCRMWhL3YUbWoSKknWHAhdSxpoWkjaMFTq74STbYc5scgbJFW
	 NuowIn6lc6Ru58Y8OCMzee26gL7Gx3CWyaT01wjbMKQ4rFUEJQJuBHnn7nwGhKoQ5PLHx
	 Mals2RM+6Ed9xlIzBInbSVgLl7zai12peYiVn4e3cRCGeJ+TmQLUKtBSZ4xh8Bnc7kmoj
	 3HKZIHAxDtsDNljXL5KBsj0YyNLP7aOCdLtOJ0MCjljSJsWbhc8/lC2f0voXLfQseEtGL
	 8BQprXOlLlPU4g3CCiw3ZlG2OuMmiPuVM4ORSlUpCnR/H6Q9xkArSeiq17MERSNbqIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFdYWHNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16561606A32C
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFdYWHNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56361F00923;
	Mon, 30 Nov 2026 15:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051333;
	bh=2F6uucrWP1NsoYMyadZi0ctFwFGLpCOaO8D1OubPp5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gFdYWHNbR6SCfQzSKI49nQ8XowKj6HGoX7EPEg3KfRzOHSSGuiccQHNW2OTeowuBX
	 LO4shv5Si54lVwVyYbPxdkeZ2sFHTDzUmTI5OHF+fEnglfU4ha6I4+s/9dECdCerTG
	 Qz6OScckNtUdLLkWtp/68znQ7pq9X3ZOfwv/K8sg/kdssvDLi/y8gdX+BE+T26JU8l
	 fBhvJOexbW8dQb/77/FMPOHlacJPgIEt5CXTsp2O1KZLGuylAXaELXOLOaaHWc5N6j
	 B4uDnIhwXN0vQ43kZSo+xxddJ2Ngec9ZMedQYL4NESB8NB82XFi3g+IOMM74iaWAMt
	 VponGpV0elC+A==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 10:08:41 -0500
Subject: [PATCH 3/3] SUNRPC: Add KUnit tests for
 svcauth_gss_decode_credbody()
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
Message-Id: <20261130-gss-rpcstart-oob-v1-3-8ce0f5b82c5a@kernel.org>
References: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
In-Reply-To: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=12553; i=cel@kernel.org;
 h=from:subject:message-id; bh=FdgweQLrMJCLtFiQHBv6KDuHJulhGCvXFwHogseZlro=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDZF/6FgujIxLnMbiR4Gvz6UXzkH3GA+gs7+/K
 AX2Fcb+HKeJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw2RfwAKCRAzarMzb2Z/
 l1RsEACJ9klIGtcV/tmw1vLoPlJcHz6ZS8QdiLJ742T1Zaa0De/rovBruTcq0YPS4k8IaAJxvzl
 47wqRla/adbz+ZLIZRXW0PMoJGiTGbDpdgtmXAVdorvKJ5vc9H0D/UfaMkqi4OrpMXTmmu1lF8Z
 BlUoo0EHuiwNHK56nXkmxHff9ecoS508ILjaoUAGiUpjUIXVa/KfBWHDgknRINnnFCwJ+RAEgaN
 yXYpJYFPCHFx0hcJGPZyVopD9KC6bnRKrk0v62j+Tls9F0EsIyhd8oc3XVV1oEzQ4cMvwW6cJ4v
 9URFmRqMef+fdnyIRDIJMyBSikvDqqLBR+5vLQY05YCj0pU0YLy3FUAQU5mzm45JuTBZkNe3rHN
 G6nXqY3GEpCdWijLrCe96kyt1JbtQ/KEIJ/8d2hQm5s/IPWl08rRaoYzOeC4EkEwwFGBTSPvFCr
 2EtlvyfHCvXzKV+10bh7CZNO7LnT3Y+IQKPCYEaIZx8nq1+sDl2kn7fcQvfgqxQuQiqmWW8Jzxg
 IEWO8dknZlUM6DhTgEsnYISCDzDUqEpiXz8g30GO4k223OO7kve7tw3+j5FlDgdCgB9F2RbyXsT
 Ti1QALwU3fCbyN5pOxpk/owC5Atbrwpt8COiq00//FEFzsa8DcSFA3s6NakQqQZy9nR58Qy/Gxs
 nJvcx6+shPKgv2g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svcauth_gss has no unit tests, and the head[0] bound on the RPC
header through the GSS credential can be exercised only over RDMA,
with a Requester that places a Read chunk inside the RPC header. No
in-tree client sends that layout.

Make svcauth_gss_decode_credbody() visible to KUnit and add a suite
that calls it on an xdr_buf laid out as svc_rdma_read_complete_one()
lays out an RDMA_MSG call with one Read chunk. The rejected layouts
place the chunk at the credential length word, before it, and inside
the credential body. The accepted layouts are a contiguous call, a
chunk at or past the end of the credential, and an RDMA_NOMSG call
longer than a page, laid out as svc_rdma_read_complete_pzrc() lays it
out. The last of these records that the head[0] bound depends on the
Read payload starting at offset 0 of rq_pages[0]. The stream carries a
scratch buffer, as rq_arg_stream does. Without one, a credential that
crosses into the pages fails the decode whether or not the bound is
in place.

The suite checks whether the decode accepts each layout. It does not
detect a read outside rq_arg.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/svcauth_gss.h   |   6 +
 net/sunrpc/Kconfig                   |  16 +++
 net/sunrpc/Makefile                  |   2 +
 net/sunrpc/auth_gss/svcauth_gss.c    |   4 +-
 net/sunrpc/tests/svcauth_gss_kunit.c | 255 +++++++++++++++++++++++++++++++++++
 5 files changed, 282 insertions(+), 1 deletion(-)

diff --git a/include/linux/sunrpc/svcauth_gss.h b/include/linux/sunrpc/svcauth_gss.h
index f09c82b0a7ae..877746481130 100644
--- a/include/linux/sunrpc/svcauth_gss.h
+++ b/include/linux/sunrpc/svcauth_gss.h
@@ -24,4 +24,10 @@ struct auth_domain *svcauth_gss_register_pseudoflavor(u32 pseudoflavor,
 						      char *name);
 u32 svcauth_gss_flavor(struct auth_domain *dom);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+bool svcauth_gss_decode_credbody(struct xdr_stream *xdr,
+				 struct rpc_gss_wire_cred *gc,
+				 __be32 **rpcstart);
+#endif
+
 #endif /* _LINUX_SUNRPC_SVCAUTH_GSS_H */
diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
index 8854cf0bb1e1..28c454d6aa95 100644
--- a/net/sunrpc/Kconfig
+++ b/net/sunrpc/Kconfig
@@ -76,6 +76,22 @@ config SUNRPC_KUNIT_TEST
 
 	  If unsure, say N.
 
+config SUNRPC_GSS_KUNIT_TEST
+	tristate "KUnit tests for the RPCSEC_GSS server credential decoder" if !KUNIT_ALL_TESTS
+	depends on SUNRPC_GSS && KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit tests that decode an RPCSEC_GSS credential from
+	  a Call laid out as svcrdma lays out an RDMA_MSG call carrying one
+	  Read chunk, with the chunk placed inside and after the RPC
+	  header, and as it lays out an RDMA_NOMSG call. The tests report
+	  their results in TAP format.
+
+	  For more information on KUnit and unit tests in general, refer
+	  to the KUnit documentation in Documentation/dev-tools/kunit/.
+
+	  If unsure, say N.
+
 config SUNRPC_XPRT_RDMA
 	tristate "RPC-over-RDMA transport"
 	depends on SUNRPC && INFINIBAND && INFINIBAND_ADDR_TRANS
diff --git a/net/sunrpc/Makefile b/net/sunrpc/Makefile
index de080ed08314..5951317c0353 100644
--- a/net/sunrpc/Makefile
+++ b/net/sunrpc/Makefile
@@ -22,3 +22,5 @@ sunrpc-$(CONFIG_SYSCTL) += sysctl.o
 
 obj-$(CONFIG_SUNRPC_KUNIT_TEST) += sunrpc_kunit.o
 sunrpc_kunit-y := tests/xdr_kunit.o
+obj-$(CONFIG_SUNRPC_GSS_KUNIT_TEST) += svcauth_gss_kunit.o
+svcauth_gss_kunit-y := tests/svcauth_gss_kunit.o
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 9fe24a79c54c..a7e6edbbc42c 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -43,6 +43,7 @@
 #include <linux/module.h>
 #include <linux/pagemap.h>
 #include <linux/user_namespace.h>
+#include <kunit/visibility.h>
 
 #include <linux/sunrpc/auth_gss.h>
 #include <linux/sunrpc/gss_err.h>
@@ -1570,7 +1571,7 @@ static void destroy_krb5_enctypes_proc_entry(struct net *net) {}
  *		}
  *	};
  */
-static bool
+VISIBLE_IF_KUNIT bool
 svcauth_gss_decode_credbody(struct xdr_stream *xdr,
 			    struct rpc_gss_wire_cred *gc,
 			    __be32 **rpcstart)
@@ -1617,6 +1618,7 @@ svcauth_gss_decode_credbody(struct xdr_stream *xdr,
 	gc->gc_ctx.len = handle_len;
 	return true;
 }
+EXPORT_SYMBOL_IF_KUNIT(svcauth_gss_decode_credbody);
 
 /**
  * svcauth_gss_accept - Decode and validate incoming RPC_AUTH_GSS credential
diff --git a/net/sunrpc/tests/svcauth_gss_kunit.c b/net/sunrpc/tests/svcauth_gss_kunit.c
new file mode 100644
index 000000000000..8530798e3675
--- /dev/null
+++ b/net/sunrpc/tests/svcauth_gss_kunit.c
@@ -0,0 +1,255 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for svcauth_gss_decode_credbody() on an rq_arg laid out as
+ * svc_rdma_read_complete_one() lays out an RDMA_MSG call carrying one Read
+ * chunk: head[0] holds the inline octets before the chunk position, the
+ * pages hold the chunk payload, and tail[0] holds the inline octets after
+ * the chunk, which follow head[0] in the same Receive buffer. One more case
+ * lays out an RDMA_NOMSG call as svc_rdma_read_complete_pzrc() does. The
+ * tests check only whether the decode accepts the layout.
+ */
+#include <kunit/test.h>
+#include <linux/mm.h>
+#include <linux/string.h>
+#include <linux/sunrpc/msg_prot.h>
+#include <linux/sunrpc/svcauth_gss.h>
+#include <linux/sunrpc/xdr.h>
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#define GSS_TEST_HANDLE_LEN	24
+#define GSS_TEST_BODY_LEN	(XDR_UNIT * 5 + GSS_TEST_HANDLE_LEN)
+#define GSS_TEST_LEN_WORD	(XDR_UNIT * 7)
+#define GSS_TEST_CRED_END	(XDR_UNIT * 8 + GSS_TEST_BODY_LEN)
+#define GSS_TEST_MSG_LEN	(GSS_TEST_CRED_END + XDR_UNIT * 10)
+
+struct gss_test_layout {
+	const char	*desc;
+	bool		chunk;
+	unsigned int	pos;
+	unsigned int	len;
+	bool		accept;
+};
+
+/*
+ * The scratch buffer bridges one segment boundary, so a handle spanning
+ * head[0], the pages, and tail[0] fails the decode with or without the
+ * head[0] bound. A 32-octet chunk keeps the handle in at most two.
+ */
+#define GSS_TEST_IN_CRED(_pos) {					\
+	.desc = "chunk inside credential at " #_pos,			\
+	.chunk = true, .pos = _pos, .len = XDR_UNIT * 8,		\
+	.accept = false,						\
+}
+
+static const struct gss_test_layout gss_test_layouts[] = {
+	{
+		.desc = "contiguous",
+		.accept = true,
+	},
+	{
+		.desc = "chunk at end of credential",
+		.chunk = true, .pos = GSS_TEST_CRED_END, .len = XDR_UNIT * 2,
+		.accept = true,
+	},
+	{
+		.desc = "chunk past end of credential",
+		.chunk = true, .pos = GSS_TEST_CRED_END + XDR_UNIT * 2,
+		.len = XDR_UNIT * 2,
+		.accept = true,
+	},
+	{
+		.desc = "length word in chunk, credential ends in tail",
+		.chunk = true, .pos = GSS_TEST_LEN_WORD, .len = XDR_UNIT * 2,
+		.accept = false,
+	},
+	{
+		.desc = "length word in chunk, credential ends in chunk",
+		.chunk = true, .pos = GSS_TEST_LEN_WORD, .len = XDR_UNIT * 16,
+		.accept = false,
+	},
+	{
+		.desc = "empty chunk at length word",
+		.chunk = true, .pos = GSS_TEST_LEN_WORD, .len = 0,
+		.accept = false,
+	},
+	{
+		.desc = "chunk before length word",
+		.chunk = true, .pos = XDR_UNIT * 2, .len = XDR_UNIT * 2,
+		.accept = false,
+	},
+	{
+		.desc = "chunk from 8 through length word",
+		.chunk = true, .pos = XDR_UNIT * 2, .len = XDR_UNIT * 6,
+		.accept = false,
+	},
+	{
+		.desc = "chunk from 8 holds credential",
+		.chunk = true, .pos = XDR_UNIT * 2, .len = XDR_UNIT * 22,
+		.accept = false,
+	},
+	GSS_TEST_IN_CRED(32),
+	GSS_TEST_IN_CRED(36),
+	GSS_TEST_IN_CRED(40),
+	GSS_TEST_IN_CRED(44),
+	GSS_TEST_IN_CRED(48),
+	GSS_TEST_IN_CRED(52),
+	GSS_TEST_IN_CRED(56),
+	GSS_TEST_IN_CRED(60),
+	GSS_TEST_IN_CRED(64),
+	GSS_TEST_IN_CRED(68),
+	GSS_TEST_IN_CRED(72),
+};
+
+KUNIT_ARRAY_PARAM_DESC(gss_test_layout, gss_test_layouts, desc);
+
+static void gss_test_build_call(u8 *msg)
+{
+	__be32 *p = (__be32 *)msg;
+
+	*p++ = cpu_to_be32(0x12345678);
+	*p++ = cpu_to_be32(RPC_CALL);
+	*p++ = cpu_to_be32(RPC_VERSION);
+	*p++ = cpu_to_be32(100003);
+	*p++ = cpu_to_be32(3);
+	*p++ = cpu_to_be32(1);
+	*p++ = cpu_to_be32(RPC_AUTH_GSS);
+	*p++ = cpu_to_be32(GSS_TEST_BODY_LEN);
+	*p++ = cpu_to_be32(RPC_GSS_VERSION);
+	*p++ = cpu_to_be32(RPC_GSS_PROC_DATA);
+	*p++ = cpu_to_be32(1);
+	*p++ = cpu_to_be32(RPC_GSS_SVC_NONE);
+	*p++ = cpu_to_be32(GSS_TEST_HANDLE_LEN);
+	memset(p, 0xc5, GSS_TEST_HANDLE_LEN);
+}
+
+static void gss_test_free_page(void *page)
+{
+	__free_page(page);
+}
+
+static struct page *gss_test_alloc_page(struct kunit *test)
+{
+	struct page *page;
+
+	page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, gss_test_free_page,
+						  page));
+	return page;
+}
+
+static void gss_test_check_decode(struct kunit *test, struct xdr_buf *buf,
+				  bool accept)
+{
+	struct rpc_gss_wire_cred gc;
+	struct xdr_stream xdr;
+	__be32 *rpcstart;
+	unsigned int i;
+	void *scratch;
+	u32 word;
+
+	scratch = kunit_kzalloc(test, RPC_MAX_AUTH_SIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, scratch);
+
+	xdr_init_decode(&xdr, buf, buf->head[0].iov_base, NULL);
+	/* A credential that crosses segments otherwise fails the decode. */
+	xdr_set_scratch_buffer(&xdr, scratch, RPC_MAX_AUTH_SIZE);
+	for (i = 0; i < GSS_TEST_LEN_WORD / XDR_UNIT; i++)
+		KUNIT_ASSERT_EQ(test, xdr_stream_decode_u32(&xdr, &word), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			svcauth_gss_decode_credbody(&xdr, &gc, &rpcstart),
+			accept);
+	if (accept) {
+		KUNIT_EXPECT_PTR_EQ(test, rpcstart,
+				    (__be32 *)buf->head[0].iov_base);
+		KUNIT_EXPECT_EQ(test, gc.gc_ctx.len, GSS_TEST_HANDLE_LEN);
+	}
+}
+
+static void gss_test_decode_credbody(struct kunit *test)
+{
+	const struct gss_test_layout *l = test->param_value;
+	struct xdr_buf buf;
+	struct page *page;
+	u8 *msg, *recv;
+
+	KUNIT_ASSERT_LE(test, l->pos + l->len, GSS_TEST_MSG_LEN);
+
+	msg = kunit_kzalloc(test, GSS_TEST_MSG_LEN, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, msg);
+	recv = kunit_kzalloc(test, GSS_TEST_MSG_LEN, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, recv);
+	page = gss_test_alloc_page(test);
+
+	gss_test_build_call(msg);
+
+	memset(&buf, 0, sizeof(buf));
+	buf.pages = &page;
+	buf.len = GSS_TEST_MSG_LEN;
+	buf.buflen = GSS_TEST_MSG_LEN;
+	buf.head[0].iov_base = recv;
+	if (!l->chunk) {
+		memcpy(recv, msg, GSS_TEST_MSG_LEN);
+		buf.head[0].iov_len = GSS_TEST_MSG_LEN;
+		buf.tail[0].iov_base = recv + GSS_TEST_MSG_LEN;
+	} else {
+		memcpy(recv, msg, l->pos);
+		memcpy(recv + l->pos, msg + l->pos + l->len,
+		       GSS_TEST_MSG_LEN - l->pos - l->len);
+		memcpy(page_address(page), msg + l->pos, l->len);
+		buf.head[0].iov_len = l->pos;
+		buf.page_len = l->len;
+		buf.tail[0].iov_base = recv + l->pos;
+		buf.tail[0].iov_len = GSS_TEST_MSG_LEN - l->pos - l->len;
+	}
+
+	gss_test_check_decode(test, &buf, l->accept);
+}
+
+/*
+ * An RDMA_NOMSG call longer than a page, laid out as
+ * svc_rdma_read_complete_pzrc() lays it out: the Read payload starts at
+ * offset 0 of rq_pages[0], which becomes head[0], however large the
+ * transport header is. That placement is what keeps a conforming RPC
+ * header within head[0].
+ */
+static void gss_test_decode_credbody_pzrc(struct kunit *test)
+{
+	unsigned int readbytes = PAGE_SIZE + XDR_UNIT * 4;
+	struct page *pages[2];
+	struct xdr_buf buf;
+
+	pages[0] = gss_test_alloc_page(test);
+	pages[1] = gss_test_alloc_page(test);
+	gss_test_build_call(page_address(pages[0]));
+
+	memset(&buf, 0, sizeof(buf));
+	buf.len = readbytes;
+	buf.buflen = readbytes;
+	buf.head[0].iov_base = page_address(pages[0]);
+	buf.head[0].iov_len = min_t(size_t, PAGE_SIZE, readbytes);
+	buf.pages = &pages[1];
+	buf.page_len = readbytes - buf.head[0].iov_len;
+
+	gss_test_check_decode(test, &buf, true);
+}
+
+static struct kunit_case svcauth_gss_test_cases[] = {
+	KUNIT_CASE_PARAM(gss_test_decode_credbody,
+			 gss_test_layout_gen_params),
+	KUNIT_CASE(gss_test_decode_credbody_pzrc),
+	{}
+};
+
+static struct kunit_suite svcauth_gss_test_suite = {
+	.name = "svcauth_gss",
+	.test_cases = svcauth_gss_test_cases,
+};
+
+kunit_test_suite(svcauth_gss_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for the RPCSEC_GSS server credential decoder");
+MODULE_LICENSE("GPL");

-- 
2.56.0

