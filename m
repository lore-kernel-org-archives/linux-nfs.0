Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244873;
	b=syD1Cdu18cPmFhqCvMwGVgD2A+TF2/I1jZS2wKHI/hq97p6At+8VTUZL+Or8ZUbAmJbA
	 NbMKIbkoz3cf6EYwphbvjigMV21JKfjHLC9dP3+H9p4+m7JokmULxcaVYct5HCHrvJq3N
	 27Uc56n6vxsnx69wrIVbSYafiFMBjNRQwxN0+DUIqPTDLB3sIENpYQUO4sSE6DHJACbFo
	 JsJ7k+HWze/8IAgR3s0oT6nvVmvYeghoGF4qGcKC2VQGWmxiSR8jmlMBdgVNP6+dCYp4Q
	 E3Osv6KfloWeXB45TYrgXukcr5Bbi4I4OPkoatmrC3n10zN1qLusDONppbGtM5cVppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
	b=gDrqirbKa1DmnR8o8q0hUpMZ0gYwU/riinB7H0MNqEBEW9iUUieWlpochxj3gb5O3+b0
	 wR7z6uGR8HTOFbkE9E8aNwoCLiAub4Httt73T8TptRbAQhPBim1yCXXGTh0P0VZOIBnGI
	 nQfddl1pRLjba9V70IDc5MZGN6EO7CLqIl2sJ6cTEkh2vwH41qaqA6QAUnC4bb5yAHfTm
	 IRMmGQF+5+2FXFUmfTszYo7PGj2PgsWIXWIq2IVDJUEBeP0O7Edki/lebolyUhhNKrFSb
	 KUsoN4qVWfBxCudqypzm/J3+9WtTqm1nutPKFWywDApCHzqJRWsI1i1ZYNinTEtEJkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndiLnPe+;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32812606A32D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32812606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndiLnPe+
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55e785b41fso359854266b.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244871; x=1797849671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
        b=ndiLnPe+9C/aOjmPYrKm1htBr9yaqgmyzsflEXzZihGzg3JPKwQhqpuPtQas7TfCn1
         gk52mYX28ycls1LBuy6r1O5Px+Ms1ZM7wlAzDrbQ6ZJePHRUDuYhu4LQSHgXZb/aRDkQ
         mxgxD5WKQQLsej26UbN6y2Yh5s3HuyrLsUZ1npMU8xX+2ObMoW4N/M8Ri1k96lxtxewL
         kJDTyd0+wlOF/27S2NKrIAhfXoK2DqCphK0+5K6HwPAfL8c7Zy0uG/3I11Hml7wbt7rx
         TbD+eiSFKxvvp9CdkEJB9PL+bzIzeCSQ6PuUNsGY4AdEAHetIn+5lwC3oTwTL8rujWDQ
         /Xug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244871; x=1797849671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
        b=qrWJ9Kqm94kR+1QQctW53UD/QO7kmB/3r8968MsZkQUEadDvB0eyI3HK7SeucSoV/h
         SlJixv8H3kjV8yyBLZu1ELqsaO0kRCQUoqlQRO6HRexsrPAuBRHu103JMrJ1TJTbKt9R
         IajXDcXWGhN/xUMHl0czOfesZ1pPxHXOoJwM3NM2n2Yv2IvrV1OFTz2JQxzZIcjMwpR3
         6c8D+/whTRuZ/Uu/agoKB+El4RJJhFETFokRn7j/7aklnMIVaAsCYDjcGJY6dhy4koRr
         qLZXzP0WEXjA0Xbnlf1VQ2ZadmU5wCKFiBDZI2SuVAC25BVm3zi7FRUHgnqdEaALd8Gf
         IIuQ==
X-Forwarded-Encrypted: i=1; AL+hErHRd8NpzSn8CyKrVGUzQl7D1hZxZNxhxVfjKeZXdz2evAFl34LhjEoO6Wb2rGyBHwCOPdiQSs0MZmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO/ya+uSAAibOLLkN5iceEkw2ciHDExLUiCDQO+TAVvfTEPuew
	MtOj3qqBrE0tTMnOnYPKYrVV0eTWmb53KDS5pGG6+mMj/dnsr7t/HDcm
X-Gm-Gg: AZFdTZdtSUgrUCxrXdczrhXjj1x2nblZD+1DxuiKjyVBqhRq745WjC/57PKV59OBR75
	5W+VgVcDiZr9IwvloK4BnCiiKTtswGea9MHmvQUSMrGzA7D1m841xzrm7GGIzDQ0bkIgxIbMbT4
	TvTQB7Kx8byEICQGlSRM+BDeAOui9kTbbg85nXg6ojb/BZAxJdEsX3uVFc1YE3lIslSqcH+/ECR
	Nh0RFtZCxey0nvSLwm45tHySghnn+iixEhvxVccSa5A4jYoqPZWFjbFc6lcQg3Nvh6g+qai98x3
	ldH5O2TuTTnhO5le76ajiDlgaCDVmHN4dav0PYe7kjBbBWloK10OsS88ebcBLa+5afm7vSNYxHs
	fg0TsAnB8AMML1HtxV9oKICbB2UifjBi1GsaN90HazVaAFqlcFbP3ccmPj2yWnEdTqDaN+Rbjnt
	MddaUa/Lc/gLEPpmXs1YhmdkeqpVcetZdpok13hiitlAXX0PdF/HRtJEI8ius6bqac8En4BGQvE
	v2FzeOB0X101Z0M9xDIsxcAfGSxRTzG7fLf/TDQeaE9pT2Yun84cR8XI35dlPaKqr9BHbqngg3G
	HOKR+5Qcg9Ef6WRfLxp++JFaBLIor+8eGSYo8D7dz3NSW0U/gCNrjjrK6OAgkJ7Wli3jWgnltAk
	3PWqzg63btOq37DHmxg==
X-Received: by 2002:a17:906:7307:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c55edd724efmr440732166b.38.1797244871286;
        Mon, 14 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:10 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] pNFS: Bound GETDEVICEINFO page stream to received payload length
Date: Mon, 14 Dec 2026 18:40:56 +0800
Message-ID: <20261214104059.215469-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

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

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

