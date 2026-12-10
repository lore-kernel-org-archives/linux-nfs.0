Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896395;
	b=LEZB47XcNQlMZ9aRTSX23t0OtlZysxyMIQoxVmhi9oYP23J1Uq2LgT/T0EfHRxsATHr+
	 4HPuXDsvI+ChiF/iuj6Ja8RDOSfDTy7R9AT163riW4f2pyjxw3PF0+WnZFI/UX/G58mYe
	 iJIKeGaQ+aJwbaMx2F+FdaYRAriFWjzTr63s7i0XjAcQ0i5M+kX7rg8xtEMcYaqkIFXml
	 DkMBClnlNLFtY8TfqjZhipEPedumoHMoctR8od6GZASJ7RJcp8zBlu+9UNNYm6GRyxGOm
	 QDP3oENfM6darue9LPj+jjDYYca42txkeA8+vUn1SjhGZRKDfJJI8MHk4wNgrjnlcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
	b=OMUXwziLANkb5DU+97WdK0WuMe/lxo7h4e8zqS0t+7gBTXvqeqtGAsLKxUnHhLb76XFG
	 /yRfsv5s91FH+Mzd81aBibTSGLoDLFuPk2fEsj+L5w5p2M1J7QJNjQ+Ct8t4LYg5ByKE0
	 BGP4jJhG+Xd8qXgD4lVurR1IeTo+fNg+tZTAYQc8AbUenvrN+gQxCHdgea/HhfPWhqVAm
	 QaiSxxasxZMHsxh0RssvAxgxfkvzuGLSsCVDk8c37L3z+GvE01NYEH4rp8YTD01QhzjkK
	 W4lW58jIv+hms/b/FQA2D9AF80IYfbwsEJsjuwJocjgzNOR4NqQZGS9lCkgFx4hd/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AuuCWNK;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28C606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 09:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D28C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AuuCWNK
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1055256f8f.0
        for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 01:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796896393; x=1797501193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
        b=0AuuCWNKyB7j3lkalxXe4skN221rYF4rWvMsXQUKZ+bPO2A/awVoAA23KalDrxiIFB
         W4sjAPO/qVK95dDadv1L4LIE0iyaBqiG/Dk/j/VesQDQSfrV+SOLNmmSK6MVoVJ2zSyc
         67lEW/0tQJE7G5/MgFr0xcvOO5l5R3Xy1GHDu0MHL6cooV07IZaoElYZ0V3jDWxIyRBd
         4R0xhxR4PZQTMZtHZYE8uxVwQIxdPDufEPVvxKO52vzhaCJ0fpQVhl17mBuPnkyv+AeR
         mMDXc55gF9xEIfol5wUGqRGNVxzcIXQlG5kanCA9fP5xX8N/G9FX4MnG1o9z2gTwiE9V
         g6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896393; x=1797501193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGHTkefIZxK0JWKzTqyFIp7iZPV2DlxcP6IiboTEK/M=;
        b=LiPJWgLtnDe4W2CECCm4yZGMJve8qL5PI2T7BfLFo2UDXAbUJEAYfdgKc+5Auof9g6
         szexsngbSW3phXvhQfWOCcixVWdq5Hc8SgRBemWbMX8q+yl7c8J/d4BNrhhHuapsE1Y0
         W1+Q30XrhbScjN9Cq8ThV3i42ZE1uhD4sbD8YLRABwRXSMyHUscwL7In8V91IkERvNcy
         CRAhuf1VVkfCluQGJNMpaAx0HJNPvoDjKlqVLpNNCPxj4Uql7rKHoJ0WMioWuTesNwok
         iKFrBer+8qh4ULIuLXwyQJCw3vXeS9CLbt76D4BlchdHH3mb+yPJThKLJqabWvL13nAL
         0x1g==
X-Forwarded-Encrypted: i=1; AL+hErHC6qzNa0YXG0Qi5lws9EDm/SkkFgtIHAvWAPCPWdsXS11uUxuTcCB7VNC0W0m06gAv9K+epjijw7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG7DCupqUW9bILBtyZoPcAGeBpr88xtvQ7N+zU5CJCu+3cr+iA
	jKiNV4Bly2SRg7ef4vLxKNvydvTnq+x3QkqgAu9qsXxQe0b0TVjwKb6S
X-Gm-Gg: AZFdTZcNHIYDjsjjt/mqi/Wd7VGA3S4vh0wqG3DQJ6ozuus5bswZYfJZOLzI4wPjYVU
	oDC1h4MpG8f5epKpVEdz0nIEFRQ6sjokPPK65R6zwBIRQ+NLO1Sz6XV8tcQLLXDRjqtJE4Npc5o
	TKCIbLoHtADrzIRH0LErk3FC5wDxemhsCkgwzq0h2cIKjMJbVSlGZsrktiC5FmdhzYyPUAMkW5b
	cVDkENAFuzIYiNEsPK3WjneCELf+6hrH79QRGLvwpQqHVxOJEIKZTE2sNp8xcRoY3xafBotpnQB
	YkEW44aDlXRJKg3ohZl/kov8uUAkdyA7et5jT2XPHK/4UA+2Px59DkCmTixmOQsfrU4iu3Z4x8T
	N3+4G0Ct9LzPyCkJ+7OnNQg8Mk4jXgNekN2Wy+r1iZvfRxAsUIKyphgISIfFD83AYPUf70lkS8u
	o0mJpyX6hVRdjhj8P04Hrr8C32+3CnQS8RnMT5ds2TMw1RcXv0/fc9ztsNeV12G8NWcgnaKWSeA
	32jQHMYYiaGw6hm689F7Wc0j8sH9L7vVmVHloQTXSXPyS+aLN4ei7OUblYL5DMbTeBGX5kV+17z
	9/CUYd970v17FJbSVBL0CLIM1HMcjHrxRbWCb1fam00GS2XOv0msJ77cE0jkkHgXrW4snaiOBLs
	f+Om9AP9MJZs=
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4e040bf6df5mr9254940f8f.2.1796896392931;
        Thu, 10 Dec 2026 01:53:12 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm11094169f8f.20.2026.12.10.01.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:53:12 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Chuck Lever <chuck.lever@oracle.com>,
	stable@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>
Subject: [PATCH 6.12.y] SUNRPC: Cleanup/fix initial rq_pages allocation
Date: Thu, 10 Dec 2026 10:53:11 +0100
Message-ID: <20261210095311.1612463-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

commit 8b3ac9fabaa825b7bae850ee7b4580c5cba32699 upstream.

While investigating some reports of memory-constrained NUMA machines
failing to mount v3 and v4.0 nfs mounts, we found that svc_init_buffer()
was not attempting to retry allocations from the bulk page allocator.
Typically, this results in a single page allocation being returned and
the mount attempt fails with -ENOMEM.  A retry would have allowed the mount
to succeed.

Additionally, it seems that the bulk allocation in svc_init_buffer() is
redundant because svc_alloc_arg() will perform the required allocation and
does the correct thing to retry the allocations.

The call to allocate memory in svc_alloc_arg() drops the preferred node
argument, but I expect we'll still allocate on the preferred node because
the allocation call happens within the svc thread context, which chooses
the node with memory closest to the current thread's execution.

This patch cleans out the bulk allocation in svc_init_buffer() to allow
svc_alloc_arg() to handle the allocation/retry logic for rq_pages.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Fixes: ed603bcf4fea ("sunrpc: Replace the rq_pages array with dynamically-allocated memory")
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Fixes: 88e4d41a264d ("SUNRPC: Use __alloc_bulk_pages() in svc_init_buffer()")
Cc: stable@vger.kernel.org # 6.5+
[ Amir: kernels < v6.16 have the same bug but have no dynamic rq_pages.
  Keep svc_init_buffer() but drop its bulk allocation and add the more
  accurate Fixes: reference ]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
Hi,

Upstream commit 8b3ac9fabaa8 fixes a bug introduced in v6.5 by commit
88e4d41a264d ("SUNRPC: Use __alloc_bulk_pages() in svc_init_buffer()"):
svc_init_buffer() does a single bulk page allocation without retry, so
under memory pressure starting nfsd threads can fail with -ENOMEM. We hit
this on 6.12.

The fix was not picked up for stable because its Fixes: tag points to
ed603bcf4fea ("sunrpc: Replace the rq_pages array with dynamically-allocated
memory"), which is v6.16 only. The bulk allocation was added by
88e4d41a264d, so 6.6.y and 6.12.y are affected (6.1.y is not).

The upstream diff does not apply, because it is on top of the dynamic
rq_pages rework. In 6.6.y and 6.12.y, svc_alloc_arg() already allocates
rq_pages on the first svc_recv() and retries partial bulk allocations.

To keep the backport small and close to the upstream fix, we keep
svc_init_buffer() as a no-op that returns true. Like upstream, this
leaves the rq_pages allocation to svc_alloc_arg().

The same patch applies cleanly to 6.6.y and 6.12.y.

Chuck, could you ack this backport?

Thanks,
Amir.

 net/sunrpc/svc.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 46a95877d2deb..538ba612059d8 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -638,22 +638,12 @@ EXPORT_SYMBOL_GPL(svc_destroy);
 static bool
 svc_init_buffer(struct svc_rqst *rqstp, unsigned int size, int node)
 {
-	unsigned long pages, ret;
-
-	/* bc_xprt uses fore channel allocated buffers */
-	if (svc_is_backchannel(rqstp))
-		return true;
-
-	pages = size / PAGE_SIZE + 1; /* extra page as we hold both request and reply.
-				       * We assume one is at most one page
-				       */
-	WARN_ON_ONCE(pages > RPCSVC_MAXPAGES);
-	if (pages > RPCSVC_MAXPAGES)
-		pages = RPCSVC_MAXPAGES;
-
-	ret = alloc_pages_bulk_array_node(GFP_KERNEL, node, pages,
-					  rqstp->rq_pages);
-	return ret == pages;
+	/*
+	 * rq_pages are allocated by svc_alloc_arg() on the first svc_recv(),
+	 * which retries partial bulk allocations (bc_xprt uses fore channel
+	 * allocated buffers).
+	 */
+	return true;
 }
 
 /*
-- 
2.52.0

