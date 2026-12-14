Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244906;
	b=SEF4BepnqWU4BRLPBtLRRUOa+Bat/JQM+Q1h8KjWrbUG5DDmdWvbtAgphkeNwDK1olSh
	 dCIRLIC97HvHc0DbRdQzozgGX7pI9VskQXiptwDJHZiS21bUCDKb7nnBJSZoTX/AHYf7a
	 +lGErMyIRaZxSOSrzGIO360waEqz2W26Vx5IN/nOUqxmC4X23XI8GFyVNVXodI/Flhlld
	 UXmEJKJrBY3B4d7pDtEyQlVVp5EuH3OLNK25PaSUy5gyQ59IICqJUN89BVyqqej7LBqhf
	 ZRbx+45QmH9rAz231NC9Ei3qoyIetZKp/PpCWq4fUfNVKPOGFDeMGCQz7/xoga4xR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
	b=p3sE0oj4CntvXr8iYYJgKWbp9bxPH6H3BdjcO8NTvKLPQx8SUBxio6blIFrAVxcg3u2D
	 YtzpEEZGAvGASjiDTqaHuOiQE6Wjn3EVYRJLsmMPrTd728e0nEgjOMX0O0xwGCxloM3K2
	 /vB1VsgikntH7l8s4+gxGJ6+58D60rBq86VRDQH4Xu8d6RFPrNuDE5P4FCqWwT72pEmk6
	 U5HhwW7XXVri9h8eee9nhXFWMae8DzHKb352IM9VhunVlivx/1PBaBCOlrSQYEkihbM/T
	 uGJX6REynPigspPqMALB1rp015c17bMst9aSdPHryUfQQTnf7B2ybWJiReJ4BnLOTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw1yIZwS;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A191606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A191606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw1yIZwS
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so524847866b.3
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244904; x=1797849704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
        b=Pw1yIZwSSeFNhIo1bAAQu0rD1GfBtWG70gcmm2XvUgNzWyDrneCb5cnJNQ4eQSJpYQ
         nBgJNQf9BRNMwSMM9WDaFUyJ6Wb3Ojqlbvem+WVZIryRcklfXybQOd7JnK6aspV9tmXr
         2VkhWPj6OC8usad/yjFR7jzYY+r9wxgq4Xn1JLj4IX2I6SfmHWLW++CWWPUd2wnc/4yD
         xn3MlvDWmDujMA1cCM5Rz40Cfk10WdMnNSgXDsC9niqqR2FCwMs7PwRd2Pw+Jicg0+cz
         rKqbhayi3sKynNrOeeLpBVIEnkwi71shGiGQq7jXpK7qbgeumBpOUAOai+BPWI5u34EF
         y/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244904; x=1797849704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
        b=olxGpiDD6kk1l90uDsOmM38BK0CYJXCzhmdFP/0gqf1WZg8xg68d0BB0h4XEEdziA+
         z1ViarShqHokhpSi1OUkpM6VL6PT0LYKtFoJ5DHse0IAQtkIAEeD3iNUHk0UQPD5u6al
         O/EfQCSjHT1DDCv3ipX41Vp7Q/Yj5ZRc653sTwrCP6liCr9T5es/xi5xYdJlVSbnE/W0
         51Wu0y3FrA5eS17QRub9UxfEdEmUXQVcL78ZDgr5fhWawDRc8Im0WH7XbcDY4DRf6+D1
         8DqTdSDyVexkhOFamNYu4zR86J3lBA20Sznh7QEIb21kF5M6Y+iQbamH/jnFupD5yMYO
         LQbg==
X-Forwarded-Encrypted: i=1; AL+hErGY1+h8lfWv9ZepRbRZklcbJiQTma5uuMkmhe7nfb96w7iCmGFdj0DFrY31zhM6CcF/TaJ1uyj5Yj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmoQVozXaDDaa1baRSx+4A2i4J5r16XgMIULVXB713djHNgBSm
	/RoGaV8R4ATuaR4a447zbw21FHiQMN1HhCbH+WsVQQnrqYjNNPCznZKC
X-Gm-Gg: AZFdTZcbEbWpcpeyMaE67Ja84qSYm+jhPOWoEma2fQuDM87KM+CS/ei6tTtCKwdbG2C
	pLsy+vr32rEtzHqnWUaINQXvFwNHUnlZmk4gcxkaz6/Q2kQyryKGoUkgY+2fPu6aY5s5uACUMSy
	CgmPi4V9d4xJy9oAV/t7fcFG3fJdAcjDBVKl+5TZcPn+wr/3ETpNKrbAMwgtZ9zpifYc9WQ8tt5
	ps/ndVfKQ1q9Uqqki9bjD9x8LGPLjjUnT/0kzysCiJWHhLhbtLfSLqUtbHkP1lNGQCqiVOj0z9t
	U6uT7KlytUlMv/pxsXjbUVUHPNXhR3dEuA6Xxc95JYg9SEXIsON5gwQztsOi41qwuh+lUCk+Fn3
	HhA76zfxExePxmi64y8xtP8iVdipD4HrOmRu2yhK4TSq4op4BmPAupPwJmhCH19bxlFi6bpp+Tk
	/a4JD/j8jgs5JHgb+HhYu2E4A5u2keTONLAXztZbac7loWJN4Xf7U3MsB3oclICgJKpEGk3RFHX
	iRgvgAAQedaIKfCcvQ1AUnRttzbUyPheJnWPQytVgNwUIcOYJs/USSVWl7U1q+IH2zDnb2QqOqe
	7Le9187RTJ8+LsUkhm6ZsF/wm0zinjBjoLtohDrrjGotDUDk5tXg0ecKofpa/C+IaPU1pmH/UQ=
	=
X-Received: by 2002:a17:907:d2a:b0:c55:5ff7:b065 with SMTP id a640c23a62f3a-c55edd7602fmr387993666b.13.1797244903711;
        Mon, 14 Dec 2026 02:41:43 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:43 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] pnfs/blocklayout: Enforce topological volume ordering and non-empty concat
Date: Mon, 14 Dec 2026 18:40:58 +0800
Message-ID: <20261214104059.215469-3-coderzeng@gmail.com>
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

RFC 5663 Section 2.2.2 and RFC 8154 Section 2.3.2 require compound
volumes (slice, concat, stripe) in a device address to reference lower
indices in the volume array. bl_parse_slice(), bl_parse_concat(), and
bl_parse_stripe() pass decoded child indices directly to
bl_parse_deviceid() without bounds or ordering checks, which permits
out-of-bounds reads on volumes[] and cyclic recursion.
bl_parse_concat() also accepts volumes_count == 0 and allocates
ZERO_SIZE_PTR for d->children.

Change idx to u32, check that every child index is strictly less than
idx before recursing, and reject empty concat volume lists before
allocating d->children.

Found by static analysis (Invar Verifier).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Follows up on Piyus Kedia and Kapil Vaswani's Dec 7 bounds-check patch
(https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/),
which noted that cyclic self-references still needed a separate check.

Verification summary:
  Entry:    bl_parse_slice() (:490), bl_parse_concat() (:513), bl_parse_stripe() (:548)
  Property: 0 <= child_idx < idx < nr_volumes and v->concat.volumes_count > 0
  Path:     unchecked XDR child index -> bl_parse_deviceid() -> volumes[idx] (:573)

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): out-of-bounds child
indices in slice/concat/stripe, forward references
(vol[2]->vol[0]->vol[1]), self-cycles (vol[1]->vol[1]), and empty
concat volumes all return -EINVAL.

 fs/nfs/blocklayout/dev.c | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index b966186bd..f5b257cb8 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -301,7 +301,7 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask);
+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,11 +482,14 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+	       struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	int ret;
 
+	if (v->slice.volume >= idx)
+		return -EINVAL;
+
 	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
 	if (ret)
 		return ret;
@@ -498,11 +501,19 @@ bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
+
+	if (!v->concat.volumes_count)
+		return -EINVAL;
+	for (i = 0; i < v->concat.volumes_count; i++) {
+		if (v->concat.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->concat.volumes_count, gfp_mask);
@@ -511,7 +522,8 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 	for (i = 0; i < v->concat.volumes_count; i++) {
 		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->concat.volumes[i], gfp_mask);
+					volumes, v->concat.volumes[i],
+					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -530,14 +542,19 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
 
 	if (!v->stripe.chunk_size || !v->stripe.volumes_count)
 		return -EINVAL;
+	for (i = 0; i < v->stripe.volumes_count; i++) {
+		if (v->stripe.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->stripe.volumes_count, gfp_mask);
@@ -546,7 +563,8 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 	for (i = 0; i < v->stripe.volumes_count; i++) {
 		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->stripe.volumes[i], gfp_mask);
+					volumes, v->stripe.volumes[i],
+					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -568,7 +586,7 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	d->type = volumes[idx].type;
 
-- 
2.43.0

