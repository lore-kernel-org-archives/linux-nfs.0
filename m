Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199083;
	b=2y4KoN0N4XIOXadRMD+R7vG4lSk5sZpn55Okbkzfa6byTQFfZkEFRj3P/hs0Mk9tD7pW
	 iV8V2E0ONaoNiNbMVrO9916gaxixDIKQL67uCkfm2OZrza2MyYN/WmcCdBVm3PpMw54WC
	 YxMonOPXkoqoN9OsUS8q/6KIl/tUVSUVZj40zCIr8PUp8d7JoIKOuORznQhGTkBJ5eg/r
	 un2orTgOS5fgivR4Xd56vZFzUPbIIgBnqtfpnZOQtqWrJ+A4lGGBaNo35sHwwduRfa7kd
	 qsUtmrUXv/dUmBo+7/5xTATePWxcejDy4jK+XoH80n9rVEQIAbmF5vmUV74gL6Od1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ELPKdY361ikwuCw19WrLzuxqwSB9A09Wwlq/cT9OvD4=;
	b=laxSiKAVGFmystp+exRfm4n451rdmycNvf9+RIV/JAwo+bnjoSQsYhPxBDv1Sg1/az9+
	 3gyxadoqehrKaXMGrR86plm9DbwQYSlgAcpW06zcApYjs8/1dQvJ2uAV5LR4rABvQSmxi
	 4h8OIeHeMQyj5Et0mLcyz12JrkFwOpwYkcSpUgIe9wR17a4nKz0qzOORbqpLMjnlKFxsO
	 D13qNZLdzHg7XwNBNm/jXuPiDKsmcZVbF8uKENlH5LlM9MyIQagj3GE2JdSpUUsxb6ApB
	 9F6IKC611slWbKLtcS6J07KeraBw5VsuGgRalOnZLaPNPsf9njBbfRLw+4hePbCYvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRGsowyC;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7289E606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 08:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7289E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRGsowyC
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15dd124bbe7so2561267c88.1
        for <linux-nfs@vger.kernel.org>; Wed, 02 Dec 2026 00:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199082; x=1796803882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELPKdY361ikwuCw19WrLzuxqwSB9A09Wwlq/cT9OvD4=;
        b=DRGsowyCclUAfP5esaZwFP1rUiOUGwIFKEGtHkwyPbPOh4/i56s1Q8Yi+5/24gAvyS
         +KiHBI+8dYKvY53FGKeCf8eiNr0uKLpEzR0XATfv3yDV9EXaplKOWpsno/cc/3UmXszo
         aQieWUqvf7rVGIa2bOH45MIeCm2u22jL07zsujZCM33EBclHtK1TOfs0i8w15pdF5PXu
         l5xNo8nJFfA9OKa+Z1SmZommWEM4gmMtUVZc7a+cQobRbxRah3uS+39i+cpxIeMyXIcI
         LSlysJkuMSNVpKixb4spCUxKV2QImlWrn1iJV0grDRvPI25lpAJGMr3K0yfJwQqIiQWK
         WuSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199082; x=1796803882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELPKdY361ikwuCw19WrLzuxqwSB9A09Wwlq/cT9OvD4=;
        b=Ckk+fEsHKkwxktAB6Gzt6sSGgbMH0NwhhO4ex+fxELfskIB++a4YJVOaioJQ3mKuW9
         WyzTXFaJ+AaRLEWxEMLq1icdp78ffnKEjhFHDeury82oprZq7x3XAdHU7lvRNaD11Xuz
         oxyjYlMtvPgwodT2/gFDLfIKLFZUXiUb+UQa9q2XeJkTz4sV1CXGQA7kY2x/TqOSwdFk
         L+cHLAYklx0V4MVs/PPBE8uQDprfrVstglfhtex3axUvR9i8rGp27U57GO6i6VYtxc0m
         +9ralA816qvjEwoZ4azqztuCiVb09Qa/P5XkMZvc510ONFNffuPrWjTccmVBJZ24Ky+t
         6ryg==
X-Forwarded-Encrypted: i=1; AL+hErFAAyHwf1B77dwO++JoemEekgKQMXgPs1q1CZ9zY7vokHZ57Wcp5bNRo40WeNrepyraRqVJmc3i/q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rcYW8zn75+oSjW8YD+m7X8wSL+MCGzOsgy+qNRdQ7twfDRxET
	weDE3+MRMckRT5DW3msD/UjQpR8y9po7LFnu4pa/R6CYZH/7GS4yWM0a
X-Gm-Gg: AZFdTZfdb9MhBReVzVPgVl5Iz0Xlm6Wcv25IGz8tpclO9xF0sFtJi6oV2lFzHAWbSGf
	J8QNDBoHEf6jRYQ9IHhC3xHqdDCrXzPfj+r1s3u6LgaealhH54pw6CAvepCWlKTp9Eh93C0BgQZ
	lBpYSt5T+l4vPlETpg87IzicfHeTyfp+QS8lgqY5bUVjZ/FKIBoY/ULvxPtwQt8lXGsiakv99AH
	h1SwEpAU/tkrrLRg9Ytk+TF9QSMmZuQ47oiZgr0Y3B8Vrnf0yj63haw5NXSURiBc21l7IujyY1a
	Jyafm3w76zKQDye2nt5WvrtDfQRDc+xTqQOHnO/7PEUBTDO7mubbSWT+xfzychnZ1WMQaQMuFeD
	lz9mK2rAv1NkkJnc8GOAO68QCknYKXjPOo064YrK3lTF5Vv4IpGVmCne+OXKyP8P7G8w3uKCQLL
	jwtQAN1lLWdUuhsRGfXCdalxpoikaFZL1ATRqrUj2oaRV0CIsyBkAdVmQUdNWeNGwwTkZI4g63h
	svJeFlVrEkOnyjLePxb+xcjL/m9G0YDMHuXaVJcdaMsA2oDT5fc0BnQEw6IYQ8S3duHEynlAksT
	j9179WfBo7arEBP9CN2JKakBwusXb0a1suxXXYgIvy5Ijh6yYoBW
X-Received: by 2002:a05:701a:c972:b0:195:c6c2:c6b with SMTP id a92af1059eb24-1b556916d9amr38885702c88.35.1796199082331;
        Wed, 02 Dec 2026 00:11:22 -0800 (PST)
Received: from localhost.localdomain ([123.215.20.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm91202051c88.12.2026.12.02.00.11.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:11:21 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] SUNRPC: preserve the XDR encode limit after truncation
Date: Wed,  2 Dec 2026 17:10:44 +0900
Message-ID: <20261202081044.97354-1-dwdnlzj@gmail.com>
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

xdr_restrict_buflen() limits a session reply to its negotiated cached
response size. When xdr_truncate_encode() moves the encoder back into
the reply pages, it resets xdr->end to the end of the physical page.
A following xdr_reserve_space() can then extend the reply beyond
buf->buflen without taking the path that checks that limit.

An NFSv4.1 COMPOUND can leave READ data in the reply pages, truncate a
partial READDIR entry, and then encode a LOCKT denial containing a large
lock owner. The denied result does not pass the successful-result size
check. nfsd4_store_cache_entry() consequently copies the overlong reply
into a slot sized for the negotiated cache limit.

An instrumented unpatched 7.4-rc4 kernel measured a 3,012-byte cache
copy starting 77 bytes into a 2,048-byte slot, crossing the allocation
by 1,041 bytes.
A separate uninstrumented run faulted while handling the request.

Reapply buf->buflen after truncating into a page.

On nfsd-testing 86df59b69d8f, an x86-64 kernel was built with GCC 13.3,
CONFIG_WERROR=y, Generic KASAN, and lockdep. The existing SunRPC XDR KUnit
tests passed. The reproducer returned NFS4ERR_REP_TOO_BIG_TO_CACHE in
a 2,036-byte reply for a 2,048-byte cache limit, and replay matched.
A shorter READ control still returned NFS4ERR_DENIED with the full
1,024-byte lock owner, and its replay matched. No KASAN, Oops, or panic
was observed.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 3e19ce762b53 ("rpc: xdr_truncate_encode")
Fixes: 47ee52986472 ("nfsd4: adjust buflen to session channel limit")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 net/sunrpc/xdr.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/xdr.c b/net/sunrpc/xdr.c
index 3b66a09629..557b87bd9a 100644
--- a/net/sunrpc/xdr.c
+++ b/net/sunrpc/xdr.c
@@ -1381,10 +1381,9 @@ EXPORT_SYMBOL_GPL(xdr_reserve_space_vec);
  * and xdr->p points at offset len from the start of the buffer, and
  * head, tail, and page lengths are adjusted to correspond.
  *
- * If this means moving xdr->p to a different buffer, we assume that
- * the end pointer should be set to the end of the current page,
- * except in the case of the head buffer when we assume the head
- * buffer's current length represents the end of the available buffer.
+ * If this means moving xdr->p to a page, the end pointer is bounded by
+ * both the end of that page and buf->buflen. In the head buffer, the
+ * head buffer's current length is the end of the available buffer.
  *
  * This is *not* safe to use on a buffer that already has inlined page
  * cache pages (as in a zero-copy server read reply), except for the
@@ -1427,6 +1426,8 @@ void xdr_truncate_encode(struct xdr_stream *xdr, size_t len)
 		xdr->p = page_address(*xdr->page_ptr);
 		xdr->end = (void *)xdr->p + PAGE_SIZE;
 		xdr->p = (void *)xdr->p + (new % PAGE_SIZE);
+		/* Preserve any restriction on the encoded reply length. */
+		xdr_restrict_buflen(xdr, buf->buflen);
 		WARN_ON_ONCE(xdr->iov);
 		return;
 	}

base-commit: 86df59b69d8fbacb9ba5aae22291d472f02b15a0
-- 
2.50.1 (Apple Git-155)

