Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217696;
	b=kwgs/71Rp7F13utiY5dd85tKmFQfyWF16N1tkSe+gANlb4F+7bEEMMNHGtffPxes5ZNp
	 494oDJGufeiXoBEiJzxxaxPlmy1Kbg2lpBncS/2vE/d2mVDNRM7ZNaHPRcTmJHf8PnkgB
	 31ArMJ6K5HH9FQRSN16lq6RYGjAx4Fx/Jw+A45sMIbfaoEscB7Nt6UCyYiI5K1CERFCUS
	 pxv7jbb0T9zMmV3VvkQywJDjBrbeCUYbThC+oWQrRUsRLAhcscqtxO1yzlpgXqafqtkJl
	 4ThP98xIBHuam2+Tz5lqWIMIINz9tYMGj4RK+BcaihIGjwQHPVpw9dLZLTOErkUpl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WwAYvrHzEwBVAy81NmbGHxmFK6TiTOJ/Mnk2WlH/QZ4=;
	b=McgK7OWeqJanjNON0rSlz61LioUa33h9TkfroIuBNUxWek7Ksf4UEttVtFNkCG7Ah/XU
	 pf21KOA4WjUhk64WxUgpm3raU0I794Oftd6+gTZXFUwugfXFzoJcFw1QHo4Yx319PPM2X
	 iXtXVeNoeJD9dZbH8rb16mG7iBFixYeZWSkboTbWopkTUs+gs7+Qr9sZVzg7UPEokyiW6
	 xwLCN90bo+zNsxPfN+MZlmlAHbnNIHm00PVRhfkuYM+jZGmHyYNb/PXJnU0iguq/gsnMa
	 oDypbxxB6j0GA35b5ZPq9Vli5zT5C3soewutWmPv2EhSm3ptAv2Ysj2ZjBqew9lE+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBmQqziT;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98662606A322
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 13:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98662606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBmQqziT
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b563e32936so8592876c88.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 05:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217695; x=1796822495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WwAYvrHzEwBVAy81NmbGHxmFK6TiTOJ/Mnk2WlH/QZ4=;
        b=mBmQqziTV5+YnLP5g9pcQZ5APJtXcjhWADGqR7qqbjf7sfpHCgJhHVWWLaF3W/BEbr
         jP18ltOGv9kE5wG+rP1/pZhttLooLtbmiC3apAPoMixOKnGIAesT7zk3WC3ivSo8JYAJ
         XB/bb4jeiPMV6WRwCIcbxDpHMVKqsu4SXwPqLNubAYb6tcvUFZsIjgV2a5nG+J7lUMqN
         l5CFvKXTRApTeXing87oxVjd4RUXqjDP38298OZ9Dkg8UbStmG+qf4OacXvzjQCXPKst
         /3iUlW4UulF/4ypYpPKm9++c3DVT0uwNEh0E/8zRsUU83fkm1iveBfmFw6dLzswulduh
         91Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217695; x=1796822495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwAYvrHzEwBVAy81NmbGHxmFK6TiTOJ/Mnk2WlH/QZ4=;
        b=XQBdsNN8wIt5k2Y6bpvyMDOUXXNkfDJjTjNelIdDMU1lRUyT1oElC/ElKe4I72WwA6
         oIl0Xb+8VyD8JudA9tbGLvEBHMzFFDRod+5Zkv6Wl6S5pLBI21ZwBfFFd/xNU8kplbZr
         GUf0raE3iJXO1BYWiFm5Zmx2Vwe6x7iJ9G4rq/iIzhZAJNM109itnZbM/hGbjVyui+6Q
         tqk674A1en/dPqHO2Lw0Hem8OKwszeib4oAaxE45DvrJ9I0b6hUcgryp8El74g3rBvxW
         LInwlSVW/nqIRRRzsZp2E6OVwB6EV+s6iWeGXPz79aMYtIGxNOV6Vfr/TsFM0NXLXD1o
         wZzg==
X-Forwarded-Encrypted: i=1; AL+hErE+ytEYLpStQQsUzUYBd3UjPgNbYTFaZskWe4hl6Cx5ULC9wsUvLjN0XovPB7cwncyiMs77MYFXZ0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z855qwP/QlSnD1laTtA9QS+ZtEzVtQ6a9QlEZaqGgv8OWOFny+z
	rMGx1LxLFE5A0sbx2UDZH2l+nfyVrlAbly8ZYDZW7hKomxmPXPnCDf0T
X-Gm-Gg: AZFdTZfd2XzUrJwNbrH0B0FtkzDGUcL1vbhdRkzz64xretcPWWM1KiV3kfG5ocTHTaI
	1Gc+SmJ303TMW+skFdUq9INJyXWsN71ogFlLQX9NjnHE7rWs3O72BAttejk0mk04LidY2DPnE+4
	9xC3twBrN6uTPVpAU85KzIsnneOwWjJcsXuH2PU/QImB3AGNyOs65070iWmoL+3wSA5qYEG19Gb
	luft2rZSmQUsZeENJUrGKB473LKDUTzQA+os9FEpbWigpiJpN/PxRuU29Z8FxdpJHv2nA27r2vC
	tMBdivObfN2WPzagEpjwcWz4AbjKEt6gOJs++YZjTZ8T6/AtyF58JKfEoqusSefIsE07lrdV2c0
	8u5CpB7Vnet4OONgY5NnZ+iutA3/xPn7v47Iy5EDDL6GpGeRhw3VbX2hsBpIe/c+u9xdw9fS5j5
	a4NYP4q75z/GaKwFQ3NsqXDNUtBDlD5+qNSuZcKmAMKprhEVA/sp3G4IlP8IlKbIOnqg9iREcZs
	CNJxsRiovoOCg6gxLtPYNyr6axk9rHzcm6FWYC19BB0mOc6Oxf6EjPtCiBYfzEmlT1AmtlDYwqG
	tMocnH3+TYSKJariMT6OMigUu53F
X-Received: by 2002:a05:701b:450d:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b558384c12mr36288307c88.33.1796217694381;
        Wed, 02 Dec 2026 05:21:34 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm87145227c88.0.2026.12.02.05.21.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 05:21:33 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com
Subject: [PATCH 1/2] SUNRPC: reject oversized legacy GSS init keys
Date: Wed,  2 Dec 2026 22:21:13 +0900
Message-ID: <20261202132114.31702-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rsi_request() encodes the context handle and input token as two hex
fields in a single PAGE_SIZE upcall buffer. A key that exceeds the
buffer cannot be delivered to the userspace GSS helper, but
svcauth_gss_legacy_init() first copies the token and rsi_lookup()
retains it in the cache. Distinct oversized keys can thus leave
unserviceable cache entries and consume memory.

Check the encoded key length before allocating the input token. Account
for both "\\x" prefixes and field separators, while accepting an
exact-fit upcall.

On a 4 KiB arm64 QEMU kernel, the legacy channel accepted exact-fit
4096-byte upcalls for INIT and CONTINUE_INIT. In both cases, a key one
byte over the limit was rejected before rsi_alloc() and did not reach
the channel. No KASAN, lockdep, Oops, or panic report occurred.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index a7e6edbbc42c..ce84a58bb22b 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -95,6 +95,8 @@ static int netobj_equal(struct xdr_netobj *a, struct xdr_netobj *b)
 
 #define	RSI_HASHBITS	6
 #define	RSI_HASHMAX	(1<<RSI_HASHBITS)
+/* Two "\\x" prefixes and two trailing separators. */
+#define	RSI_UPCALL_KEY_OVERHEAD	6
 
 struct rsi {
 	struct cache_head	h;
@@ -107,6 +109,14 @@ struct rsi {
 static struct rsi *rsi_update(struct cache_detail *cd, struct rsi *new, struct rsi *old);
 static struct rsi *rsi_lookup(struct cache_detail *cd, struct rsi *item);
 
+static bool rsi_key_too_large(unsigned int handle_len,
+			      unsigned int token_len)
+{
+	unsigned int max_len = (PAGE_SIZE - RSI_UPCALL_KEY_OVERHEAD) / 2;
+
+	return handle_len > max_len || token_len > max_len - handle_len;
+}
+
 static void rsi_free(struct rsi *rsii)
 {
 	kfree(rsii->in_handle.data);
@@ -1177,6 +1187,10 @@ svcauth_gss_legacy_init(struct svc_rqst *rqstp,
 		kfree(rsikey.in_handle.data);
 		return SVC_DENIED;
 	}
+	if (rsi_key_too_large(rsikey.in_handle.len, len)) {
+		kfree(rsikey.in_handle.data);
+		return SVC_DENIED;
+	}
 	p = xdr_inline_decode(xdr, len);
 	if (!p) {
 		kfree(rsikey.in_handle.data);

base-commit: 86df59b69d8fbacb9ba5aae22291d472f02b15a0
-- 
2.50.1 (Apple Git-155)

