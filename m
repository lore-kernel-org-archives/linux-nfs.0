Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051332;
	b=obaih3Rtm/orJ28JMDRQv0Tt76dZQLgFrf3WMpv6m1JL+0XUlWxo1aeJZTw4zZuJqOR1
	 xzuaR1fKnvrRO5Og7qeGboWPylcRK9ukLI5ZXvRLNIBn3cvhyuPVax1iv2snjxqH+vVDf
	 nFgQkVtI12/3IYckC/o+XBF5yYrOiu7TUjhMi+3cbK2KY/3WZsGT5nSIXB+7luN33OXj8
	 6xBkTGbDEOwRTl52hcOABKnCmOJv+l5gRi2gGu0ZQ9foe202AX+8UMRA8fLZGS8FJK4gC
	 /exKGiwGgKseVNjcVqjcl2AUaoPz7bpYw8t06kPTbsRlLe+8PNUK2OPgixe4svgM+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051332;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sJv9u1ybebQH535b+yjVTQoXfmHrV6FRQAbuUrvDzIU=;
	b=0cKq4/6A8aqkz75gN6//XWR12MMX6xPSKP5cCsJ4RH+kaZ+oZgNLNToXhNKRw+GdV7w7
	 dtXUT7XX3NOLOC9fu/wTD81maXo+4/JzZ+oQKZImh6iXRSj8eCBDCnypm+ZDbqr1G6txM
	 K45Ew0zpZV0vMSB5wh2Nxy4zVeCey6MkWSyQy4VKSXhussbf7T5mRZNhjbBFdyU8NJfqI
	 fyU3WwbZuWHZnduvX8JGM+c6OOScwsFZd2p72t08ki5cvca2Lte24KR26yPupZiIv6rkQ
	 1BYcUAue+ifO2AueQ7A1Zg9vHaIiWWK/LUhPrS3bB7zxx+nhHwcEpYeRonyoby6Sxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0cmhSuk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4633606A336
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0cmhSuk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CE11F0092B;
	Mon, 30 Nov 2026 15:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051332;
	bh=sJv9u1ybebQH535b+yjVTQoXfmHrV6FRQAbuUrvDzIU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=b0cmhSukyrXXydenF0i6eNxWxghx3Mo3vYpkwrMCxcM1BM1M2NyU5AD8SL5jRI9ro
	 DhWWQ2/jIszjj3EQewDlC9eme5C5IZZ4X5BSwehRukXgTO1zvgmdWeriaA1gy9PtPt
	 s2t/aiBXcWeemmYQd+LSlAujfgm+XOER6Vz4l/Rsgx4Lssu2PiIGx63RwN7aVXQdmM
	 QMsaax0nTvG2cYUTjmSmKniur4jCHROwJc6I384pa+DXKpfTQG5MP0NZHa0cCTxBqA
	 MHDUh0MhVJ2jiBGlotWTOjJ406zW7zC9j3KOJOY8reFFH5IeZDr1nO6DuW5+ua5cVY
	 dRAzC9ukKO1cQ==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 10:08:40 -0500
Subject: [PATCH 2/3] SUNRPC: Reject a GSS privacy token header that does
 not lie in head[0]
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
Message-Id: <20261130-gss-rpcstart-oob-v1-2-8ce0f5b82c5a@kernel.org>
References: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
In-Reply-To: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066; i=cel@kernel.org;
 h=from:subject:message-id; bh=wv3Ge0VA3z4BzwDldHhn8mQ123EQgKEg/2y7hGgIpnI=;
 b=kA0DAAoBM2qzM29mf5cByyZiAGsNkX+gNe/gTUktriyiFl1hYoRwMQJa2RoAUpaYNFNI1vC8R
 okCMwQAAQoAHRYhBCiy5bASht8kPPI+/jNqszNvZn+XBQJrDZF/AAoJEDNqszNvZn+XcXUQAI/j
 yGan7uKNHLdeFGbyhqFujOSzHEoERmSXQHenWNz6J6VDGPFIJogsPSuVmlK0NGUo5v1vBOYIGXz
 W85XHXqyNhdceLhrziFmWmfM4NnQZrlzxpplYE20H6Oq+JIUqRSxHfG4nXIRjZHfGVwphMMHvK7
 afLG2jNNUPsWz7jk3SfCxtIw0aKd7Kg4c7hEjbU9+0SNmo13oA5TMYlP6SMhs/23NI5oYNp4Dqg
 EfUeNUKefjYRqNXRajLjuNyIuLfWH4MvKIS6weKGLLqgqRAmY/INWYKJgWyJQDo9RxRn20q6ZnX
 +SyL5UgtcWYorlwyW7qGJE3Lb8gMI9rrxq5dcoKkNjyVdK09+fxrBMjjVh4Z5L25CnjNmFjmDex
 3ZskpzbA0TwXvdVMWExXXk3YS6XGiLD1a5N4nICd9eujgoCqxKHma6ztSJJ6ZigiCXe0ymRlHIu
 RvbQrYug1RGmimAXl/MGUHvTb+HYjJx0yu/r1tpsHnYfIxx/FGKDGiNlar+wTlvwn+sLU7Gx/kG
 OqLTuFPjMGJfLLQ0XP5kgyUgqU6b5GhygIfLW82RGht8CbyaN+qPEw7k8WajKtqm4UYvnRZnvX8
 IfE7WJSFw68QnzWD78IQ4AULKCPhE/na6DRE5RIgi8db7NuRMMh4T9/9xVsVHCj8ANtbDMdLlCF
 VjIWA
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svcauth_gss_unwrap_priv() passes the stream position of the privacy
body to gss_unwrap() as the offset. gss_krb5_unwrap_v2() reads
the 16-octet token header at buf->head[0].iov_base + offset without
checking that offset lies in head[0]. Its later memmove is guarded,
but the token header read is not.

An svcrdma RDMA_MSG call with a Read chunk positioned after the
credential and before the privacy body ends head[0] at the chunk
position while the stream position keeps counting. The header
through the credential stays in head[0], so the MIC check passes. A
long verifier then puts the token header up to 412 octets past the
end of head[0]. Only a nonconforming Requester places a Read chunk
there, but the read happens before any check rejects it.

Commit 42140718ea26 ("SUNRPC: Convert unwrap_priv_data() to use
xdr_stream") introduced the non-zero offset. Before it,
unwrap_priv_data() called gss_unwrap() with offset 0, so the token
header was read at the head base.

Fail the unwrap unless the token header lies in head[0]. No call that
succeeds today is rejected, because gss_krb5_unwrap_v2() already
fails an unwrap whose token header is not in head[0].

Fixes: 42140718ea26 ("SUNRPC: Convert unwrap_priv_data() to use xdr_stream")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 9358af4c8824..9fe24a79c54c 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -957,6 +957,9 @@ svcauth_gss_unwrap_priv(struct svc_rqst *rqstp, u32 seq, struct gss_ctx *ctx)
 	if (len <= GSS_KRB5_TOK_HDR_LEN)
 		goto unwrap_failed;
 	offset = xdr_stream_pos(xdr);
+	/* gss_unwrap() reads the token header at head[0].iov_base + offset. */
+	if (offset + GSS_KRB5_TOK_HDR_LEN > buf->head[0].iov_len)
+		goto unwrap_failed;
 
 	maj_stat = gss_unwrap(ctx, offset, offset + len, buf);
 	if (maj_stat != GSS_S_COMPLETE)

-- 
2.56.0

