Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935643;
	b=Xhj2nuet3pNU20+6bHPHS9UA7uJnAPF8Eiazzr9t5onmttQ2auZc//2q1qBF5yu4DUIL
	 wJj2OuqYnhfp4h0y+JB6mDgmH4mwV7mcFv64NwW4hBWW3s86Qmicuko+9JVFDQJ689Ulf
	 wY4wGub5IpX31HYpa0w5P8ti9/6NVkQ5hxdS5yEgpE+CcrffljPe73Ak+5EyvVfePc4JS
	 oNtgh3vGHzwNI3Rr9cjXsXrylkX5Tx8lGfb8h+jX/KZZqvrgB7y4K35oslO4MpdZk94G5
	 xQ3izwKr52NlVlcH+KmZlnr5kz8Roo92m/gtLZQvFkMCe9GqxqW2LdHXMRtVMTWN9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
	b=MOccD5KcDp7yv/9V/U20hOxINESOnpHGWv7dX1Emev4yYoLLvY6t4Zy6Q3o1CLR0qQfK
	 6N0lr78uvZRHs+QtcrnKkUdZNQsM2Ud9sAoyB2f0Ueq0bTUgvwtlkDOhwBEOlYJ0KIRdV
	 /Vet7nLPevQM+6Ukh2OKwpA+biVXGEMpM39Zjyb6r/WWB4nZbo2zAzQHeeLG5FPpHr/3+
	 OhJAklK2CQBgBH90AEgKVgqTjpnp9TNYVzJcNGgd7K+gkwphLfNzHpeZPmQGu3GbXjHx8
	 gPFAe4Sp/Zy2LeKrO+ZzUncvuRx6bxnbFr2veDt6Dx9P6B+VjwfIkGpaja7rvkkG47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwT9yi+N;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A626606A31A
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 10:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A626606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwT9yi+N
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso529556a12.2
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 02:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935641; x=1798540441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
        b=NwT9yi+Np3uSQjH88O2H4Z+Bk4yv5ZKJ5F8frPChJxO87BBOiFXLEVpOGqzSVLyDES
         jVQFBfv2jGwq3C6w1AbKsamUvsHwodtDyOGyl6gtbXIGdHCAVa08tZcoAKjcNkwrL3Mg
         5f6yGc3HT27GKm0xoPqPkxNU0ObTUD9YLjyX+yWJd6L+9Cph7lFtc+Sd6MYb+703X0WT
         r5M9zu0lKt+Y6UM5PqMAi74mtR+7njisi8bLkVl5sLlbPhWmAlB+6BUsyCf5b+/5JnUJ
         f+ogsKiDXKFzk5Y3AhlPxoTLgxZUv6L57iFuyE/G15J9UIN3TH1QC7ZYv5KnNKN9dmWI
         kvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935641; x=1798540441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
        b=VnGKckQfKblYzfSjCsNT1OcwSR7qZ7rwy+la6QnNChNCeEVDpnBKc09191Q5WscW66
         3qgs3gpUzJm8F5DUllD0rPeCCu0lPJ7+k4YVxg10bLGjyi1jtqmRS+HsvmuGvcfTYjjL
         fylCeywcgkIhFlU0LOMJ8gACzN4OtDdltbC4s0o7DXpjJq1Lvi71iA9+iTDx+yj0mJ79
         VquJmSMNIUbHwFWxuXfbipkr28klacvf/lHZ8io1xy4dcPmtwS/q8MuXr/9lHIi+2+G/
         Aj2cWkmY7D+UY7nxDoxtwL2V60JJu8/G/2a+7kC6cJzZnEag7BrAFfh6uT99dxGfj3qR
         oK8A==
X-Forwarded-Encrypted: i=1; AL+hErHuzfR6i72GrzsgwUwt4ixs9NdY1UAOtjmxZwjTv8GKzEF8ZXWHJAw82GikZQQxEELIgrHEO+pR7Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkEiny3wsRVOifsdky92yMTGc5KOvJj3CESDbqQnoMIZz1ibyu
	CtOMhB21h1yHXNdS58jX4Y2cu9u1XKw40Xqhd71U1PZVP+o92hOSjktI
X-Gm-Gg: AZFdTZe79gIatt659zI/CGexBPjREVhKlAaJokvgR8MMKswC7p91PnIHWlBIbV9XIog
	w5pVaEIxamK4D42AW7uHAE+gey1ZpwcrBWCrlIGC3/QneaCwgi+U6d9/MT5WCWz21hNwlN0ddiS
	J/9EuXAy6lWYzyhFD63zI4FR/snDKdm6OlJUrfw+aep7cN8RESXNMpp1tg7hp4dPTCM2R0j3tud
	5yhgN1SKKphBXTceuMwQ3TCv2P657uNBcDLKLCKm6Hi3NtvdugY5mD1q7lSTBuw6gST7U/kjNer
	kF+8Cf58XtdJNTt5+Tsh3/ippaO7VS13vxKZcVsYb/mDuygt04SxXSm3EdSdWIldnFCgWkVtZG3
	gDtAg+cvDA4qPG/W71LJI3hg76YuHBNAQvtfoSUrpAb+G/kmaHqnkVY1Gt6fK6cTdA3fl2bZB/I
	XH675AMrIRQWfqxQou6zNDpuavGJ1PrzaW5nfNJRwPL1fXeeCNQ6cBhv3R+7GS2V6xuax1fO4vH
	kuDIq+8zAPmyDqUHjynv7zD6iFTxGcE4eWlXqDM3GHWsz+VEtnZgmcbs72p5ipXgm9qjCgpza80
	np16F59smgJqL5FguumX8uxEM8Z1qfR6K7gBBllz12zs28shHtdHwuTJId9pM5mgHUYM6tnOVva
	AF0MZ20E=
X-Received: by 2002:a05:6402:4597:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6d2ffcac909mr934263a12.27.1797935640746;
        Tue, 22 Dec 2026 02:34:00 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:34:00 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] pnfs/blocklayout: Validate decoded volume count in bl_alloc_deviceid_node()
Date: Tue, 22 Dec 2026 18:33:20 +0800
Message-ID: <20261222103322.8260-3-coderzeng@gmail.com>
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- Added Christoph Hellwig's Reviewed-by tag.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-2-coderzeng@gmail.com/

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

