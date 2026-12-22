Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935657;
	b=5dMUyfQufc2x2meseWZLDfqa7nF/1/dIh0UjpCjWWknt9QEVoMGtQNZfGBcUx9JKW7RU
	 27J6yW6hwQgk1Sk0JJR6AY+IOyVRBYXYiSCx4ozHMXGb0087fwrMOMHD1A+JGkh0l8zAQ
	 /o48nJHeG66HRO8u9pJg4rBp1LycSEdfP5SCT6MmIxDRHnxNdn5Jm2q2RM9U/j24+da9k
	 0vFZmCw1S0TkYZ26zx1lFE6F5kgXtzRY4u9QruS+ZUigQhnd74dlyK/ORtD3Av3EBLj51
	 3aJDZba6lgaSCwfsOFgkKhIcvio6zGoQwQyTCM4nY633GbVPCuprEkOx+WyEaazC8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
	b=UNuWPaPjioa0vPpRrOejFvuKdFErIzCZ0//D3/g84Bt7KlnOVBro+rVCrkF9/1jDG69h
	 dy2DT2Lsxg/vRr8OYa87DYFCAPTzlAJWa1JBZdTENxT8kTUr9GHo1qtj2U86emXQhca76
	 HkBa2VExCmxEu7zHo2ujYM0FD+MJBex93gGrqIByyjSyOTrOtu4sfeM/QbhiKjfVBO566
	 3wofyy/fyFn/TEoQL62CAAiq6jz4nO0IcMAQPhMtPz34yr45QV76hyZc/nBcIYJEt6yv8
	 GAotWJe1fX37IOMDyJPqNQxfRfM715nDAe2ZMpXOsRYXs+uOi5vZzKNTlV8Ow6UaEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQOiMQT9;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDA0606A333
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 10:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQOiMQT9
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so655614a12.0
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 02:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935654; x=1798540454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
        b=pQOiMQT9WEueYa0gKTb818P1wW5z1OzjN/7cHIjwf9Wrg06FGnR3zg4GSwUAWlwiIt
         CC6nRGhHua0JkXtmkEEsk5LwGgyO9CrnCIdF2w+jip3fmizDBzK2QnP/bqHN3ulAQUqg
         xQ9fuYXJoAsTANSTuAa9tB/CYbTcorLjF+zsvmOPnegccljJ7PBeb39MxN0osbK+PZ4f
         2ynuxvVgWZ/+lPMsO6olebKv4jxwl/6EDa3StV+37zATfkzHK2pSSl43yeuh5tL3RGc6
         TpMlBYKVF+ztAsgQxSdS+JHbgxgFFJTr9CgtJpi7T6GttNFrO1jixnBsI9WVYzIr7hyV
         3F3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935654; x=1798540454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
        b=LQfGduKFS7zpC82304/kk+9NfMXryJNPdWoVBytOShdWRAY95sKjzaaUKjB6dyqqC3
         arx8UJCTf4Uf/y+fFAbZRxpxdaMRvyQHuoQxCjYI6jz5m9jJEIMbgkl1A5l/ss0AQOaE
         TWyXM29HN1lp3KTz/6d8DH9BQ/oM1+/cBB3NUxCQ1OOlzmRZzVVWTl6xFhysFa3IGmH+
         NkEi++q79VWpsJ5ZdwLa/gocr/ykhPPwmpMzKygSDDa3a725eWnODIKWuvd2tXCErDY+
         sACCJiWzY9039el47Fc6nXky3xN4t9FCf05weW4Zrp4GA8BYqWyjknkgrtIKOhP9EQeV
         mzCA==
X-Forwarded-Encrypted: i=1; AL+hErE998kbmjY6bWtJlw9dRoe/dtN/tlEh5B5mHiXWcgfzaPUZAyAyL6F6AzExf7S0Y/fs444dXTJaz0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uENh3n8ScY14tNC651JR0YtKwR/4ohgsdSYprLS1KEcIyd8I+Hc
	FwJ0YlQL3X3pcQegkTKivZXg5DeI/T9VLmwI+oMgn7k92N5xkBLqw+Ep
X-Gm-Gg: AZFdTZdfY1bJ4XDRrN/WDrbs2rTAYv79NETi+V9ZUE0zUseLMhFW0BgpIMi6X20VCDZ
	1eCaT/TESVfuQBBydyCzHEtww3aB2SVgxjPrRUH8Sed2Ky/kDWmZ3yPmTCKo/FuKTo3js2t4RxZ
	1ptc42Pgpj7FSySWzUVbpfnq0t9wovFwANVfnY1rRwSO5seHGkM/hxY0aYQh0KafdI6q8KBkn1X
	BMxOywig1CPkXV0NfELVHEyH/OljCmRaxxV50X1b0BH/cS0Rcv1K8S9pLtqA2T0oq3iFwQobz2g
	+WvXgS3dZcrInYh475WqhrDjIBy1fR55PdENTbwDjt79Ci5EAgSG4eOGMsHjY767Yg3bk15AUXt
	eNpAjTwIeHEFCrEweirJn0ZGaONiNH/BqOr/XEQ0cZMWdeIWwFTMc/Owy5PFPNftYqR/iQqoyfc
	rQoFiYF+HjiD/L1NZpM4f4geeImCfQkp4Lf49BbHApKHbGdPtD21F57oiyILdzTSfYVHzqpynM7
	BFV5BCedZz3WkpiN07uhNI8JX0Cmi1ysvk8l6NXWyLQHp0TKaQwNnApxTvr1YJRAX9T6AU6qabf
	cnXEOPc7g+m+ws1EoZ6Vol2lidXklL6kyDajZTlSMXBCm9fDYF6xlfPZnxoyug==
X-Received: by 2002:a05:6402:241d:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6d3002764c9mr928507a12.37.1797935654378;
        Tue, 22 Dec 2026 02:34:14 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:34:13 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] pnfs/blocklayout: Bound recursive volume expansion during deviceid parse
Date: Tue, 22 Dec 2026 18:33:22 +0800
Message-ID: <20261222103322.8260-5-coderzeng@gmail.com>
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

Child-index ordering prevents cycles in bl_parse_deviceid(), but
bl_parse_concat() and bl_parse_stripe() still allocate and parse a new
pnfs_block_dev subtree for each child reference (while bl_parse_slice()
reuses the current node). An acyclic DAG where each compound volume
references the lower layer multiple times can still expand
exponentially, and a long slice chain can recurse deeply on the kernel
stack.

Track recursion depth and a volume parse budget (ctx->nr_parsed, the
number of bl_parse_deviceid() entries) in struct bl_parse_ctx, bounded
by PNFS_BLOCK_MAX_DEPTH (8) and PNFS_BLOCK_MAX_VOLUMES (256).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- Adjusted parameter and continuation-line indentation to match the
  two-tab style preserved in patch 3/4 (no functional change), and
  added Christoph Hellwig's Reviewed-by tag.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-4-coderzeng@gmail.com/

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): a 6-volume shared-child
DAG (vol[0] SCSI, vol[1..5] concat each referencing vol[k-1] 64 times)
returns -EINVAL once ctx->nr_parsed reaches 256; the 65-volume 3-layer
slice+stripe topology (65 parsed entries, depth 3) still succeeds.

 fs/nfs/blocklayout/blocklayout.h |  9 ++++++
 fs/nfs/blocklayout/dev.c         | 53 ++++++++++++++++++++------------
 2 files changed, 42 insertions(+), 20 deletions(-)

diff --git a/fs/nfs/blocklayout/blocklayout.h b/fs/nfs/blocklayout/blocklayout.h
index 8a0b4e0d7..108faea4d 100644
--- a/fs/nfs/blocklayout/blocklayout.h
+++ b/fs/nfs/blocklayout/blocklayout.h
@@ -49,6 +49,15 @@ struct pnfs_block_dev;
 #define PNFS_BLOCK_MAX_UUIDS	4
 #define PNFS_BLOCK_MAX_DEVICES	64
 
+/*
+ * Upper caps for volume nesting depth and recursive volume parse budget
+ * to bound kernel stack usage and prevent exponential expansion when
+ * compound volumes share child references.
+ * Not actually limited by the protocol.
+ */
+#define PNFS_BLOCK_MAX_DEPTH	8
+#define PNFS_BLOCK_MAX_VOLUMES	256
+
 /*
  * Random upper cap for the uuid length to avoid unbounded allocation.
  * Not actually limited by the protocol.
diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 6a415061c..14c1a738b 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -299,9 +299,14 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
 	return true;
 }
 
+struct bl_parse_ctx {
+	struct pnfs_block_volume	*volumes;
+	u32				nr_parsed;
+};
+
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,15 +487,16 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	int ret;
 
 	if (v->slice.volume >= idx)
 		return -EINVAL;
 
-	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
+	ret = bl_parse_deviceid(server, d, ctx, v->slice.volume, depth + 1,
+			gfp_mask);
 	if (ret)
 		return ret;
 
@@ -501,9 +507,9 @@ bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	u64 len = 0;
 	u32 i;
 	int ret;
@@ -521,8 +527,8 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 		return -ENOMEM;
 
 	for (i = 0; i < v->concat.volumes_count; i++) {
-		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->concat.volumes[i], gfp_mask);
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+				v->concat.volumes[i], depth + 1, gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -541,9 +547,9 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	u64 len = 0;
 	u32 i;
 	int ret;
@@ -561,8 +567,8 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 		return -ENOMEM;
 
 	for (i = 0; i < v->stripe.volumes_count; i++) {
-		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->stripe.volumes[i], gfp_mask);
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+				v->stripe.volumes[i], depth + 1, gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -584,21 +590,26 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	d->type = volumes[idx].type;
+	if (depth >= PNFS_BLOCK_MAX_DEPTH ||
+	    ctx->nr_parsed >= PNFS_BLOCK_MAX_VOLUMES)
+		return -EINVAL;
+	ctx->nr_parsed++;
+
+	d->type = ctx->volumes[idx].type;
 
 	switch (d->type) {
 	case PNFS_BLOCK_VOLUME_SIMPLE:
-		return bl_parse_simple(server, d, volumes, idx, gfp_mask);
+		return bl_parse_simple(server, d, ctx->volumes, idx, gfp_mask);
 	case PNFS_BLOCK_VOLUME_SLICE:
-		return bl_parse_slice(server, d, volumes, idx, gfp_mask);
+		return bl_parse_slice(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_CONCAT:
-		return bl_parse_concat(server, d, volumes, idx, gfp_mask);
+		return bl_parse_concat(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_STRIPE:
-		return bl_parse_stripe(server, d, volumes, idx, gfp_mask);
+		return bl_parse_stripe(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_SCSI:
-		return bl_parse_scsi(server, d, volumes, idx, gfp_mask);
+		return bl_parse_scsi(server, d, ctx->volumes, idx, gfp_mask);
 	default:
 		dprintk("unsupported volume type: %d\n", d->type);
 		return -EIO;
@@ -611,6 +622,7 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 {
 	struct nfs4_deviceid_node *node = NULL;
 	struct pnfs_block_volume *volumes;
+	struct bl_parse_ctx ctx = {};
 	struct pnfs_block_dev *top;
 	struct xdr_stream xdr;
 	struct xdr_buf buf;
@@ -648,7 +660,8 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	if (!top)
 		goto out_free_volumes;
 
-	ret = bl_parse_deviceid(server, top, volumes, nr_volumes - 1, gfp_mask);
+	ctx.volumes = volumes;
+	ret = bl_parse_deviceid(server, top, &ctx, nr_volumes - 1, 0, gfp_mask);
 
 	node = &top->node;
 	nfs4_init_deviceid_node(node, server, &pdev->dev_id);
-- 
2.43.0

