Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406130;
	b=A9oiwS6aMOf9spNDDNzbfUtMta1tpUmQ86wboKYMmpo6hgTw0dj+s1Vm22YMCxdnN1H6
	 lRcYWb1NZMHKbQpqiCf19RL+KLO8groNYIyfN8Gqv4JDnzbYGufgZxViAIM8qS0FAU1Qg
	 aQWWByuURFIJAZQxXRwuTxlpYj7dcEjntQsFdR2I8bbz//yUoA9yJZgqsQU+pBLWJIDJ4
	 8zIQEOchS3n2WnIOkyfhcfQjC/YBDSyGJgOAU8sKss1egAlG29prGrgO2lL9hQSV2O+R4
	 W8F7iVOz3EJglFVWG2or7T/7cdozZSV+XM08q1HXo1IFOgI6lmQ6eVfvmpTVdWaAhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRC4JKjeEunbUpaeJqb+sQRR7ZLhemdPN5WDOUni2EU=;
	b=FAvl5ur6ct7Wpl+Nd/vSgAmeYAD4kbeQBve8Otj4NkkfOQL3XBQSGoiqgdygnwAkafXK
	 TNw+FgmJx69n50f+6b+d03O6qSeewptP3ZJ7IEY+5Uy8C67St8lr7+Ae5K9DcG+C+bP81
	 1NsyUAWQxzN8nyMRm5NYdXlNtw6XbaW3kSyia8/wiQY3cVn0+1zOlY41msZi7TrUTJrb9
	 DVhS0p5WIRqGUP4VVWI+Jkz4/tktpFYTp3GlzPfYwOQn29F/KcyXDr/EN9bpJSZ4taxfU
	 jvBNsGGIKvMhf5OV7b4H6JBSxoTDBTr32oAgx4V2AsUSMvD/LZWPfMxpdJ9g8vQmjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="djwx9/Id";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCC4606A32C
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCC4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=djwx9/Id
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4877837890fso522632fac.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406129; x=1797010929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRC4JKjeEunbUpaeJqb+sQRR7ZLhemdPN5WDOUni2EU=;
        b=djwx9/IdlPym181y72wBjTGRDd9qluLfNQh6wC7+8ZkdqxMhdy/ymEieH928RZZCQP
         Z1NzS1+ah/jq5X7LPUPsG81LvY3KBSwWttwV+6lM/d7qUofIGhX7oabQ0eoggXOdYcMb
         UeV0hYNEetYXsbVNci5254OlqMjKHNd4GIBS+FyW7EeLbOB4wRaz9Hm7uIktbpSaz9S+
         1TRXSK9n96Iw5QV+GDAUlEpVXrjwfzTVSq2/3fApf4EmUlJHfKhdduU41xSesBtTQfzi
         VNQBODAxdw5jBJefdustVk8UFuHLCcRGzvQ5uXJy2pIjR42KWv8mUHey6P2+2ojE1M4F
         zZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406129; x=1797010929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRC4JKjeEunbUpaeJqb+sQRR7ZLhemdPN5WDOUni2EU=;
        b=xrzM0vHUQSEvl5oPhgVXcIhmczehFOgLTdMtHjo5ZkA9qFPdLXj7+SsHoxpRXpntU+
         AclgPWmTeIaZFRavwKDCdTB1mdOrc6b9vEMUvnQgWfQJE7Gf/IVT9iiEi1wFenqVpYUq
         PG4Rw9QRiiq0mLLWnZN5JrliLBpqGWOOANMQvhjqz0jbm9Gb6aAhSOODBCKoyGZxvw7T
         3BawjDwgzMKyQaE/xkeQFKP2ujFrsQ2usGpvy4ILYG6ueSXTc5Ay4AFNRKorMHYxz5mD
         ypLgnCVF0LyMmN5naUqaZYAa21eagLB9Z4U8nasPlrlTdfok6Cm1kmW60lC6GJTJsnW9
         vbUQ==
X-Forwarded-Encrypted: i=1; AL+hErFQnEA/Mv42Uo8J8B6RT55srO5gXZoIsntitN9FZyEs0RzYj0KbSQqM4MbiRzfeKXIJF40Nlr8sseg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/md+oa+mTOKiU/+COf6HzUCQ7nMNR0vY6ycnswfGUMQwruwr9z
	QhF+vTFXcmDdPAKhNjVBO+CJ5JfGejTaWic7Z4vqW15VM+tWrqFOAYAco6FRqiZyBK7i7OmQ8F6
	KzXfv
X-Gm-Gg: AZFdTZdGcCTcsQxeYkmZeCGa86OH1nW/MdbS+zN2f0v3r3tpaYoONXcjuPf9AXjZZBm
	QfrB6Ed+RWaa/fdWSFWi5LYtQrCppmtYl98FIfQSSyVM73OczaBlacO7bXfxqmqMpBDMOzDqjKZ
	hDEjjAHfYKpfMVj1tRtEuGb0a0qKAGPKTEHIM/F2NQ3f7jkkGSqceyHOm9C3lUaxkZc5GXNdRPR
	1F3mPJ1ENlRunFEF3I6brEtT/ZjmTUuGyb3JCk1reF9WjXGF9iCAP796GNevZW3YStrwrjMQaDB
	Ehdewb0HQCUXusXTVaD9At70rGzwXCs0ErffYtFDiiHZvQlIvxE2+axFYaj6CUfotHJ6yTomy2k
	NVPHqmUmjnMH/L97th7DUiz+CNn1IZlYDzmoT9c/BQHFcMl1rDR8XRskzCZRcv9eFeTMw3/wl6s
	mnsTJJ91lDjDBJ1SlkoLYp1rAoQOvcC3qbjwliQv5Wv8kwR2F8YPXo+ifk2Le2PxG4F5KCkowNf
	HXEn8sqGVh8QiLxz2BWw+6zldHIqkQcLuA7tuS2snf0B1gfUFh2HQCmt3lkwtzYFcu+jNwJ/Sso
	zUJvTgs2OMV1WX60+FyAZIToKjlAKn3PhZkxbDP1HFCDvc8tMq+gX62VQYSP+nnSrwiqBCLr
X-Received: by 2002:a05:6820:a791:b0:71a:fa4c:efad with SMTP id 006d021491bc7-71bf20638bcmr1639791eaf.46.1796406129423;
        Fri, 04 Dec 2026 09:42:09 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:09 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 03/12] NFS: send every mirror when one of them can take no more
Date: Fri,  4 Dec 2026 12:41:54 -0500
Message-ID: <02881de34036f99e31c04d5af08161208b1719b4.1796405840.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796405840.git.bcodding@hammerspace.com>
References: <cover.1796405840.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

When a request doesn't fit, __nfs_pageio_add_request() sends only the
current mirror.  The other mirrors keep their requests until they fill
too or the descriptor completes, so a pg_init for the next request runs
while they still hold the previous ones.  If that pg_init has to give up
the mirrors, as flexfiles does when the next range has no layout segment
and its write falls back to the MDS, the requests still queued on them
are stranded.

Send every mirror at that point.  With the same wsize on each data
server the mirrors fill at the same request, so the copies go out
together and the next pg_init finds the descriptor empty.  With different
sizes a mirror may be sent before it is full, or with its copy of the
request that didn't fit on another; a later pg_init can then still find
a request queued.

If the current mirror asks for a retry, leave the others queued: it is
recoalesced first, and the mirrors are sent together when the request
that didn't fit comes round again.

Only the current mirror is recoalesced on this path, so if sending
another mirror requeues its requests for a retry, fail the descriptor
with -EAGAIN; error cleanup then redirties or requeues the requests of
every mirror for the next pass.

A mirror can now have sent its copy of a request that the current mirror
goes on to refuse.  If an O_DIRECT write fails there with a hard error,
end the write's count at that request: its bytes were never counted as
requested.

Fixes: a7d42ddb3099 ("nfs: add mirroring support to pgio layer")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c   |  4 ++++
 fs/nfs/pagelist.c | 39 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 77df7e3b8224..274ed8aabb78 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -937,6 +937,10 @@ static ssize_t nfs_direct_write_schedule_iovec(struct nfs_direct_req *dreq,
 			/* Exit on hard errors */
 			if (desc.pg_error < 0 && desc.pg_error != -EAGAIN) {
 				result = desc.pg_error;
+				/* A mirror may have sent its copy of req */
+				spin_lock(&dreq->lock);
+				nfs_direct_truncate_request(dreq, req);
+				spin_unlock(&dreq->lock);
 				nfs_unlock_and_release_request(req);
 				nfs_release_request_list(&nfs_page_list);
 				break;
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 0bb18acaf872..0a7b140c0e1f 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1202,6 +1202,43 @@ static void nfs_pageio_doio(struct nfs_pageio_descriptor *desc)
 	}
 }
 
+/*
+ * When one mirror can take no more, send every mirror: with the same wsize
+ * on each the copies stay in step, and a pg_init for the next request finds
+ * the descriptor empty.  A mirror that asks for a retry is recoalesced
+ * while the others still hold their requests.
+ */
+static void nfs_pageio_doio_mirrors(struct nfs_pageio_descriptor *desc)
+{
+	u32 cur = desc->pg_mirror_idx;
+	u32 midx, restore_idx;
+
+	nfs_pageio_doio(desc);
+	/* A single mirror can have a nonzero pg_mirror_idx (flexfiles reads) */
+	if (desc->pg_mirror_count == 1)
+		return;
+	/* It is recoalesced first; the mirrors go out together after that */
+	if (nfs_pgio_current_mirror(desc)->pg_recoalesce)
+		return;
+	for (midx = 0; midx < desc->pg_mirror_count; midx++) {
+		if (desc->pg_error < 0)
+			break;
+		if (midx == cur)
+			continue;
+		restore_idx = nfs_pgio_set_current_mirror(desc, midx);
+		nfs_pageio_doio(desc);
+		/*
+		 * Only the current mirror is recoalesced from here, so fail a
+		 * retry on another one; error cleanup then redirties or
+		 * requeues the requests of every mirror.
+		 */
+		if (desc->pg_error >= 0 &&
+		    nfs_pgio_current_mirror(desc)->pg_recoalesce)
+			desc->pg_error = -EAGAIN;
+		nfs_pgio_set_current_mirror(desc, restore_idx);
+	}
+}
+
 static void
 nfs_pageio_cleanup_request(struct nfs_pageio_descriptor *desc,
 		struct nfs_page *req)
@@ -1263,7 +1300,7 @@ static int __nfs_pageio_add_request(struct nfs_pageio_descriptor *desc,
 			/* Can't coalesce any more, so do I/O */
 			nfs_page_group_unlock(req);
 			desc->pg_moreio = 1;
-			nfs_pageio_doio(desc);
+			nfs_pageio_doio_mirrors(desc);
 			if (desc->pg_error < 0 || mirror->pg_recoalesce)
 				return 0;
 			/* retry add_request for this subreq */
-- 
2.53.0

