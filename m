Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935633;
	b=05QKzWBYBe3th5nGj+u5L64GlX5EPL4nuZJy8F6b5vyG0A527Xvooz6ewW2IhBpecuS1
	 bfme8AsNWKOXUExqxzZNhBKLZkcYG66vF83XA3q1YvgtfbwfCJmydiEq8IOsbKZnLPrHA
	 4S3utcC0Yl1OtQE2W4FboESJMzCc1HXvpswSolEWJcFOCMQQvBJ1oMVr0qVphlbJBlpaw
	 lnn/QNq+evQrp2koOmuMPpy7wloXaD1S9Myvp+7nabHC2Zfg+KQTi69SqAtTu6p6iding
	 Pht5tbBRmvSjicW7XoS9QqCkTNUgRwrf4bznTtbtUeQdxQcs9p6ji6jGcDlxpCj7LVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
	b=yFAHijlmJie81EDom7Y6iVWMvaMetwKcDcMsMan4Km+4zeUrVoJWG0f1dWQgVS+V5BlE
	 T7A4s2CSCHxIouxnTm30tGSVs79Bzsylbel9CEhOR37HMv1uzCPf3JPPBJJHZw3EqehXR
	 z4DkoyGTwUCyxDSH6+3uUSYG30GnZCBAHMlNyhdozsEVBrQtKX38fAxb0wNVn+F2r2wtK
	 LKsmHfv6bLMOpcBzBvgcMxnyMWLdj2mqxUHQYA5cpHzD5DsOfisKEKPiZPXtUO3P4HwSM
	 tqa+pkdJEcfhN1kOs5ha+VrMiJRZeAs2Y1Z/8GEbW2834Iwy4PHmG8mK0PoQr9Bw3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+EU0kWg;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3620A606A333
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 10:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3620A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+EU0kWg
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso662201a12.2
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 02:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935631; x=1798540431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
        b=l+EU0kWg82lh5PuIWiHpu+0nLXJurH/w0mK+JhJd58tYFhYDVpQjywEahs5J2seBy4
         6Qg9AIoKwHgmC9phYSEpkbK+EL1jjvN7bU2Dl3wnVDuc6vI4biTWTHR3Cr5Di8mKwqNz
         wZFoV3rBgp4TBAdfYHEKJU9xX2KcMgZU36ovmE7iySfgdlqO2jwaHuCuuf8W8UcL/KJR
         VCwkkHIy96kvpktHUKBPKfcDGyjywnQmExmUK7lcpWZISihb0WYvAyXbWWGgh3UvNBqv
         fr4tVn+7XhInDPjquftucM1ZIkbPsHfxFjaTUejsCvdju9Oy7Dqfyu+Ua5msE/xqgnVp
         A2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935631; x=1798540431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
        b=sn53u18Q0YRpTUnsfSGCNa5YFMQes0wQON5Iw7A3VrTIjF54Ka6Bad61fPrzvwe+L+
         s5eE6Hw4Kdjk+byKtWpx9uvLTO0PKnS7BQRrqXnPOwcwHzx7TE70gtSgrsYe0cBhkAJw
         iMTAn0ih+k2OdwsU6z/6qE3TaVkjAzwgJxG/vQFkis0ShTWAH78WFtSFp3ygOdNtFstp
         JqYXum51EfOxET5ZUv5E8gWXm5v/8g4jHw+6R4KDKYQcCVH0HHmZcn34ZLqLX5ykPIik
         hE5rmqeac1j0Cmiyzr8VDvCM5gK8izFGMpvQj4MwmM6TPwtY1Uybjm2V67m8qodI3sNh
         sVLA==
X-Forwarded-Encrypted: i=1; AL+hErH2s2lUviprQByJoIqNp+5kyskablQlleOQuhcjeQaZQ5tg/f4SuiNXu222vSnlds2U2lyhaZwA9KU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0ul9UA1FPpG39xhF9mrP35b/GmJD3qeX61b6mjldVovsDiMfh
	h2DIW5VBxbvv2fH99lvRT9LDXsZi+C4s8nAHIgH7POJYEOrqAQKYyhDy2VzsDiDs
X-Gm-Gg: AZFdTZfuAK/qhd+KbQcFO7hq4+MqBRLi+ClvosuJRhCS0/TRuM22t/3mb7oXy8Jjimr
	7LT0No1vX2ySt63MAFmHSxOQPkXxn/jPyNaXBqnaThIVFDi+IDAUicyA3p7f4MXCSgx628OCvLv
	qCJNz/2zKAkMbI52V+rXXrrwIkMt3d1DWHZ9WiLupFI3XMUStorgTfrwWB0TFA3URs24+BboQdT
	0MyqKliDDJMonwX8fW/dtRdknKaeg1JxxRhLOVTIUl6/ZG4vNxeOuBu9Wmm/A+OvzYCEYN0thSq
	qoNgX5Py7uSpy9aKAVGpJ5jhdabJYJekI7+Cfmv8SsxSdwJWjf9Y12XkrLg1qnZE90G46sQpNzU
	SKZ0ihZyiCNYYH5RRufPR/wUIu8zFgsAcZA6Hy+JkDtbRcfA67iTnlfE8ERiWomaU/H4OXP8ppA
	UJFvPq7vloEyv+59zS0cvQUD+Kq8mn6Xg7hpaOM0AJHpzbseXHD3CUf+GKBF4ROnOpwjpAu6nwA
	55EkAxpwkqn9E22duol/fhwjJO/163GB122uCLEiKUsSxRm9QARaxBwWfJXzQH7d9R5AB94nVxs
	Smh/4V1DvD9pHcs+Ulq/epy5shHlOZmnyeDDPuLlBe2XRJ+xosDV0WEK8Cmt6g==
X-Received: by 2002:a05:6402:1e88:b0:6d1:98ef:50f0 with SMTP id 4fb4d7f45d1cf-6d300d11283mr856706a12.36.1797935631286;
        Tue, 22 Dec 2026 02:33:51 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:33:50 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] pNFS: Bound GETDEVICEINFO page stream to received payload length
Date: Tue, 22 Dec 2026 18:33:19 +0800
Message-ID: <20261222103322.8260-2-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222103322.8260-1-coderzeng@gmail.com>
References: <20261222103322.8260-1-coderzeng@gmail.com>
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

nfs4_get_device_info() allocates max_pages unzeroed pages with
alloc_page() and sets pdev->pglen to max_resp_sz so
nfs4_xdr_enc_getdeviceinfo() can set up the RPC reply buffer. On reply,
decode_getdeviceinfo() records the wire length of da_addr_body in
pdev->mincount and checks it with xdr_read_pages(), while pdev->pglen
remains equal to max_resp_sz.

The blocklayout, filelayout, and flexfilelayout ->alloc_deviceid_node()
callbacks all pass pdev->pglen to xdr_init_decode_pages(). Because
xdr_stream_remaining() then measures against the full receive buffer
rather than da_addr_body, a truncated GETDEVICEINFO reply lets the
layout decoders read past the received XDR payload into uninitialized
page data.

Set pdev->pglen = pdev->mincount after nfs4_proc_getdeviceinfo()
succeeds, once any RPC retries have finished.

Fixes: 661373b13d04 ("pnfs: factor GETDEVICEINFO implementations")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- None.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-1-coderzeng@gmail.com/

Tested on 7.4.0-rc6 in QEMU over wire OP_GETDEVICEINFO across
flexfilelayout (56B), filelayout (44B), and blocklayout (36B SCSI
volume). Valid replies saw pdev->pglen == pdev->mincount instead of
266240 and decoded normally. Truncated 4-byte replies on all three
drivers and an unaligned 5-byte reply on flexfilelayout (with non-zero
trailing bytes in pdev->pages[0]) read past mincount before this patch
and returned NULL after.

 fs/nfs/pnfs_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/pnfs_dev.c b/fs/nfs/pnfs_dev.c
index e81439779..6515a831f 100644
--- a/fs/nfs/pnfs_dev.c
+++ b/fs/nfs/pnfs_dev.c
@@ -148,6 +148,7 @@ nfs4_get_device_info(struct nfs_server *server,
 	 * Found new device, need to decode it and then add it to the
 	 * list of known devices for this mountpoint.
 	 */
+	pdev->pglen = pdev->mincount;
 	d = server->pnfs_curr_ld->alloc_deviceid_node(server, pdev,
 			gfp_flags);
 	if (d && pdev->nocache)
-- 
2.43.0

