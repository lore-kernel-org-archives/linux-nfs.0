Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734712;
	b=Jc5nqj7qFql+Gzt0LPqcIi3B0F6DOhqFXwBcLMxIl3CYBv3UlJ5RZh2UDUabMx5t4Nyt
	 H400fzdmnEsnPHDldOLu76VFlGfNmvhgeMOS4irx3UYag0snyWuH7BsvHqkdUQRBst7cm
	 jexi4GMDl0g709DS60ZEfu+gZSdHTL+SdhrHWmT1ypPaFqGtrF3wKJ6Oy6SzHwg2RhFTf
	 FORKQoawmFcf8eF4hKIs+9JeNZfhSvxqbirbyKWl28XsXn0bClLLriM/L6kHGFts6wXeO
	 YVsnFqhKtr8llLbzaDyffTEhWp4CDaeXm8gxpEoQLkMfPTUgQX4APON2MvetmQtG27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NzbO2Q+n6hMMbBqCOXRZBT/DS5dy+G7trvcNZNWuhuk=;
	b=HhtCysSmxy5+E/JRB8UMexqlUswvXziaQK3CZjMPS3fGyh6I283wH5iXo57ZHpzwdgFb
	 boSi6VBjJkxKgo5HQN1drsliHIgFD9enR30nWeYg8WNL7uEd8Xj046SNVd6VRksRLTcZv
	 x/QRoBUI2a0Hl0DZ3ZQcLPK0lsTZ2UzpRBqKmEo7+SvjqrG+UmrEH8g7i2/ObFo8e9iDA
	 sZ2vEcFbvZmTfP2yWOoYJBavVhJ69ayJi2awWLQKqbevPyed7MamnG6TBvGceU20Gyvre
	 iqMZ2IZ3U2hJjPzsENOpLtITQGLKt+xDpaTWjtddWXwvMb0jCdCtAZ0S0EqDp/d+BdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Cmwz6wc6;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10828606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10828606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Cmwz6wc6
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-847ac7ccd85so2369460a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NzbO2Q+n6hMMbBqCOXRZBT/DS5dy+G7trvcNZNWuhuk=;
        b=Cmwz6wc6bTmZzMOgk4bKP+yS/2jef1uMzfa3bWYAUpsIG8SvPj8ci98gFH4vjBdMyX
         dMZnueXN3WQ4ua9GWfss/H2KjP7Et9YMAhph183buHd2+Rvvxivn59uH63vIG5iX+dVD
         NW/5yL5nhOUtxkPgY2S17AZ8oxGv/s1oRHCiGBfSdz8vbdPzdNlDAVIXR35S0CbYolGL
         EkCMYinMwktGi2evXwTDTlLPkr2FqY75eJm8wjKP9c5Ug+4hSI9gvzsJsy6ih7g6GdY1
         Ct6oTXEZ7IavvYVNbMktLwuB3BffssQIRzsjyQl/RwK7VpPlrJmnV2nHQy+UjZDIJ+Hz
         0FZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NzbO2Q+n6hMMbBqCOXRZBT/DS5dy+G7trvcNZNWuhuk=;
        b=WKWlM04KwfjN4F0HQY0lBR9FbzXKMT+Qyg27idI0Egc4CM9Dv41vyZSN+D59Gu1jEX
         J1AZRk2GzY6e80ixF1mYje8NUaML1CJ5SMiE83NCWl73kvdH3xBchC/d88cagbMInvkl
         FDbsLulCLXflnvmM6SnzYrI1qOzffLhKERo7H1yOKiLDXtD0G30dWyMiNEygqf3PKuf7
         VylRPP1jGmEjFjDRcxvhOzGtz+VMeHn3JhZpZYal+QavDVHfX4ktu1tX36F32O+vRVwx
         0EYQ5PVsZdjvyG2JScgrDDJ8rDnPS9TFNELInTt0taQMhRjfpCuvQIYdHw/PUaPXDyXp
         NLVA==
X-Forwarded-Encrypted: i=1; AL+hErE5LnadD/45uJKwltwmYKaKfCCAtQY1g96yvojd7tLoL2Eyjp1S4jwfmRYHppWDKMTvnNJ1bs72fRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rYFq2bbDT+wOzU5y+ssI3je2qXZQXr7Ye2ijqgUThg0pIj613
	FWSEgC8a1AicJO/tMbZ4qawSoLxErLBqQdv7KxUDR7UlvRLzUKmXNdBeN1BNSnwu88d6fypaJKt
	HRxuM
X-Gm-Gg: AZFdTZfgapUnn0Unm2YZJsf2blKAsH/wO+EOwierwNDqbwQr+gPVkHmdxhXiIrJvWum
	P44Y5gR3OzPU9TiHtbeYGItPhc+hk7ze1jSStGYYweqDQ4giOYxcm+xcwzhUeV2ZpdnqHogZUZa
	9epRc2L+6P+WdMxidgV1ndSGuEY+lzcbdZVp4M3II6W+DSmentfj1tSy4qc0fALJlvgxLMGi8yU
	hnRJ/+OTgUzweoixX7iTVwG7LhG2TGcqm78RHF9AIYjh6rJ2K1HW4YUPJv4LJlHBr5ogAyI18cn
	hHm7FnkCNJFrTssS5LRTmwp7Tl/azFLSOAxwLIyJ6KL/l4VpWKR9yzKFgmEtd6WQPYw9Ul9O79K
	ujYNy8rqURzWytWquDLeSidUTh+9lqS3I8wm1NR+cd0aIYPCEhZVKJkpU38rOBGP9uc+MzxQ63x
	o2VE90EEcKcdTrjEqPR5ZWGCynMJMlgMxbGjGclyViWgJCleF4rT6aVvNmRk0RH6JiBIXhB3PE5
	qyZXBDx9Q/5wDiJ7IS3P2L+7uWCHzIGbI6GreBV5dDufzSc5YYDYcFYCqr/33zXy6qiR+U7m+zV
	mLFVY2r5k2iPmlUcjcBxViUCgxMb4vFayAkde0OOCIyOuh6wqHX9VPvxuaqCwk3x+xbsu8XD
X-Received: by 2002:a05:6830:2e01:b0:862:ba3a:f061 with SMTP id 46e09a7af769-863f89abb43mr12436157a34.7.1796734710879;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 05/14] NFS: send every mirror when one of them can take no more
Date: Tue,  8 Dec 2026 07:58:13 -0500
Message-ID: <e093f43054c721289e7f9b47e51257f2dea16cfc.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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
end the write's count at the bytes counted as requested.  The refused
request is not among them, and neither is a first part of it that was
split off and sent before the error.

Fixes: a7d42ddb3099 ("nfs: add mirroring support to pgio layer")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c   |  7 +++++++
 fs/nfs/pagelist.c | 39 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 77df7e3b8224..1260679ba45e 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -937,6 +937,13 @@ static ssize_t nfs_direct_write_schedule_iovec(struct nfs_direct_req *dreq,
 			/* Exit on hard errors */
 			if (desc.pg_error < 0 && desc.pg_error != -EAGAIN) {
 				result = desc.pg_error;
+				/* Part of req or a mirror's copy may be sent */
+				spin_lock(&dreq->lock);
+				if (requested_bytes < dreq->max_count)
+					dreq->max_count = requested_bytes;
+				if (requested_bytes < dreq->count)
+					dreq->count = requested_bytes;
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

