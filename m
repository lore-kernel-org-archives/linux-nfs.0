Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244911;
	b=y5wNCBMBwuQkP0TvkYcWCpyEfzFPadvfUyLrlLaL2/WwAyqG+Z36mj2RxJ3CO4S5ek6h
	 7a7BcksfHo34ayO5BZN2joRvOc+MQZIx0Qi37cRI1blUmCy+QayfpZ77huepHWucc1jvG
	 bVPmbBcF8Qy0WlJBUWAOdJVJ6tyvE00Y6jQdcggfnn+LTEeOjwwKBqDj7dUoxMhrxGHqF
	 3y8H5QKf/rfFjYNAJpDKkpU6TXSndsa7Kpdo1TwdJWTGTvrV17/+Fy/Z1M8HWfHZTQlJ7
	 VmZMolgLvcEZveE9jWj7E65XUVGdXyNpjHkH6LUDHZfVm7ndOCl+zgkce6zcq0nFo0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJ7iztMqd1aGwxY3zgyKq5ofGNRuWcxUSid8ZLsER44=;
	b=N4R4TA/bLOGzIRuyRuvdn5fzmLsxmRUuv/zAYbB1w/b3yh3IeN1x05GxMcz9baAjk2a3
	 fzBArHXnOHs0nK4X/NMCVpOQWh83MIHTzIXh1xbeM/EaVXQtIQ2dfaOk83WY9b5WTNtPS
	 BEITNokxT9RtA5PydHv6QgOf1RgBoA1X/s2gOkevkFgJ5jhO48ahAt54uheGkPxhnajMy
	 LDZt3D43IM1jacBXF3//TWxV8gzzHY9DoBZbFW7gWHD2X/EHJuB017dfNG/ALYWehhcE0
	 SgOdbZ8K/o9o+FJfBPTlh3igLeVDTIM1WN5rP4PzLJZlReqMppByo892GD5gzIrfWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/eHiBFw";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984E5606A329
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/eHiBFw
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5235be7be9so426219366b.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244909; x=1797849709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJ7iztMqd1aGwxY3zgyKq5ofGNRuWcxUSid8ZLsER44=;
        b=e/eHiBFwyw7WzUl/+CGDi2ELEW5a57NQvxFzP1jQjk60r9cUqUY6OXC+iKdeXeaL7U
         r8F9TU2BVI2GFBKfGfRF6a3TlvISYAnx1iQ2d78hcKxK35IbzFEf2tLQGIjF5rB0WWUY
         1aNATFP2BY3PLF639qN5LULbx96MvhnVVXEdvUgpR4AxxJ0N3CIwHXtOaiORO2y4THFD
         qiyHhhMpvXwC+sVTk39rNw4fA00ij38uzToQlgsbT8DV9QN70+UgzGaPeJKMUJcMLkLT
         /goBSk1x+lP1zcxmmfIcLrOqFpw2ox5koE4KICHGYw0y1lxJr/ao6RRsfh84fLvIQJAs
         F4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244909; x=1797849709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJ7iztMqd1aGwxY3zgyKq5ofGNRuWcxUSid8ZLsER44=;
        b=sewMHWbjsp1k25ef5C9cW2+EpneyxsAMkxT1Skp+2xaAm7q81iJVLiZfnwHLx254vc
         UiVNRDicJA/OxCtEHt11NyXawv0KplQZmbx06O8leMfD7biKpCPgGrk5DkBXAiOEJpzz
         GeYHtqRhm+nT7I5Mw2y0EA57v48XgVCFFjrbK4CGjM6y2/uYD441Yqr1RXOlpJZDLHd+
         rJuapleK+u1PgpndOjcWTSfp2u0onLmurBGovOtjUzYxCY4Y4KIw8vSlueAZMIV0joLS
         M/W3glKex5/U5QAU0fK8nziDB3YFvkEo0GrQd3znvl5qD4pPJhiG2yEX51lTQPrYWrAv
         FiVA==
X-Forwarded-Encrypted: i=1; AL+hErEHFlJgWTV0uFrIfR02e+5rteIc3YpHxLKSyWx4pdyEFw/9n6ZTLx9suz+00Y7xJkjz8sPlp+C7k2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYZYchv2Rq7aCcvD2eGupfUshXbRnrsl9WRTc06TT8Wn81pc56
	dj6Py2XuOl3e+GtX9V4NEcCBXfyFZPvgrYFhhffjnO/HqYTXNhhy7oTO
X-Gm-Gg: AZFdTZfUdzhA2CmZqehXbIWcjEATaKH7Y735k4Fm5NOCfpH0+o1QNuN/7al4RrgNy37
	ZRsp38HTiJnNeEBfPs3LmWXzpIy8zGT+zOpEcLZ7NlV+vqghiTXTDMQmoWu6pdqXNzHJ4pniN2n
	27O2SSZsosC/i1HBRHJ7IxvehnNwqy3Z+YlPy55WRR6qDQrOaF23ADs1TEYYZVuPjpnIUzuALs5
	FzuUJAk+F0zXXVRnKtzxQGQ/CzfnCbliauf0vOoaaZiLSHHZIdIjC+fnK+Esnbv6UWKpt1boFBh
	6ZKF2Bx6IOaWfaqNpzdXmyxK2RHOmKRZcEe3N5GsqHnu7xhU3auVgOU55tKZhoD9Hsx4Qu2Togi
	UmXZuuo1ho3wfqrdb+9YBYkDVQLYll+sN5I8TZ3BZAHKtAN2RoC62WAUP7c12JWj2THdA/L3DvW
	HYegl9BRDS89ESiqoRNu7CuUnqxJFyqISHnrjzTCjA9FavBG1nKEIqabt1dbcq9f0iOo5ii6hKu
	9HBgbSFfUte9mXwn4Edk1/22Fo18m4MVOO3bzA99BW946WwAM3tQHCi0PcStkR7hoguneNGs9fU
	X9kbnoPJQgBBccfIPdlfLxXkvo2D3EMNTlGZlhiTsM7J5PYHRivktpZJqEE7wBsnrS9jkGOZ
X-Received: by 2002:a17:907:3d9f:b0:c55:c939:6ddf with SMTP id a640c23a62f3a-c55eddb443fmr369516466b.40.1797244908855;
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] pnfs/blocklayout: Bound recursive volume expansion during deviceid parse
Date: Mon, 14 Dec 2026 18:40:59 +0800
Message-ID: <20261214104059.215469-4-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214104059.215469-1-coderzeng@gmail.com>
References: <20261214104059.215469-1-coderzeng@gmail.com>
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
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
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
index f5b257cb8..e48136e0e 100644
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
-		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
+		  struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,15 +487,16 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-	       struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+	       struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	int ret;
 
 	if (v->slice.volume >= idx)
 		return -EINVAL;
 
-	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
+	ret = bl_parse_deviceid(server, d, ctx, v->slice.volume, depth + 1,
+				gfp_mask);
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
-					volumes, v->concat.volumes[i],
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+					v->concat.volumes[i], depth + 1,
 					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
@@ -542,9 +548,9 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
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
@@ -562,8 +568,8 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 		return -ENOMEM;
 
 	for (i = 0; i < v->stripe.volumes_count; i++) {
-		ret = bl_parse_deviceid(server, &d->children[i],
-					volumes, v->stripe.volumes[i],
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+					v->stripe.volumes[i], depth + 1,
 					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
@@ -586,21 +592,26 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		  struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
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
@@ -613,6 +624,7 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 {
 	struct nfs4_deviceid_node *node = NULL;
 	struct pnfs_block_volume *volumes;
+	struct bl_parse_ctx ctx = {};
 	struct pnfs_block_dev *top;
 	struct xdr_stream xdr;
 	struct xdr_buf buf;
@@ -650,7 +662,8 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	if (!top)
 		goto out_free_volumes;
 
-	ret = bl_parse_deviceid(server, top, volumes, nr_volumes - 1, gfp_mask);
+	ctx.volumes = volumes;
+	ret = bl_parse_deviceid(server, top, &ctx, nr_volumes - 1, 0, gfp_mask);
 
 	node = &top->node;
 	nfs4_init_deviceid_node(node, server, &pdev->dev_id);
-- 
2.43.0

