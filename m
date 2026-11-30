Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055091;
	b=xDu3JPI/8FwMkc2Fax4qPfMlk7I0j8Ru5xUzIBR0myVbuUtohif+XbYQ5jss9+x4dEYe
	 3J2WkkmXd1GxxR6ff5a/FfgiplrtnAj9kdzimRI6vGyoeBFUX0FQoyLErjijm8xYUv2Kr
	 aKqopxvD7+WQKRT0L6H5MXuoxa8XO5bWHcdkdhU0HUZ38AUvl1d99S3DHMNaRIV5nlFd3
	 w6++gTdwZ2jg46wRyJz2RKUcr2lcbmS1SLUrP9DtowkFpu1ge5GeNroVUJWVn1CCNJT3E
	 izgqLfmvrK8oIw3QyFqdgqkitA5CQNQsSM428tal5UrKOdGyJ2iBYbifvq3n5B7bzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
	b=qbuckEdku736fS+Cdlt+JD92kKjrPKLB/dq5geNPalbygL4s202XFdKDj6cDbKj3NfE9
	 8rV5eZJ53JaQn85p4tBn/4U/qGWakyETEa8pjPTcHXExFgX+SviQz2OlHk8E59lFJciSN
	 9RK1H5/R6+Erz3lH6lgWvlcmZTuM+yXzkAJI+1oFQolS2mc7lSq01fjSnBxq9pBb1VVvA
	 lYGcQmnESF0V3sr8JN+HSlpfSprXlVc1pw0M14R1WXpWML620+SLktxg1+kRiV/DtFkA7
	 Hfww1OjD/pUlrf+T3nhNwieqLFlmvdO5XKN96UY1eBJ+zLdwtHlr2463GOnp24IydPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WOcZ8+31;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E32606A32F
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WOcZ8+31
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so13346867a12.1
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055089; x=1796659889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=WOcZ8+31iHBMekjeoGJCGzhU3yuF7qAZIjPOHTYOTDausAsAvcKGrwRmkLOv/eye5B
         pGkX9tsxXRwzACAeTcWVn1y677MAQqKi67oM8rDjNoS0vTy3PGHPoDPiGdl2a9hLSHQC
         fhJkEDRuSDp1V8B7uLNjo2ixAAC6//3eQEG2oB/ihQ5EtlDlu+NfDhT5XdApV/gwPzwJ
         /41p178vdX327vN2DivZAh22aQqGjFTIg1ZQmdQ71+J4qMtJh3QWmlgW5a/ZE67cKtO/
         M+y3XaNlz2UJlk2qsFWGxINxeY+D1R6kf0b9PNW7UcLDBS5zOPgJ8dBWvVq9haTpz5UG
         SuEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055089; x=1796659889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=0H2xigVJg8Z2VXwdb23lsmnX2xdlYmIPhE9077yduJa7WJYMBgHvq7Vc9f71iczMUv
         ab9c6OIUODJGQUAC9nqNxcUR9QlrhDdUliJGjNnV6O5HqTfvp5qHYKjLuqBAii/0A2a2
         yc7JPhPlApgyV4EbiqBmgsPlLBfETvWerrhqWVSJSqOpAnJrRwt7HY5dS7pjodUdhFXs
         54hscnls+yXXFB3jGHbcE7EBTisShiYf4JTc5VAd14+mGbpeeJ8QE5reZmQMwG+7d4JZ
         jgSX2705YpahAFEU+WDw3DZBbWjrTvhVvurJrR8He1JbCxBNjHX1O+kHP8bF/TipYOfB
         rogQ==
X-Gm-Message-State: APuU4Z+5f5ws+zEbNTCpa5IWO+fCnKK1cpLDFrORU4SMr9Y71XPd6qRl
	kHrd7vMQvQ7C3XriiKTL1dbELw3zUlYD/Mz0K+egyy9u91yyBBDQv/Mg8i6Kaq6e01h2/aDHuru
	h1UVW
X-Gm-Gg: AZFdTZc+poyKjamtmsOzhSSw5z63cjhhi75wB9MuUKLOl09rOdIyPUj8YrouG+6PLAE
	d0G5toMygpumrPO2y5kJ4WLhjoIJqrAhm1uscG3LTL+LicymfLWlG/tU/adc6jVRNtPuP4t0qYH
	HNnk4Vz1kuQoEEgn+Hf3uHU3TITSD3ka6xQHcyYVymAh5Ca3A1c94CIsL/Rb7kbsBvffVZziwSw
	supqh5AIc0s1WN9u6u1gel8VeOohenr9U2kWY/cz5vdyZwuDGEZOmlXdAQN67U7aL8Q8AA3ZOf5
	QhlA+83AQoObWMRak0ulmRA5uS+Qi3fARYrddo2QzsJAgDrWEGgVyT+5C8syhLkNyRSOxNDxgz4
	AhRp776r4VwdiD2k/F1ZQig+tWrW2+gtTv6ljXMmiWJ6wXYAr2zgjtkU8C+GOfsD/s1BSCf9sYV
	EnckU20u0W7wBSNR3ImB/QosAjqFtxGHyvLz7QvwHXKr9FeLBUyWDuBKtD/kb4/Zb6rfjiAgUPk
	4FimDe9kIfbkFBbB7fbsXacUlxh/Sy7FjHJHXj2/Uv2VjJgf815cv6Cp6DXTV12mcVszoMYcr1o
	hkRfEaKR3ixL71aiqW59rHsaPtdymeEycoeM7Mp6PiTYPApswxEJnWkoQw==
X-Received: by 2002:a05:6402:2353:b0:6bb:82a:ec5 with SMTP id 4fb4d7f45d1cf-6bb082a119dmr13720849a12.40.1796055087530;
        Mon, 30 Nov 2026 08:11:27 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:27 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 3/5] nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
Date: Mon, 30 Nov 2026 18:09:44 +0200
Message-ID: <20261130161103.1972677-4-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161103.1972677-1-avi@lists.scylladb.com>
References: <20261130161103.1972677-1-avi@lists.scylladb.com>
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

