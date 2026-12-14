Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244886;
	b=flC8DOkBbpU2HZmEAl1WZvzstp/LFa5dMFW+l5+U6T202VwDBe64Hx/JhHYLIF/fwW83
	 4Ja7H4M6gwEU2/6CQqT+w6m6AhvR9fHMWtvXdgHcLBdy1FwTfqgGufizwFJ8Wy6UJ4QOE
	 HNdtNZvYiXTnWTudkpNCo+OZ7oG1AueetLeaegtb1Bui/0KvJKwRorNE2fFaBJCpgmQOC
	 EKKw5ncpih7ZHCdW3wEiecqU6p8bGeg7GHfzu9lVXbSNzdDyNkMCCBM5YKBHb0Lsdr5xi
	 gQEMntHH0R9ZOLprmsKS1Qn3FfYcVuAGDM4f2Sx6eDzIPMugxlwhZjUsUOI0Ompdcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
	b=gYyMgD0Eei8o4iojbgV8WiIXRDr6JsPHsK3sRiz3NhOPGUdj3E1cAGUNswT3BgUnVLRZ
	 7eiqUlfjxE0rpJ4b1HDjeqXrwaKvXjOO8MJfuQ5qg6bT1tsH2XA9CGrok6cm9yZ23Lisx
	 QZiLYvUphebzlOsxC2rpSlWK7XU4pWLLIuZlPfQemtmkZH77TN6cZ84m9xcWRTgsuGRjI
	 nJWxJfnbxNum7Bvke3uILVhx9LKW335WUjPEUmg7cez7nFNn30PoJp2P1eXSic4yTYvZB
	 BIcQlWUj6XTBcDWix1XpDeqxxGqozaydlOwbEROk49OqrR5cX+zUxGyvabNUvn5FMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzSCBGve;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B463C606A33C
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B463C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzSCBGve
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5336a723adso395560566b.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244884; x=1797849684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
        b=rzSCBGveq+gitj9PTdE35RJtgaVpnrcMNAz0iuwWeuP5gcol1cEarfDkoHLVdaxSrJ
         t9d7fGdLxu81xocMebsEndlhyqqrl9zLR04Euswot8MyIkf9Ep2zgvLtmZLci09qUvRB
         wKBtxNUl+N3J0xuZ2BrTqgjjGDO6+/nIDrv/5BfjamC6xByUQHplcvoqpK03XMwg9Dx6
         wmxHmSewmScoRsbmDU/ELACq0G7NkcroiioXViUM7b7hSCdZ1UZQoC+IshVbcj/6XTzr
         41VblfuNEM31DPsaWLxHq7dnEmQ9ugNf2LXrzMD8R0C3h3HHbCHSeVHLUdZKut7GsiZt
         1DOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244884; x=1797849684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
        b=nLY5p5gXY9OGBW9jtqf87oGNvMuAiWB17WFsXz11xibe6Zlt8vxX5Qm4Amh0xKOpP7
         tMw00wUsEQV/gZyHUynsGtKrHXkd2ox3fJpj/0gzWVBIU0H4bzfUFT5gMQ2MTTzHIpmf
         7PUhtInnIXwHbjd78KAbWuInHEYp1y5uUj/ENCnvT1Y285cGBMg/LpJhsNlHWnHxu8MZ
         CpGQkPAA1TF5GeFz4RPeakaJAi7ehkm+aK2C7RZSJ2EeX5g8L5+NTXgz1yP59QzL8n9R
         A5ghBLINjC49tXSxPwYsbLGsV9ZwgoBgYTD6Vn8bdOodY0UVwYHqnJTgc9ZughV8fkB2
         JjVQ==
X-Forwarded-Encrypted: i=1; AL+hErHmLx371lyZMGTt0Qw9b7sG5ARA5Hw8rGIEPLxrQn7RkTrP0jvfVZfQ88xij0eEFOXwNiPR+V7Wdpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z//nER15eZlA9jcF++SPAOJzHRZBtgawL44XIZuJX1UKF60NqCH
	sn6uKK2tWO6tID3eHGJlf1hiasRWagWy0dumhtlJZtHr+MmI/TMwX/4/C8nYMfzLKiNULw==
X-Gm-Gg: AZFdTZeLHWbU8cT7kt/8wKZcfZOrL+WkF1dslIqCehQuMqyztrMXMUlj/jkCKWiNdYG
	HQUlpwRtoCD7gdE616Mr4a0g5XlezG8SFTAW5vZIew0dmf12C2md47N5sgTKQQpouLXKoPnB8Pz
	zjjz6OkcDSdLRDGA+3cF6s8p+AWOEUdgPp2Rf9IjJW1fB0C9OA1cwC6lEnNmaKFgq8bN/PLsv/I
	1R0V24rbpeYW5/82+dWQY9pdXUKIc0xONnNNa5nlOH0sdsH2LLF6NxfoHkYJYH/DKnWwFoi2iLN
	LRQ78EC0FJ3lu4dquy37wKlkCQLYnCsVu9hT77V3+T32w4WHnzypN2GlUYeg7AbQu8QMzXbxzVB
	oLaoN7jNyxC140pIfHt4h9aXb35F3DameRhimKGzV1TyD/4KmYIg57xSqmo4CFcfECFH1AwDdhH
	UiVHpJ0RCGrkrBnaL2Xa8U1Uz5q6UQXvV7TyMiXYNnOZOI0ZMa1YQu9pfcZ3vnEXB0P98GhRL00
	mBkK+4SFG+fL4+oza/XjjAFOe3Syn2T2zrl20xm2HBtdo/EB9gdoFlrbY3G1m7plEwz8Kl6PFrq
	RamywFI/HFRac0moJEJubjOZ7XQVxXMko1Dbio8KtVb76tjR9aR3d9bqCq3FWQOUXh8ZEzHVc59
	Zh4bTkVOb8tsrnl/ZYw==
X-Received: by 2002:a17:907:8e95:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c55ede04cf3mr351818566b.43.1797244883927;
        Mon, 14 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:23 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] pnfs/blocklayout: Validate decoded volume count in bl_alloc_deviceid_node()
Date: Mon, 14 Dec 2026 18:40:57 +0800
Message-ID: <20261214104059.215469-2-coderzeng@gmail.com>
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

bl_alloc_deviceid_node() reads nr_volumes into a signed int without
checking for zero or comparing against the remaining XDR stream length.
When nr_volumes is 0, kzalloc_objs() returns ZERO_SIZE_PTR and
bl_parse_deviceid(..., nr_volumes - 1) indexes volumes[-1], causing a
page fault. Negative or oversized values attempt a large allocation
before failing during volume decoding.

Make nr_volumes u32 and require both a non-zero count and at least two
__be32 words per volume in xdr_stream_remaining(&xdr). Do not bound
total nr_volumes by PNFS_BLOCK_MAX_DEVICES (64): that constant only
sizes the direct child array of a single concat or stripe volume, and
a multi-layer topology (for example 32 simple/SCSI volumes, 32 slices,
and a top-level stripe) can exceed 64 total entries.

Found by static analysis (Invar Verifier).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Related threads on linux-nfs:
- Piyus Kedia and Kapil Vaswani (Dec 7):
  https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/
- Christoph Hellwig's review of Werner Kasselman's April series (use
  unsigned nr_volumes; do not cap total volumes at 64):
  https://lore.kernel.org/linux-nfs/20260421100338.1227152-1-werner@verivus.com/

Invar Verifier excerpt:
  error[E0101]: out-of-bounds buffer read in `bl_alloc_deviceid_node`
    --> fs/nfs/blocklayout/dev.c:631:8
  631 |     ret = bl_parse_deviceid(server, top, volumes, nr_volumes - 1, gfp_mask);
      |           ^^^^^^^^^^^^^^^^^ read of 592B exceeds object bounds (0B)
  note: memory object allocated here
    --> fs/nfs/blocklayout/dev.c:617:12
  617 |     volumes = kzalloc_objs(struct pnfs_block_volume, nr_volumes, gfp_mask);
      |               ~~~~~~~~~~~~ allocated 0 bytes (idx = -1 -> &volumes[-1])

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): nr_volumes == 0
(previously faulted at 0xfffffffffffffdc0) and nr_volumes == 100 in a
16-byte buffer now return NULL; a 65-volume 3-layer slice+stripe
topology decodes as before.

 fs/nfs/blocklayout/dev.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 3522e69f7..b966186bd 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -599,7 +599,8 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	struct xdr_stream xdr;
 	struct xdr_buf buf;
 	struct folio *scratch;
-	int nr_volumes, ret, i;
+	u32 nr_volumes, i;
+	int ret;
 	__be32 *p;
 
 	scratch = folio_alloc(gfp_mask, 0);
@@ -613,6 +614,9 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	if (!p)
 		goto out_free_scratch;
 	nr_volumes = be32_to_cpup(p++);
+	if (!nr_volumes ||
+	    nr_volumes > xdr_stream_remaining(&xdr) / (2 * sizeof(__be32)))
+		goto out_free_scratch;
 
 	volumes = kzalloc_objs(struct pnfs_block_volume, nr_volumes, gfp_mask);
 	if (!volumes)
-- 
2.43.0

