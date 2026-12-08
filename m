Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702758;
	b=4Y1rpVxzMl/GDTl7Jxu71B4OCv9k4hkuXO7DTyb3Hk5oXPNCaVw/3gDeN1C6zpO7yb/f
	 M1BWX8daTB5n3dcfW+Kw7VeSBElHeb0eNhTOiQmJZItl+zhwi4Wmjje2NgoyexZE/BXwF
	 9aEIRnV38EoN30xRl10Js1j5uRI5XLW5Vwpyi3P6m/Hdq9fwMyF5nnjnd09fJx2AMBKdI
	 Syavv4b55/+jkw1Q/KtUbZQ5QcKyBEvOrkRysb/V4Jcl+p1mXojM3DZpY4O28Pl6DYHv9
	 AlU7z/TCzScXTkvVjtrMypj7aZMR5J80kwsJuz6vVraVT/WJMd1qyq7t1osV667aZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CbUjpq8Tq+oVRD/N+8xVGNAL2UCquEjM371wp56mlEU=;
	b=G0WUw3OX57Ck0puz5Zvb10relu8dNtkThZxqQx2zOgLcl9qPKAMW8OcIQEHSJq/lQrIQ
	 0Jiqxl1a3AEE95USj2QFyfln2HOas9qouwAASuyvpCOfoTgggodzfDbK6IX/q2vTtdWgw
	 M1ffYHJ0kaenc2TZ+2JqkXOE4F8GIJM+KmG4xaENo74x/NrsqPe91+ZNECzqTYNT9ip7X
	 e4XjlliIE6L/VWjSjx5dm//PRt1tNx2MFdkx5kj5cK9qKcmtpOLYGXKEzOdCvHWV+Yt7/
	 SYXn2WNatA0Lffe/TDDoAH2LCL0QtVVfzO3vj4otngCXjIqfk45ceUNlX+YPOnfmyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxV+R+kY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2673E606A32F;
	Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxV+R+kY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED481F00A07;
	Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702757;
	bh=CbUjpq8Tq+oVRD/N+8xVGNAL2UCquEjM371wp56mlEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxV+R+kY1VJ/ftJJQruFVrfKpOIrC/i0EBGDiVOeLEs8Q/w1OaFbOywIQFNtLnDzc
	 4Rq/OsWVgV4zpewGPNSZnkffOgImvElg91Xa3rVXM76K3wJ0cj/3gIR3oNCFoGCGOA
	 TFyHqOpkhucwKe/w8Kd25+9jI9SJ1l7EQHaGvIfJ4yw/3+3xWuDZMTAsDPdmkaOklL
	 Zn66Vo8w+n+wXVulMb4GIQOySoN8FlbqtWN9w/C6dmr+8A6zgLKKcELTIgLRxmF8Q2
	 Z1cI5iIObArp2LbhtvuhTB9zgs/xd7lRmnj4sgiO+S68pHZQnK8mp8wixR4F+B8Rad
	 d2D/MEm9PPz6g==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 4/5] fs: let a DONTCACHE writer that syncs the range itself skip the kick
Date: Mon,  7 Dec 2026 23:05:45 -0500
Message-ID: <20261208040551.94273-5-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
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

generic_write_sync() kicks DONTCACHE writeback after every
IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
after writing several segments.  NFSD does this for a WRITE that the
client sends as FILE_SYNC or DATA_SYNC.  NFSD splits such a WRITE into a
direct middle and buffered DONTCACHE start and end segments.  It takes
IOCB_DSYNC off each segment and runs one vfs_fsync_range() over the
whole WRITE.  Each buffered segment then kicks writeback for folios that
the caller's own sync is about to write.

Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
it writes the range back itself.  generic_write_sync() then does not
kick DONTCACHE writeback for that write.  Nothing else changes: the
folios are marked as before, and the caller's sync drops them.  NFSD
sets it in a later commit.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 include/linux/fs.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5bf..62a1a9859c2a1 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -358,6 +358,8 @@ struct readahead_control;
 /* kiocb is a read or write operation submitted by fs/aio.c. */
 #define IOCB_AIO_RW		(1 << 22)
 #define IOCB_HAS_METADATA	(1 << 23)
+/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick */
+#define IOCB_DONTCACHE_NOKICK	(1 << 24)
 
 /* for use in trace events */
 #define TRACE_IOCB_STRINGS \
@@ -375,7 +377,8 @@ struct readahead_control;
 	{ IOCB_NOIO,		"NOIO" }, \
 	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
 	{ IOCB_AIO_RW,		"AIO_RW" }, \
-	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
+	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
+	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
 
 struct kiocb {
 	struct file		*ki_filp;
@@ -2702,7 +2705,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
 				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
 		if (ret)
 			return ret;
-	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
+	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) ==
+		   IOCB_DONTCACHE) {
 		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
 	}
 
-- 
2.52.0

