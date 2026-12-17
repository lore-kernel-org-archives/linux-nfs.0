Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519367;
	b=shFHMk+hanBODkByXxVa230/uEYc56GEG6F2lLW2SSpM61TVA6YfYkuB8ATXv7ePnutK
	 3YOdkinz8Q8dIKccIRkOXPrfQZW5smp0o2R3wL7dTt2tgmeHybLNkIHLoQ+25mJCJbJ8z
	 VufJfw9gXmWLvswGHTDR0rxGjqPcMzfWZpGumTBlAikbx7rtBCONgIXcg7/kTnZQmC/SR
	 oyajLe0s2cMljfidjLfkWcYMwwZKrXBCFlnlqfnciBT6wtMcTIibraJJ8F3uCwq9ejvcU
	 wcwBjOqpTmsWHZmTyWR18Vtu9kSxBjJhjNtx3m3A+TKDZ6Ui6eE7QdTMVwb4vf9VloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519367;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dG9Fm7XoazQXyAbVNo5XV0Jd3SQBl0YJiMINfvwNqF8=;
	b=FjkTSyk9EtZOjnIvFRhMFxbtQuGrmwQrQlTnEMA1mwymZnNg3y7T5k8RkQCFC5UGFnx+
	 0oV+rECxgxBGNFiUI9vMCAP85HogFEJzBI1BkoJ5LqiDreVvVBsmFgEYBaj3QVimkqFLZ
	 VRERr5k2+PkLT2v/31kkzJJ4RdRLceO9ogHLKuDg7DruByOaPC08RoSCoCsf+qW73pTrB
	 IYUVHBMqzmLPDwSmnKizMMpXiH76IavyC4bm0vm3NCqjtioSBrXvRk0s9NVC3JA06s2kt
	 E3AlzxpGlYRHkDO6F/1ow7WcKUtJcFK6ynzxcmhxfIFgnSR/dZje59woRJSK65/z7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eMjsoge5;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A4D606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 14:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eMjsoge5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dG
	9Fm7XoazQXyAbVNo5XV0Jd3SQBl0YJiMINfvwNqF8=; b=eMjsoge5Qi7bWJdXWw
	S2RiETBDJSkdB+rvdeTKwGqijg55zx8yXux0sLq3fu3qlMYzX8MdujBnyeE7QGg5
	+8VES/4BxdRwNqimXK92PR3B8Ljt6U/PdboyEP6nPP7OefTJWhtuj2VEh9kCh6Tr
	f++9ZynWza01wZFY1kDR++X+U=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDHPaH19yNrlIWAPA--.17604S2;
	Thu, 17 Dec 2026 22:55:50 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH] SUNRPC: avoid quadratic Kerberos RRC rotation
Date: Thu, 17 Dec 2026 14:55:49 +0000
Message-Id: <20261217145549.3923415-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDHPaH19yNrlIWAPA--.17604S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jry8trWrCrW3XFW5uFWDXFb_yoWxJF4DpF
	WYgr90vr4fJF12qrnYyF1rXr1ftwn2kr1xGrZrWrs7Zr4rKrs2vFyIg34Fgr1UWr1fWa4U
	ta13uF47Kwn7Cw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UuHqsUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hfe7Gsj9-fj-gAA3C

gss_krb5_unwrap_v2() applies RRC by repeatedly rotating the XDR buffer in
32-byte steps. Each step walks the token, so a large token with a high RRC
requires work proportional to the token size times the number of steps.
An authenticated RPCSEC_GSS client can keep an nfsd worker busy in this
path before the private-body integrity check rejects the request.

Use an in-place linear-time rotation for large shifts while preserving the
existing small-shift path and modulo handling for every 16-bit RRC value.
Propagate XDR buffer helper errors so malformed buffer layouts are rejected.

Review of the XDR rotation path found the repeated token walks. A QEMU
NFSv4.1 sec=krb5p workload confirmed the impact: eight clients sending a
high-RRC token with an invalid private-body tag delayed an unrelated lookup
to 6.6 seconds, while the RRC=0 control took 6.1 ms. The patched high-RRC run
took 4.1 ms. The proxy modified the token; the kernel was not modified and no
error injection was used.

The fix was tested with the valid and invalid high-RRC cases and KUnit coverage
for all 65,536 RRC values and segmented XDR layouts. No kernel selftests were
run. Reproducer: https://gist.github.com/shaos26/fcc0eaff207f8caa266255945cda536d

Fixes: c52226daf553 ("rpc: handle rotated gss data for Windows interoperability")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Related reports: CVE-2026-89542 and CVE-2026-89541 address short-
    token and length validation in this path; this patch addresses repeated
    RRC rotation.

net/sunrpc/auth_gss/gss_krb5_wrap.c | 119 +++++++++++++++++++++++++----------
 1 file changed, 85 insertions(+), 34 deletions(-)

diff --git a/net/sunrpc/auth_gss/gss_krb5_wrap.c b/net/sunrpc/auth_gss/gss_krb5_wrap.c
index d3f61c4b5a137..74cb63c597e2c 100644
--- a/net/sunrpc/auth_gss/gss_krb5_wrap.c
+++ b/net/sunrpc/auth_gss/gss_krb5_wrap.c
@@ -39,58 +39,109 @@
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
+/* Temporary storage used when reversing a segment of an XDR buffer. */
 #define LOCAL_BUF_LEN 32u
 
-static void rotate_buf_a_little(struct xdr_buf *buf, unsigned int shift)
+static int reverse_xdr_buf(struct xdr_buf *buf)
+{
+	char left[LOCAL_BUF_LEN];
+	char right[LOCAL_BUF_LEN];
+	char tmp;
+	unsigned int start = 0, end = buf->len;
+	unsigned int len, i;
+	int err;
+
+	while (end - start > 1) {
+		len = min_t(unsigned int, LOCAL_BUF_LEN,
+			    (end - start) / 2);
+		err = read_bytes_from_xdr_buf(buf, start, left, len);
+		if (err)
+			return err;
+		err = read_bytes_from_xdr_buf(buf, end - len, right, len);
+		if (err)
+			return err;
+		for (i = 0; i < len / 2; i++) {
+			tmp = left[i];
+			left[i] = left[len - i - 1];
+			left[len - i - 1] = tmp;
+			tmp = right[i];
+			right[i] = right[len - i - 1];
+			right[len - i - 1] = tmp;
+		}
+		err = write_bytes_to_xdr_buf(buf, start, right, len);
+		if (err)
+			return err;
+		err = write_bytes_to_xdr_buf(buf, end - len, left, len);
+		if (err)
+			return err;
+		start += len;
+		end -= len;
+	}
+	return 0;
+}
+
+static int rotate_buf_a_little(struct xdr_buf *buf, unsigned int shift)
 {
 	char head[LOCAL_BUF_LEN];
 	char tmp[LOCAL_BUF_LEN];
-	unsigned int this_len, i;
-
-	BUG_ON(shift > LOCAL_BUF_LEN);
+	unsigned int len, i;
+	int err;
 
-	read_bytes_from_xdr_buf(buf, 0, head, shift);
+	err = read_bytes_from_xdr_buf(buf, 0, head, shift);
+	if (err)
+		return err;
 	for (i = 0; i + shift < buf->len; i += LOCAL_BUF_LEN) {
-		this_len = min(LOCAL_BUF_LEN, buf->len - (i + shift));
-		read_bytes_from_xdr_buf(buf, i+shift, tmp, this_len);
-		write_bytes_to_xdr_buf(buf, i, tmp, this_len);
+		len = min_t(unsigned int, LOCAL_BUF_LEN,
+			    buf->len - (i + shift));
+		err = read_bytes_from_xdr_buf(buf, i + shift, tmp, len);
+		if (err)
+			return err;
+		err = write_bytes_to_xdr_buf(buf, i, tmp, len);
+		if (err)
+			return err;
 	}
-	write_bytes_to_xdr_buf(buf, buf->len - shift, head, shift);
+	return write_bytes_to_xdr_buf(buf, buf->len - shift, head, shift);
 }
 
-static void _rotate_left(struct xdr_buf *buf, unsigned int shift)
+static int _rotate_left(struct xdr_buf *buf, unsigned int shift)
 {
-	int shifted = 0;
-	int this_shift;
+	struct xdr_buf subbuf;
+	int err;
 
 	if (!buf->len)
-		return;
+		return 0;
 	shift %= buf->len;
-	while (shifted < shift) {
-		this_shift = min(shift - shifted, LOCAL_BUF_LEN);
-		rotate_buf_a_little(buf, this_shift);
-		shifted += this_shift;
-	}
+	if (!shift)
+		return 0;
+	if (shift <= LOCAL_BUF_LEN)
+		return rotate_buf_a_little(buf, shift);
+	err = xdr_buf_subsegment(buf, &subbuf, 0, shift);
+	if (err)
+		return err;
+	err = reverse_xdr_buf(&subbuf);
+	if (err)
+		return err;
+	err = xdr_buf_subsegment(buf, &subbuf, shift, buf->len - shift);
+	if (err)
+		return err;
+	err = reverse_xdr_buf(&subbuf);
+	if (err)
+		return err;
+	/* Reverse the two parts, then the whole buffer, to rotate left. */
+	return reverse_xdr_buf(buf);
 }
 
-static void rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
+static int rotate_left(u32 base, struct xdr_buf *buf, unsigned int shift)
 {
 	struct xdr_buf subbuf;
+	int err;
 
 	if (buf->len <= base)
-		return;
-	xdr_buf_subsegment(buf, &subbuf, base, buf->len - base);
-	_rotate_left(&subbuf, shift);
+		return 0;
+	err = xdr_buf_subsegment(buf, &subbuf, base, buf->len - base);
+	if (err)
+		return err;
+	return _rotate_left(&subbuf, shift);
 }
 
 u32
@@ -187,8 +238,8 @@ gss_krb5_unwrap_v2(struct krb5_ctx *kctx, int offset, int len,
 	 * doesn't want it checked; see page 6 of rfc 2203.
 	 */
 
-	if (rrc != 0)
-		rotate_left(offset + 16, buf, rrc);
+	if (rrc != 0 && rotate_left(offset + 16, buf, rrc))
+		return GSS_S_FAILURE;
 
 	err = gss_krb5_aead_decrypt(kctx, offset, len, buf,
 				    &headskip, &tailskip);

