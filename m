Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663246;
	b=u4cuzmJ3Lu3QDpMq7azI+nhr8c+gCOlXL+VsWuQlP4jwQqf0BccsWyO9HOKObNnD0ynU
	 +MwsACiYW84QWxEflacQZZaAgfhvuQlbEROEOO5L+1yW9ylmkep2O6MY3qeBJhg2GWKxo
	 peSVcMg+eyM49GGES9tDlAmNxUmfW1rFW09UkEoY/lT5WhECT/2YNcl3cyBYU3plIr67C
	 HEPCMpqa9ZYGVpqsZQNfB3rTVD5RZmfRwEvyBqQgEs7u8tHy95+eu15b2KetXzpOAgfTC
	 zkbaWkGt8yHqjWQKSvEA3QdMdee9eYaPYD0Dvi/rkJrDOhDikCw9FMzOklTSasdDYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PzJRjTdIqupX6LQ6neiSbdxQij77m0ZExnw5EFoXaEM=;
	b=gTniWO4gxKSVvIf3glkorhuVdpUwOL6iIggybNXuqdPZMIYsBj+3EF3tHgzD0cwEhgsh
	 jaF9Rl608426eYCvk74/Gwmr5D8Mz5WWF4ymC2106dbYEQDyCIF0Hdf79RqQTLYVOSNay
	 gEZw+/3NszYjLF75mJHOE8yGTIHk8DSPMWazOrkqLa0qG8FqMUrwfjAyhDsQeWJc7Rb5D
	 XsB1md4htvDE2kmQCm1gJhweJlPDgWWMCx8K5+kfw9wooRf4/njixoX+d68TsJVFPMgU7
	 9JPTnEUyAQiIT80tcHlqFc2GuUUyuj5cPid8JNlxddttwkwYRYt/Il5kTVWk2Qo4dZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Za+vXsmm;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622AC606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 17:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Za+vXsmm
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4196308c88.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 09:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796663244; x=1797268044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PzJRjTdIqupX6LQ6neiSbdxQij77m0ZExnw5EFoXaEM=;
        b=Za+vXsmmv77rxyYBXPtA2hcfeM6DDdsrbasHJZNBaOl4BOLUtKqzbCs8Mu/g76zoYz
         DZMXck2hOj8XC6kxroAREwgg+KmymnQLMRKkDaTHFl1mqF6eYcjjA/mq38gRGytF40RV
         ui960TFThSvwOgLmG3V9ZVJT1+Eqcvdu2801g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663244; x=1797268044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PzJRjTdIqupX6LQ6neiSbdxQij77m0ZExnw5EFoXaEM=;
        b=UDjhrk7UmjpnMefumIjeDcgsOxzQRMJDFYuMITyeO4qrZEdtf1RLFJaeKo+9i3vYyH
         teMjDUCQo00OaT3glLSE5/XGiy5vKL/83Uww6pp4oVFa8reCZ1bdGz5mD9bkWjTuIC7A
         ADSbK44j1ZGGUJI+v7kkS2f1J5cP+xmJ9ubw/wXl/l80wQxD0veDGwFloDNXbVT9yNfa
         xNYqpeAavJ8Cdui399RW5rI2y6Yf9OKnLwqoyVZB4LE03XvteOP1J6Wpx/wAdeQCaYbN
         g//vDlOMWOosIBks0LlNLjzTOrWrn1B/YgaJDRN52+MJs7T01yElKxBuvRpJqCnIfFIt
         EvfQ==
X-Forwarded-Encrypted: i=1; AL+hErFOV7DriT2AThVYvBh0ziOdmSAsuv4XffHMQBcNvvTyC/p4zisOInFOmuceU+69m+XXgto9mP1+/Qk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zf0NhR4k+8jqvBlrnCOOnzW8uHEgEHRFcBIfJd/t+0BYVDzxM
	G3pzWmQcGIsY1QLJp4XqtshYlKmG04EX/+aZFPol0+SaVl10OSQsA7Pms/lLra7RxEo=
X-Gm-Gg: AZFdTZfHyP855d5At4XEjy/iqSM/CLQ1aKvRwI0K0qGrxNcAFyEZDZoGcZE5vPrMg5v
	rq8YhoXGNxAB+iZu6mjWG9VWn4yiJr8eNdvX3C7DAq18T3OxO1G973inI4g0ejtWai3CY5gGwXx
	8M/cf4K9t3FnSTBYWfuXW8d3cKFX4d+g2QTf0KB/XCYcsYAXcRZDWbCP3CxUU/bsURNsJljr3yt
	7VzbOu4rEAmtkkvWRfWOuCbU1w5c4KGlHfCSIKkMTsPkrMLdHHg8ImmflsS6vVXCrTRPpyTuGqX
	hexKHZVKfrg+1PSIE9tNJ4qqBVPdXd2K/yEh0AaElY+4OA0Zkg8pBl4HxcfLWTR5Zc9aOFByOou
	MAF6ia/h/wGUrmE8xvfF8xQoaP5g5fjr8MPz8rWhjgoXIUVfervWUmYjZdyBfJXL5K1d+5j5VOl
	A3iiLLIfwZ8pTjU8IvaKOTLjxhizcXiICTqir1ydaZyuIMGXyCho6HGtGChSwdPUNwdErG7Ehps
	2WSx4UOHUuH0a2hSXirRUwyDVnqLoNbeLFSx9lcntR3OP2pOukkEnUzEMQ/LLMJ0pd2X+KhSMP4
	0SBLhutF4QhwJySABrzGRr8ti3SDqf7Uz4eWL/Fd9tZZhgBprR+V/amf36ehs4PDkKs+PzIITbZ
	uQ+wqVM3biMVboyt9KYP54uvFdZs2FXrnUcE4HFmWZ04tFIbVVqTC7i9cW7NsCwLpfg==
X-Received: by 2002:a05:7022:b1ca:10b0:1b5:b93b:da99 with SMTP id a92af1059eb24-1b5d705cb82mr10775632c88.3.1796663244180;
        Mon, 07 Dec 2026 09:07:24 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm2240088c88.5.2026.12.07.09.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:07:23 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] pnfs/blocklayout: check the volume indices in a device address
Date: Mon,  7 Dec 2026 22:37:16 +0530
Message-Id: <20261207170716.2905979-1-piyus@iiitd.ac.in>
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

A slice, concat or stripe volume in a GETDEVICEINFO reply names other
volumes by their index in the reply's volume list.
nfs4_block_decode_volume() stores those indices without checking them,
and bl_parse_slice(), bl_parse_concat() and bl_parse_stripe() pass them
to bl_parse_deviceid(), which indexes volumes[] with them.  A server that
offers the SCSI layout type and sends one volume, a slice of volume 1,
makes the first read of a file give:

  BUG: KASAN: slab-out-of-bounds in bl_parse_deviceid.isra.0+0x39/0x810
  Read of size 4 at addr ffff888021b14250 by task poc/9534
   bl_parse_deviceid (fs/nfs/blocklayout/dev.c:567)
   bl_parse_slice (fs/nfs/blocklayout/dev.c:490)
   bl_parse_deviceid (fs/nfs/blocklayout/dev.c:573)
   bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:625)
   nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)

A concat or a stripe of volume 1 gives the same report.  These volume
types are parsed for the SCSI layout as well as the block layout.

Reject an index that is not below the number of volumes when the volume
is decoded.

This was found by code review with Claude Code next to a bug that
syzkaller, driven by an AI agent, found in nfs4_block_decode_volume();
the fix and this changelog were drafted with Claude Code and reviewed
and tested by us.

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (dev.c identical in mainline
c3500c5ef648 and next-20261204), local NFSv4.1 server with the SCSI
layout: an index one past the list hit this 6 of 6 times before, 0 of 6
after; slices, concats, stripes of volume 0 behave the same on both.  A
volume naming itself still recurses until the stack guard page is hit;
that needs its own fix.  Reproducer available on request.

 fs/nfs/blocklayout/dev.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 00462e6affb1..33e5a08154f4 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -122,7 +122,8 @@ bl_free_deviceid_node(struct nfs4_deviceid_node *d)
 }
 
 static int
-nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
+nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b,
+			 int nr_volumes)
 {
 	__be32 *p;
 	int i;
@@ -173,6 +174,8 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
 		p = xdr_decode_hyper(p, &b->slice.start);
 		p = xdr_decode_hyper(p, &b->slice.len);
 		b->slice.volume = be32_to_cpup(p++);
+		if (b->slice.volume >= nr_volumes)
+			return -EIO;
 		break;
 	case PNFS_BLOCK_VOLUME_CONCAT:
 		p = xdr_inline_decode(xdr, 4);
@@ -188,8 +191,11 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
 		p = xdr_inline_decode(xdr, b->concat.volumes_count * 4);
 		if (!p)
 			return -EIO;
-		for (i = 0; i < b->concat.volumes_count; i++)
+		for (i = 0; i < b->concat.volumes_count; i++) {
 			b->concat.volumes[i] = be32_to_cpup(p++);
+			if (b->concat.volumes[i] >= nr_volumes)
+				return -EIO;
+		}
 		break;
 	case PNFS_BLOCK_VOLUME_STRIPE:
 		p = xdr_inline_decode(xdr, 8 + 4);
@@ -206,8 +212,11 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
 		p = xdr_inline_decode(xdr, b->stripe.volumes_count * 4);
 		if (!p)
 			return -EIO;
-		for (i = 0; i < b->stripe.volumes_count; i++)
+		for (i = 0; i < b->stripe.volumes_count; i++) {
 			b->stripe.volumes[i] = be32_to_cpup(p++);
+			if (b->stripe.volumes[i] >= nr_volumes)
+				return -EIO;
+		}
 		break;
 	case PNFS_BLOCK_VOLUME_SCSI:
 		p = xdr_inline_decode(xdr, 4 + 4 + 4);
@@ -613,7 +622,7 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 		goto out_free_scratch;
 
 	for (i = 0; i < nr_volumes; i++) {
-		ret = nfs4_block_decode_volume(&xdr, &volumes[i]);
+		ret = nfs4_block_decode_volume(&xdr, &volumes[i], nr_volumes);
 		if (ret < 0)
 			goto out_free_volumes;
 	}
-- 
2.34.1

