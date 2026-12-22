Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938127;
	b=GB3+gjNhNmnMDhlEkvbEIM0LUIemIP5wKszRnDiG+KPAvbFFnZbK6Qh7X81YdGqNCJkx
	 HzVQmx/BUvLXCM95Myzlg44zWWM4MFWzvcFaRapAoG2NUGMbasGZFbPP4OYZ2XK1c/NoU
	 Pi2UQTTOKSt2setkkigmlbZyIYN9KtP4QTmthJel+FiO5DuRSazAKRQQ0BMuKcGbCK1Q5
	 NFC6gKUvGOJYaJAcYqLv0aKLlYqYPujfsEOmDytm/3so+41YLY4KqeEA9H1aD12q3qHN/
	 cEZfbcD8+idwYgFENXGo3slLhl53ZYbRf6ev90h/86FjSVSwn8zSQBDCBiO0yYID/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SZOFhFV2N4T4HrtkUbTJvqQQXe2YFDdZp5oLW6FWvtY=;
	b=yj67ZbA3fOxcXoB+R2TWlhaCXjsqR66Bjv3AdIFuMkaiueV+Aj0hjxFeKayn8qDYbc90
	 RtMg9gXqG0nDsdPtjbaSEPq8ReTaIF8PynwMA3Oiz4VdaL5RbOGKwituoyMktaQ52mbzI
	 xk6W09z6fv2p+GbcW99RRR5GPwJNOHfNkTc8+ItojMC3sxJCpyhoM2rzclYc3PFEuAExm
	 CZk9uJJrLA1Ls7Yf4gncOfQVGOlT22lV5MWsp1JeojFCfdEFZ8+P4P86q+xUWudG0vqUY
	 wPU2IA7akvWUxRVzZjG+n3kyrFQVGS0Zp/WP/KlDnFJ48v1Ypkdw1mfkrsLoq1RtVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ik8beefc;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4901606A338
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 11:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4901606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ik8beefc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=SZ
	OFhFV2N4T4HrtkUbTJvqQQXe2YFDdZp5oLW6FWvtY=; b=ik8beefcli+KrbfblB
	XQ6FUSePjs2vb6b9m383L/IZee5V0GW33UwLgPfaEWxYtAsAaqdBnFRH7Mba5w0L
	hmBbXF/SPTAPFMQgGmvfbxjwFV0Uk/4RRRssH4knWya+q07PO0+j53KYkyrfXzdY
	B1RK3kdbiyMF5b1TaRCdlv5t4=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3f6qkWyprDzNvPg--.7934S2;
	Tue, 22 Dec 2026 19:14:44 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linux-nfs@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>
Subject: [PATCH v2] SUNRPC: avoid quadratic Kerberos RRC rotation
Date: Tue, 22 Dec 2026 11:14:43 +0000
Message-Id: <20261222111443.216580-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f6qkWyprDzNvPg--.7934S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFy5Gw4xZrW3KryDZF15CFg_yoWfCFW3pF
	Z5ur1aqr43JF1Ivrn7Ar1rZr1Syw4vkr1xGrW7Xr4avFn7KF1Sqa4jgry8KryUWr4SgF40
	kw42gFZrGw1DCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUuctUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwRlc2sqW6TUPQAA3K

From: Shawn Shao <shawnq1@163.com>

gss_krb5_unwrap_v2() applies RRC before verifying the protected body. A
large RRC repeatedly walks the XDR buffer in 32-byte increments. An
on-path attacker who can modify the RRC field can therefore increase CPU
work in the receiving NFS service before the altered token is rejected
during integrity verification.

Rotate the data in one pass using temporary storage for the smaller side
of the rotation. The temporary allocation is bounded by half of the
rotated data, and an allocation failure rejects the token.

Add KUnit coverage for every 16-bit RRC value with an XDR buffer split
across the head, pages, and tail.

Fixes: c52226daf553 ("rpc: handle rotated gss data for Windows interoperability")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Replace repeated 32-byte rotations with one linear-time shift.
- Add KUnit coverage for all RRC values and a segmented XDR buffer.
- Keep XDR helper error handling separate from the rotation change.

Tested: x86_64 KUnit-enabled bzImage build. The gss_krb5 suite passed
gss_krb5_rrc_rotation_test, which checks all 65,536 RRC values on an XDR
buffer split across the head, two pages, and tail.

 net/sunrpc/auth_gss/Makefile            |    1 
 net/sunrpc/auth_gss/gss_krb5_internal.h |    2 +
 net/sunrpc/auth_gss/gss_krb5_test.c     |   89 +++++++++++++++++++++++++++++
 net/sunrpc/auth_gss/gss_krb5_wrap.c     |   96 ++++++++++++++++++-------------
 4 files changed, 147 insertions(+), 41 deletions(-)

diff --git a/net/sunrpc/auth_gss/Makefile b/net/sunrpc/auth_gss/Makefile
index 68676389d65f1..ce961af2f32d0 100644
--- a/net/sunrpc/auth_gss/Makefile
+++ b/net/sunrpc/auth_gss/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_RPCSEC_GSS_KRB5) += rpcsec_gss_krb5.o
 
 rpcsec_gss_krb5-y := gss_krb5_mech.o gss_krb5_seal.o gss_krb5_unseal.o \
 	gss_krb5_wrap.o gss_krb5_crypto.o
+rpcsec_gss_krb5-$(CONFIG_KUNIT) += gss_krb5_test.o
diff --git a/net/sunrpc/auth_gss/gss_krb5_internal.h b/net/sunrpc/auth_gss/gss_krb5_internal.h
index 3b392e96f25d6..ea35321d8d730 100644
--- a/net/sunrpc/auth_gss/gss_krb5_internal.h
+++ b/net/sunrpc/auth_gss/gss_krb5_internal.h
@@ -48,6 +48,8 @@ u32 gss_krb5_unwrap_v2(struct krb5_ctx *kctx, int offset, int len,
 		       struct xdr_buf *buf, unsigned int *slack,
 		       unsigned int *align);
 
+int gss_krb5_rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift);
+
 /*
  * Implementation internal functions
  */
diff --git a/net/sunrpc/auth_gss/gss_krb5_test.c b/net/sunrpc/auth_gss/gss_krb5_test.c
new file mode 100644
index 0000000000000..8500228fd583b
--- /dev/null
+++ b/net/sunrpc/auth_gss/gss_krb5_test.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+#include <linux/mm.h>
+#include <linux/sunrpc/gss_krb5.h>
+#include <linux/sunrpc/xdr.h>
+
+#include "gss_krb5_internal.h"
+
+#define TEST_HEAD_LEN 31
+#define TEST_PAGE_LEN 128
+#define TEST_TAIL_LEN 37
+#define TEST_BASE 7
+
+static void gss_krb5_free_page(void *data)
+{
+	__free_page(data);
+}
+
+static void gss_krb5_rrc_rotation_test(struct kunit *test)
+{
+	struct page *pages[2];
+	struct xdr_buf buf = {};
+	u8 *head, *tail, *initial, *actual, *expected;
+	unsigned int len, body_len, rrc, i;
+	int err;
+
+	head = kunit_kmalloc(test, TEST_HEAD_LEN, GFP_KERNEL);
+	tail = kunit_kmalloc(test, TEST_TAIL_LEN, GFP_KERNEL);
+	len = TEST_HEAD_LEN + TEST_PAGE_LEN + TEST_TAIL_LEN;
+	initial = kunit_kmalloc(test, len, GFP_KERNEL);
+	actual = kunit_kmalloc(test, len, GFP_KERNEL);
+	expected = kunit_kmalloc(test, len, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, head);
+	KUNIT_ASSERT_NOT_NULL(test, tail);
+	KUNIT_ASSERT_NOT_NULL(test, initial);
+	KUNIT_ASSERT_NOT_NULL(test, actual);
+	KUNIT_ASSERT_NOT_NULL(test, expected);
+
+	for (i = 0; i < ARRAY_SIZE(pages); i++) {
+		pages[i] = alloc_page(GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, pages[i]);
+		err = kunit_add_action_or_reset(test, gss_krb5_free_page,
+						pages[i]);
+		KUNIT_ASSERT_EQ(test, err, 0);
+	}
+
+	for (i = 0; i < len; i++)
+		initial[i] = i;
+	buf.head[0].iov_base = head;
+	buf.head[0].iov_len = TEST_HEAD_LEN;
+	buf.pages = pages;
+	buf.page_base = PAGE_SIZE - 64;
+	buf.page_len = TEST_PAGE_LEN;
+	buf.tail[0].iov_base = tail;
+	buf.tail[0].iov_len = TEST_TAIL_LEN;
+	buf.len = len;
+	buf.buflen = len;
+	body_len = len - TEST_BASE;
+
+	for (rrc = 0; rrc <= U16_MAX; rrc++) {
+		unsigned int shift = rrc % body_len;
+
+		memcpy(expected, initial, TEST_BASE);
+		for (i = 0; i < body_len; i++)
+			expected[TEST_BASE + i] =
+				initial[TEST_BASE + (i + shift) % body_len];
+
+		err = write_bytes_to_xdr_buf(&buf, 0, initial, len);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		err = gss_krb5_rotate_left(TEST_BASE, &buf, rrc);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		err = read_bytes_from_xdr_buf(&buf, 0, actual, len);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		KUNIT_EXPECT_MEMEQ(test, actual, expected, len);
+	}
+}
+
+static struct kunit_case gss_krb5_test_cases[] = {
+	KUNIT_CASE(gss_krb5_rrc_rotation_test),
+	{}
+};
+
+static struct kunit_suite gss_krb5_test_suite = {
+	.name = "gss_krb5",
+	.test_cases = gss_krb5_test_cases,
+};
+
+kunit_test_suite(gss_krb5_test_suite);
diff --git a/net/sunrpc/auth_gss/gss_krb5_wrap.c b/net/sunrpc/auth_gss/gss_krb5_wrap.c
index d3f61c4b5a137..e997c421bb0d8 100644
--- a/net/sunrpc/auth_gss/gss_krb5_wrap.c
+++ b/net/sunrpc/auth_gss/gss_krb5_wrap.c
@@ -30,6 +30,7 @@
 
 #include <linux/types.h>
 #include <linux/jiffies.h>
+#include <linux/slab.h>
 #include <linux/sunrpc/gss_krb5.h>
 #include <linux/pagemap.h>
 
@@ -39,58 +40,71 @@
 # define RPCDBG_FACILITY	RPCDBG_AUTH
 #endif
 
-/*
- * We can shift data by up to LOCAL_BUF_LEN bytes in a pass.  If we need
- * to do more than that, we shift repeatedly.  Kevin Coffman reports
- * seeing 28 bytes as the value used by Microsoft clients and servers
- * with AES, so this constant is chosen to allow handling 28 in one pass
- * without using too much stack space.
- *
- * If that proves to a problem perhaps we could use a more clever
- * algorithm.
- */
+/* Scratch space for shifting data through an XDR buffer. */
 #define LOCAL_BUF_LEN 32u
 
-static void rotate_buf_a_little(struct xdr_buf *buf, unsigned int shift)
+static int rotate_buf(struct xdr_buf *buf, unsigned int shift)
 {
-	char head[LOCAL_BUF_LEN];
+	char saved[LOCAL_BUF_LEN];
 	char tmp[LOCAL_BUF_LEN];
-	unsigned int this_len, i;
-
-	BUG_ON(shift > LOCAL_BUF_LEN);
-
-	read_bytes_from_xdr_buf(buf, 0, head, shift);
-	for (i = 0; i + shift < buf->len; i += LOCAL_BUF_LEN) {
-		this_len = min(LOCAL_BUF_LEN, buf->len - (i + shift));
-		read_bytes_from_xdr_buf(buf, i+shift, tmp, this_len);
-		write_bytes_to_xdr_buf(buf, i, tmp, this_len);
+	char *scratch = saved;
+	unsigned int len, pos, n;
+
+	if (shift <= buf->len / 2) {
+		len = shift;
+		if (len > sizeof(saved)) {
+			scratch = kmalloc(len, GFP_NOFS);
+			if (!scratch)
+				return -ENOMEM;
+		}
+
+		read_bytes_from_xdr_buf(buf, 0, scratch, len);
+		for (pos = 0; pos < buf->len - len; pos += n) {
+			n = min_t(unsigned int, sizeof(tmp),
+				  buf->len - len - pos);
+			read_bytes_from_xdr_buf(buf, pos + len, tmp, n);
+			write_bytes_to_xdr_buf(buf, pos, tmp, n);
+		}
+		write_bytes_to_xdr_buf(buf, buf->len - len, scratch, len);
+	} else {
+		len = buf->len - shift;
+		if (len > sizeof(saved)) {
+			scratch = kmalloc(len, GFP_NOFS);
+			if (!scratch)
+				return -ENOMEM;
+		}
+
+		read_bytes_from_xdr_buf(buf, shift, scratch, len);
+		pos = shift;
+		while (pos) {
+			n = min_t(unsigned int, sizeof(tmp), pos);
+			pos -= n;
+			read_bytes_from_xdr_buf(buf, pos, tmp, n);
+			write_bytes_to_xdr_buf(buf, pos + len, tmp, n);
+		}
+		write_bytes_to_xdr_buf(buf, 0, scratch, len);
 	}
-	write_bytes_to_xdr_buf(buf, buf->len - shift, head, shift);
-}
 
-static void _rotate_left(struct xdr_buf *buf, unsigned int shift)
-{
-	int shifted = 0;
-	int this_shift;
-
-	if (!buf->len)
-		return;
-	shift %= buf->len;
-	while (shifted < shift) {
-		this_shift = min(shift - shifted, LOCAL_BUF_LEN);
-		rotate_buf_a_little(buf, this_shift);
-		shifted += this_shift;
-	}
+	if (scratch != saved)
+		kfree(scratch);
+	return 0;
 }
 
-static void rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
+int gss_krb5_rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
 {
 	struct xdr_buf subbuf;
+	int err;
 
 	if (buf->len <= base)
-		return;
+		return 0;
 	xdr_buf_subsegment(buf, &subbuf, base, buf->len - base);
-	_rotate_left(&subbuf, shift);
+	if (!subbuf.len)
+		return 0;
+	shift %= subbuf.len;
+	if (!shift)
+		return 0;
+	err = rotate_buf(&subbuf, shift);
+	return err;
 }
 
 u32
@@ -187,8 +201,8 @@ gss_krb5_unwrap_v2(struct krb5_ctx *kctx, int offset, int len,
 	 * doesn't want it checked; see page 6 of rfc 2203.
 	 */
 
-	if (rrc != 0)
-		rotate_left(offset + 16, buf, rrc);
+	if (rrc && gss_krb5_rotate_left(offset + 16, buf, rrc))
+		return GSS_S_FAILURE;
 
 	err = gss_krb5_aead_decrypt(kctx, offset, len, buf,
 				    &headskip, &tailskip);

