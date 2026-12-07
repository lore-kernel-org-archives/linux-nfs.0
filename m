Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652361;
	b=UVbdvzk3sbZpQA2u4OoaIX1AbLRyX2erKrQivgTdRnM6xksUX4tWOSNk6+bEiu7jRm5M
	 uXZLTYEEShVWsVBklZK6D/FpJCCJAAbqzUKY1VC0+lmipLMV/w62CqB0CvJer26SkSCw8
	 x06WwBQyDI26kwbWS65Rn1jSEm7/qZ06STz8Sp4L62y6VC+2m5R721xIWsxz8kIlZKYtL
	 PBKEHCcrflzJi9ZFS5TJWjTt+BMNigOf8BJvaxX/BhEd/NZx6O9pjbxBjyYDmMtP0vlmG
	 HDzTHLXinVLuY8baxhN3TXhQK0lW/acJzov6doeBRRIRNnjyOmizbuz32ckXOyJmUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
	b=js8egnDQiZ1CsRWnH7gbLgBbhUxm5R6ifmWPe2TY3c1mdXIoBGZOH8b5/sUWgST0Wvcz
	 8IEtqlfu2Efe3IKvyj5Duk62OGBzqT26v2pl0r4wRVbYlzVxs5cQiQYRJZHfemOQMMwJp
	 /ad6EhefEte3hu/q7gek11CcUJW69w9iUKRmrUyvE65B5HSeLBB99pArPhJXuxoNfa/l/
	 dmvcOt6E+3mdWJ52ureoOHmRopq4pWUxSbjTpRAXh3VvwO9IQCXfwCv6vzWrbeL8Pf3sW
	 FooHl3m1/JG77+VdobTzvfYydng+t2dSg0CE/vp5v6zvrkrbiWHLBz5NuX6ttbi5TrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bpBf1FEp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105FF606A33C
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bpBf1FEp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1396420b3a.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 06:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796652359; x=1797257159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
        b=bpBf1FEpS48AMnh0HrObYza2DuysLi4BxYbSJ34WIL+PoB6eKwIPeJyHiwNvYD1t0w
         ly0/lSpSs9Vqu8yTJ7aCY2xPgFiZ2fbaEiwCo2CqwYZcRDv7fwc9oaIjgNUuCUOCWona
         tXOdwU2dEwZFpUE+TMGKDuB++w6AmPO4AZCYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652359; x=1797257159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
        b=YldMb8aaa9ArJBUF5S7jBwaXOV1o9Xu7JPxJrGrqXXBCcRdYphtDpJbLfm/Kq9HRNV
         8hAQisINa4i3ANrg9wQIrS5T5G78LYuf4c2RVHDJaD2lN134F5cz1r/MexKWB2TjdAR4
         kmwLeEsTNHQOqs2p7upMooW5iksD8yKvo7KbplsTzTl4SntPVkKndQmw1ms0G/qP7g1Y
         6oKdlTwl6yre0clJpR0CJAkLFuFE4iS5BnuqtNpj6zFiIMxwvoyJhK9K8xWLMOf0tV8z
         4zks3A86cWVXmtDMEBlln4gqtZa+jCkhK1tgGaxcC9aDubDelK804lysBBAspGXYY9A4
         WSQA==
X-Forwarded-Encrypted: i=1; AL+hErFoR6HqWM12vFzHsuctjD7BZ9chmzt8qLDD9Sw6mUCYTKnL6X6s86VNAqUJl6wsSSq906O0eBBm3y4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHujG+DJfEL9/yAKeakPUJe+Loes8Vagj2wy/iRzOCwmmMYQsF8
	AvFCUXyYHb5kNUAbqFxhU5Y3i2+6iMqAWOMlXy8/Scp9ZWb9OXdq7E6avEUile7v4co=
X-Gm-Gg: AZFdTZdx3Xf6Vy0l3IgMG1JnS9k3pH76NL4H/HP6kQ5u8w55fRo4JVLirlt/4421mWW
	0KsXpWpIZCR7w6rX/kVFRW4gvbZ73nMGy6g5i9f4Mt0kf7GoLo98p6YvMFCrsOjcNzAGCohWlWn
	fNYNExap3z71u0pLKZrEEq7lbVKnNvQNXS4UcZ7MiXW4JytlY7si0+mmrqckvuWnyxHgZYZj07K
	8KhhFYLJPc5I4BLeoDHMO1DRP0thCm5Wbr6AYjXuE9vL/qSPJNtwna2fU1u0rxycvhoQ2k6GTK7
	bn/NxzWMFkaveULCLzvhSazuBwZiXC423bTUhSzwKA23z/eYYJGRrpWy7u6fiCOGvW2vB20Cyu/
	bMIMI00TYb1ZNkojXFdTive1zj7iqsZQ5DYooUdfifj7bdQCprH/+ujSXMZ0esLHvLcHiCwMKGV
	ciu2hGTlA6mHjO9RkF9C/ZpdxE/X2AoSPk4Ft9q/r/UKQo9XQdwHlJonZExpez/mrAZuH4BoXoz
	umuejjel2QTDq7lBw3RYBfQGBnxk7hbBIQwWmbTfNlvL62ehuV3TYQE0UGZwDnoVX6WoVgDByDK
	cKtHE7MPiCwcs+3MHA0V6co+bdV1flhXtkyXeUIB7MYF/NXeGSzeNqXXO/jHxNZSFRvrMn+n4CG
	mHMZA+0xK3NPyBGhghYIeR74zYjrZb8IvYSMQMEgVI4TPbsmsZDCjv03kx05bteVJ
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b5e064d8b5mr8849027a91.62.1796652358886;
        Mon, 07 Dec 2026 06:05:58 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm17215070a91.8.2026.12.07.06.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:05:58 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] pnfs/blocklayout: reject a negative SCSI designator length
Date: Mon,  7 Dec 2026 19:35:53 +0530
Message-Id: <20261207140553.2585663-1-piyus@iiitd.ac.in>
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

nfs4_block_decode_volume() stores the designator length of a SCSI volume
from a GETDEVICEINFO reply in the int b->scsi.designator_len and checks
it against the 256-byte designator array only after xdr_inline_decode().
0xfffffffd to 0xffffffff are negative there: converted to size_t they
make xdr_inline_decode() round up to zero words and return the current
position, "designator_len > 256" is false, and memcpy() is called with
that negative length.  A server that offers the SCSI layout type and
returns such a length makes the first read of a file give:

  BUG: KASAN: out-of-bounds in bl_alloc_deviceid_node+0x50e/0xd90
  Read of size 18446744073709551613 at addr ffff888042b18014 by task poc/9486
   nfs4_block_decode_volume (fs/nfs/blocklayout/dev.c:224)
   bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:616)
   nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)
   bl_alloc_lseg (fs/nfs/blocklayout/blocklayout.c:698)
   pnfs_layout_process (fs/nfs/pnfs.c:2632)
   nfs4_proc_layoutget (fs/nfs/nfs4proc.c:9834)

With CONFIG_FORTIFY_SOURCE the memcpy() also warns of a field-spanning
write of that size.

Check the length, negative values included, against the size of the
array before decoding the designator.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: d9186c039765 ("nfs/blocklayout: add SCSI layout support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (dev.c identical in mainline
c3500c5ef648 and next-20261204) with a local NFSv4.1 server offering the
SCSI layout: lengths 0xfffffffd..0xffffffff hit this in 15 of 15 runs
before, none of 22 after; the volume is now rejected with -EIO, and the
client returns the layout and reads the file through the MDS, as it does
for a valid length naming no local disk.  Reproducer available on request.

 fs/nfs/blocklayout/dev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 00462e6affb1..2a3bf2bbca7d 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -216,11 +216,12 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
 		b->scsi.code_set = be32_to_cpup(p++);
 		b->scsi.designator_type = be32_to_cpup(p++);
 		b->scsi.designator_len = be32_to_cpup(p++);
+		if (b->scsi.designator_len < 0 ||
+		    b->scsi.designator_len > sizeof(b->scsi.designator))
+			return -EIO;
 		p = xdr_inline_decode(xdr, b->scsi.designator_len);
 		if (!p)
 			return -EIO;
-		if (b->scsi.designator_len > 256)
-			return -EIO;
 		memcpy(&b->scsi.designator, p, b->scsi.designator_len);
 		p = xdr_inline_decode(xdr, 8);
 		if (!p)
-- 
2.34.1

