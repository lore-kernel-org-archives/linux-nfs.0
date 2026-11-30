Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076073;
	b=QbBIMMCVX10MD2NjArchyvEoSiyZQOTB8Gk+shxXT31VrHEhxsVvFv5E6YEXQfZdyTHP
	 F5FoVu0sA5DKvdebZXXSfmVN+170aaTqHZvSILRgywIHYa1W9STMwW+WOzuEoeDlY5zbC
	 R3iE3jV8+1Exx+t1sfkmBTmN5+ortb89PRtxGC98leckxI9BFaAsrBL9c8dkTpvT3ubpc
	 xTU12I2yeHt177xr9onYmrM7hGGHoLwpvLyPDOGLPP7zZ8kj6ksBJTqD9JN7+o61uWZzZ
	 LiyNX7Pq9ljkc2Ep8s2tRFa77XrjEW7qLbZLTKFUvAgyKC2EzQUWfJCrspWo/h5gw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MUBfOeJNRGLpUyMWRL1T+MwyW9IQHFm33NbWCTAOlAU=;
	b=iJxe0BmvEdqlJHSSq+4lTI1BqUGnc0FLpL7ntO35ubjLNa9wgDd1TwuONJ7bmuhTcXFF
	 rsTCp6xgv7k0CMDaIeHxFFIq8i8e8S2VuGyQ9J1TZ20EHv2wM9fA5+CgHkqTP8XesTugN
	 /aBuC2aieEQ5cvlty8ZL2VZapR4bF9l+u56gGaQGlWDlYK4u5cGup3HfFndTSQ7WDWTvr
	 j3i4Znh+grYAlTtlcvsdkKscfPfbF2qIDSbF4cbI3hoeRMmSoMoCmGEdGhX5ICwB5LPiQ
	 ynW8ffKHoOnuVs1C0uHstTf6bi+an/YJMR9MGCGcDZ5Gr7KLMrRftNLyaMVsaiL9FGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/ZzLtV2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB48606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/ZzLtV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C90AE1F00931;
	Mon, 30 Nov 2026 22:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076073;
	bh=MUBfOeJNRGLpUyMWRL1T+MwyW9IQHFm33NbWCTAOlAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=F/ZzLtV22SG64T4Ic7nBvNts4BpIPrQoy+TXPjBSc0b27m9yAVUyWN44HnHCg5pGx
	 lBBTyrJEsh8ImQK7qxLxVtThZcUqJktps/By+7BnxnzAOhHu2HmsR8d1gK+U6PAWzI
	 zBiuok49890V3bz8G0z83IOJWcaCy8ZUPi/3DpihfBa3dl70yVSFjX++7GBsqJnlV9
	 ikFAtbAHgfrlri9d/HiXE7m24IgTJF1UAhqePpAgV5/7B7QbqbWps+SYh70bc/uZq9
	 w7cmjPvjpV7FNiSsBd574Rnt8Za2paCt4tDiyltldVQDWIQN8hMnlbXfJ/A2FHrhSw
	 Q+qA/oufQn2Fg==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 17:00:58 -0500
Subject: [PATCH 5/7] xdrgen: Document that xdrgen discards % lines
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
Message-Id: <20261130-xdrgen-passthru-v1-5-eb16e76fd3ee@kernel.org>
References: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
In-Reply-To: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1650; i=cel@kernel.org;
 h=from:subject:message-id; bh=dzmnE/hX/w0p3SDZbK/FpNirfg06j7ez5BJ0kYdB8II=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIiW+pN0rC0/ZdCkZvAZAEUD6rx7Hk0yP61U
 X43xtuNG0iJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yIgAKCRAzarMzb2Z/
 l0f+EACdR+zvIKRtanHdIwAf56n0+uJDjz8MgxQx6qrjOpvlzzsXWc7F9JDS5jT/XgMz6JXC1dC
 Mt1IjR5+UPcVRiAwvThiS6NwbIo7FQwTB+9cvJyYZkU63y6KzCswIpgLRuM2yHJSeqTHZujfUhv
 op9z62rImW/BoBewcb8Xli9BPbLK6Q2tZrphxbcEI2OjALqE+QuQ0rWc2ZnHzUxKPrqq09C7/s4
 ZpXsTvloz0147yAbV0lo4bruc+B9i0ovMH7ln2M8qa2VChqr3rWUAyi6bntA+jLHtH7Gq5dn9nm
 9weoM9btSOeWx2BTvajQRyTt/u62P9jfXuZV06aXKpMm45Bo0AOvBojgcBAr3IbYUMfLfjBk8Ya
 jWwuVaoVRkMpVCFkTm0z/pXLTOKAB/4KjcfwPT7GxNosT/eMsxhzyBL4ATsIWtMPGCkQWJXjABn
 aQgt9e5xNFeKtx9JcEQhB6CeZiZuhjuGpPc3EMF3c81rKnRrO0XAORbiovecZDa543gODnN+EjP
 bxRrprKHrmPahG7ApJbu2ORQTp8NOtFPuRngeb7vRv/3yTbs2nqg08y15WBrND8qjRqw8Xz9Nru
 5rj/x1fwYHId1aQswnVXwEH5/UfSw5vKJBTiBdlphEmEpWQ9nTrOsTzNX9wuPXcgI7fqf3oPNyO
 6DVytweuhSLR52Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The README does not mention % lines, so nothing in the tree explains
that xdrgen accepts them and then discards their text. A .x author
who knows rpcgen expects the text in the generated code, and expects
a %typedef to make a type name usable. xdrgen reports that type as
undefined.

Add a section that covers both points and the one place xdrgen is
more lenient than rpcgen about where the % can sit.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 tools/net/sunrpc/xdrgen/README | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/tools/net/sunrpc/xdrgen/README b/tools/net/sunrpc/xdrgen/README
index 240d496c6a1e..9f831b447a59 100644
--- a/tools/net/sunrpc/xdrgen/README
+++ b/tools/net/sunrpc/xdrgen/README
@@ -143,6 +143,23 @@ a compiler that can optimize in a number of ways, including:
 And so on.
 
 
+Pass-through lines
+------------------
+
+rpcgen copies the text of a line that starts with "%" to its output
+without the "%". This is not part of the XDR language. Neither RFC
+4506 nor any other XDR RFC defines it. .x files written for rpcgen
+contain "%" lines, including the XDR extracted from NFS RFCs, so
+xdrgen accepts them. Such a file can still need other changes before
+xdrgen parses the file.
+
+xdrgen discards a "%" and the rest of its line, as xdrgen discards a
+C comment. The text is C source meant for a user space build, and
+xdrgen does not parse it. A type that only a "%typedef" line names is
+undefined to xdrgen. Define the type in XDR instead.
+
+Unlike rpcgen, xdrgen does not require the "%" to be in column 0.
+
 Pragmas
 -------
 

-- 
2.56.0

