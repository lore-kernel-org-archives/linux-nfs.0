Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124123;
	b=ETY/dqDKgLuvD5LUt0aZ+RytZBBNMxcDyv5qkAR+uqe81JqQf+OSBT3//y5BGX3W5roC
	 BDQNbgWa+gXqeUz1iJMBuIS1INlwK7nc2ATrbZ9Anqy+8OJgYor3LM/mUy5KoCtqapSec
	 NLf4h0cuPHIhg1VohQ+R5l9ePUNePqcvph8ok52pdiygMJXImpfUkqkZx9y9l99ReUeoG
	 ySyhJwScoJRVtce6vK//PBDz/7/eC6GEU82E6SzZDLC7A6gseiEeyG8LTWvNZvd2vbD7G
	 EibkIOsre3UEhyQApneqgcKMjQE/QX3y73yngWd2Y4CEISZHkSFZA8UeIy87piwgI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
	b=Ygdl5EliHdLrd+QpFxfjtGwsahKf0OveFBxV/WjLqe69eEMQ72mATaJgqrATJKm4X6iV
	 SjC/s9eu22Y7g7WnKrDJrl6ffePQ+Qf3OOgeUPcVZCNtOEhPMwa6EZfxiAUqLz+tYlVeu
	 thbJYWLF8LoBE7LE32oesmNwULlZwO/Vww/i7rVQzy/1ZxxdL9kd10COxMdQXy2JHtPKs
	 13D56qFh6Bf/95+j08kGjcL343FgHXvwizMDTyjJRnW0o4TgaaCmfl0YOZJaJDsE9mhNA
	 qJ9In7Lam8jXYlmGHjZfVzZUHNXSkQ8FhTBdK+SoKkdC+Nf0hkb2PO4SfThqK73xR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EPzjgMy3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C363606A33E
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C363606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EPzjgMy3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so7389814f8f.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124121; x=1796728921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=EPzjgMy3RiPShdHjE1wdb3+6LFNtiid9AElNGd/KWwReyouG7moP9/fBQiaURxRo/O
         Pi0CX5FaP4Cow5yxpS8p6OkPkU40Oa29t6WKwFKa/KXi30l3rD4Udzgte7fSWd2isAFY
         zrqaxbcMP+7D2QT03upk6bRH2Wip7cLkIno6GezwWEBSiDz+MVCCJ3wI2vxsntQEMCZc
         jVLCzkEOY9MiY0wjkIMqiT6n8bmfO8xXh1KxFvMB7JcnUcoWSWIAhVaD7FLG6U9GufTX
         Q8zTzX1TcSJUOEH6HpLIRtCmhPF3OtraAz7ZyipLMPw1PvUtDnV5cOKhqftjy62sLgV1
         a45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124121; x=1796728921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=PCnvcyIsXqNwVNbF4iZsnTluLXbWjWpLrk2/nB0y72su6NybSF1cKc9LoRSdwEicqd
         zMe4NRl4n7fVUSByXPiJ1k8o+HO3wNKxE5bPrqLyiRyCOKzo2DG5yxpHvX+QfU5+UyCh
         xLm9xqknxadsDlZx0MErS4RA+KOaJRg47FwdlrhcqD0uxhZNRP/wMDM9nxUAoK7fFerf
         M3//YMGEZzdAOejyL8iwliNplHR1OJVbod85bWgoxpSYpsAxekR3ryPYvS+VHSW33a+Q
         fZNlnp/LviSZOM/Zhf0nq0Br8NQv+3493z/bVzFoCOnXo9jELHvzuNI+9bT/yDI+XhMs
         0jZg==
X-Gm-Message-State: APuU4Z/CLexnsRQtcy03/j3ebq1jXrIEyJttdNu1WdZMLPhv0wuXkxr4
	8Dl+5fRXZ6Td+wDkplmiz7wyNXvQweFaBaulBgZmu1c2TqDpPr44gvKPSEYBWQoKae2h3oQHl3T
	kzrpF
X-Gm-Gg: AZFdTZeztDsZKfkbPJfLBQvs3QaNL3jGmyG0ZrKmT65ACzEA1LfMlpvaBBqdaPpgemw
	OUuix0mk47g9hlcZD9W2Hid6hof89/zwmwHBhsWx7e5NGtNMplKTp6iXy9B3/wy6pmtuJaINSt2
	KWaA3LxwlDqee7LlLjbWe6HRSW0IzTfysciN5oVgumJM+Zgljv9GTBzSGDRQtzM3NmFI4CKxCAL
	XPwEKG9dCCsGxvh8UqvD9Q64XzhahTsfstrbp9nX1Mvs87R8yfGPElniXbieeRcYccB8Qxe0V5N
	OdPeXMejme16Rs1wzhKvLuFwdAp3r00fOzAX6/gWA7eHOlxqBH8ePsKF6BBaqhK3UE8K9l/UG1K
	mG1pKpdBnAq+xqaPp+CdBEr90i8/YUd5YTnsK6BOMZ3RNt7moL+lKzPAW2yi95q4AsM2EwT5FqO
	5JKDwFSQ/Ri4j4tnGzszbcjxxAWOg9qK3vIIxZCdb4s1wwJbwLG9Bq+8FNFz4vAkF8+JgT3xdeE
	98MUvRFWPaWHIGnnDIzeC0j6UV1LRvtj/+FnUx8ZTjhyqEi/OFfbw4TLEOnDW8n1WlXU1f2PABG
	hlmsY2oqug6tsJ/C0pmkcXN7Dr0jygf5mdpiMq+iEftleBOIlocDLShTJg==
X-Received: by 2002:a05:6000:26c9:b0:4bf:2f73:2b55 with SMTP id ffacd0b85a97d-4bf2f732cebmr27710599f8f.48.1796124121460;
        Tue, 01 Dec 2026 03:22:01 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:01 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 4/6] nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
Date: Tue,  1 Dec 2026 12:37:17 +0200
Message-ID: <20261201103843.2855815-5-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

nfs_file_direct_write() ignored IOCB_NOWAIT and blocked unconditionally
in nfs_start_io_direct(), so it could not be advertised as a non-blocking
write path.  Use nfs_start_io_direct_nowait() instead, mirroring what the
read side already does.

If the mapping still holds pages, refuse with -EAGAIN: the invalidation
that follows the write cannot be done without blocking, and skipping it
would leave a stale page cache behind for buffered readers.

A synchronous kiocb with RWF_NOWAIT gets -EAGAIN as well, since there is
no way to report the result later.  This matches nfs_file_direct_read().

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 736af5cf2f6eb..e265faee5f824 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -1111,18 +1111,36 @@ ssize_t nfs_file_direct_write(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	dreq->l_ctx = l_ctx;
 	if (!is_sync_kiocb(iocb)) {
 		dreq->iocb = iocb;
 		nfs_direct_req_set_task(dreq, iocb);
+	} else if (iocb->ki_flags & IOCB_NOWAIT) {
+		/* A synchronous kiocb has no way to report completion later */
+		result = -EAGAIN;
+		nfs_direct_req_release(dreq);
+		goto out_release;
 	}
 	pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 
 	if (swap) {
 		requested = nfs_direct_write_schedule_iovec(dreq, iter, pos,
 							    FLUSH_STABLE);
 	} else {
-		result = nfs_start_io_direct(inode);
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			result = nfs_start_io_direct_nowait(inode);
+			/*
+			 * The post-write invalidation below cannot be done
+			 * without blocking, so refuse the request rather than
+			 * skip it and leave a stale page cache behind.
+			 */
+			if (!result && mapping->nrpages) {
+				nfs_end_io_direct(inode);
+				result = -EAGAIN;
+			}
+		} else {
+			result = nfs_start_io_direct(inode);
+		}
 		if (result) {
 			/* release the reference that would usually be
 			 * consumed by nfs_direct_write_schedule_iovec()
 			 */
 			nfs_direct_req_release(dreq);
-- 
2.56.1

