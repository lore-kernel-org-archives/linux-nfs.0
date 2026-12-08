Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702756;
	b=evS2ogfUKraFCbTLReYuXal3M/rs++9l9IGKxyXyFR4CTMQ2lFPQ7OJ54S6hvRZiDGuh
	 zoMuVqqacc353KLXgKA7qzj3f37tJReY5P3NZNM2wf2oavO6c0GJnR81K0rpLLikCTIrX
	 YZ/oOaLgpIOfi3nXXvFi7Ot98eVNuOlVOS+rW7b90xB4Z06pO60mbhffl56xMKP9rX+L6
	 lWbm/+xmTH/kBxJmFR0WTqyPe4RfSaHgxXPTt1CJ40PFhZb7CMZOoz/GM/KiYaNCq9f5g
	 r7OKdtMnWwSOzoZb+zY1aTrjBLR2tW3PbIn8CUB/P2+MUYVeQrZqEmjwTy2DLA58asA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rLJAafYICZUhw70TnEwiMlngkDDUwxR/x1cUky2khq4=;
	b=wJi0p/80rWJLt0Y4KA4JX4UM8WqnRYJnNKFMz/64EFbf3RvolrWh3t8yzPVfSMBOqxZe
	 s/ghd9dfOHavRia1Sm5LNcbwp/BeazBvzSVVA7dS71FQXE/NEP5CnXa5wIH/DXl+LJCxq
	 PEVeNjFY80yLrXDQoHydLMIe0HJoN/eQTYWYyuSTG5YQcL6X3653pBBV3CJthCwGlMPKG
	 OmQupbatMRh2VcI9LSkM6flf6l/3H1czHOyV+fPB7q+mUgOEGW/ipvSw6ps1XderZOCsg
	 Pjr8guTXItaluet2xpkFjvtJNbIoxnubjrsvSrBgA/bPK8vS97jw3rRQVWjbkCxsMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BFe/S6Dz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D374C606A338;
	Tue,  8 Dec 2026 04:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFe/S6Dz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5881F00A15;
	Tue,  8 Dec 2026 04:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702756;
	bh=rLJAafYICZUhw70TnEwiMlngkDDUwxR/x1cUky2khq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BFe/S6DzhlJvcWM3clEs0SnYY059zdwK9ZICieAGX7sBcPNN1MPGuVbId0PbZ3Dm7
	 Y9CGsN2IfYVX1RQuvLQIWqqL8DAsfjT+6L6AEG3FURPQnWLP1K4hNWfOjko8Dk6xFX
	 gCrB6TzSnfUZSSJOy/AaPhWJIOPLer4y1x30JFxq11UfIGjYj/S3fu5JjbarxQyee8
	 yUiqwUgm4uxCJXe1AG7fV3DDpMpK/dx/pKAn2Lezq5Fp5Nuk9N9AeFhd/5nf+afMzS
	 LrMRLmXawZzs5oxkl+4Ubz7/PhDrekzStW70SvIq5ipG1oatQJ2tk8v/6N3Zx7/8bl
	 al2Uy7YvGFd8Q==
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
Subject: [PATCH 3/5] mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
Date: Mon,  7 Dec 2026 23:05:44 -0500
Message-ID: <20261208040551.94273-4-snitzer@kernel.org>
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

The per-bdi_writeback WB_DONTCACHE_DIRTY counter drives how much the
flusher writes back in response to an IOCB_DONTCACHE kick, but it is
not reported anywhere, so the DONTCACHE dirty backlog can only be
inferred from MemFree/Cached movement.

Report it as BdiDontcacheDirty in /sys/kernel/debug/bdi/<dev>/stats
and as WbDontcacheDirty in the per-wb stats, next to the
Reclaimable line.  Use wb_stat_sum() rather than wb_stat() to fold in
the per-cpu batches: the flusher targets the summed value and small
backlogs would otherwise read as zero.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/backing-dev.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..a09c21759fb9f 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -46,6 +46,7 @@ struct wb_stats {
 	unsigned long nr_dirty_time;
 	unsigned long nr_writeback;
 	unsigned long nr_reclaimable;
+	unsigned long nr_dontcache_dirty;
 	unsigned long nr_dirtied;
 	unsigned long nr_written;
 	unsigned long dirty_thresh;
@@ -78,6 +79,7 @@ static void collect_wb_stats(struct wb_stats *stats,
 
 	stats->nr_writeback += wb_stat(wb, WB_WRITEBACK);
 	stats->nr_reclaimable += wb_stat(wb, WB_RECLAIMABLE);
+	stats->nr_dontcache_dirty += wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
 	stats->nr_dirtied += wb_stat(wb, WB_DIRTIED);
 	stats->nr_written += wb_stat(wb, WB_WRITTEN);
 	stats->wb_thresh += wb_calc_thresh(wb, stats->dirty_thresh);
@@ -125,6 +127,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 	seq_printf(m,
 		   "BdiWriteback:       %10lu kB\n"
 		   "BdiReclaimable:     %10lu kB\n"
+		   "BdiDontcacheDirty:  %10lu kB\n"
 		   "BdiDirtyThresh:     %10lu kB\n"
 		   "DirtyThresh:        %10lu kB\n"
 		   "BackgroundThresh:   %10lu kB\n"
@@ -139,6 +142,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 		   "state:              %10lx\n",
 		   K(stats.nr_writeback),
 		   K(stats.nr_reclaimable),
+		   K(stats.nr_dontcache_dirty),
 		   K(stats.wb_thresh),
 		   K(dirty_thresh),
 		   K(background_thresh),
@@ -163,6 +167,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 		   "WbCgIno:           %10lu\n"
 		   "WbWriteback:       %10lu kB\n"
 		   "WbReclaimable:     %10lu kB\n"
+		   "WbDontcacheDirty:  %10lu kB\n"
 		   "WbDirtyThresh:     %10lu kB\n"
 		   "WbDirtied:         %10lu kB\n"
 		   "WbWritten:         %10lu kB\n"
@@ -179,6 +184,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 #endif
 		   K(stats->nr_writeback),
 		   K(stats->nr_reclaimable),
+		   K(stats->nr_dontcache_dirty),
 		   K(stats->wb_thresh),
 		   K(stats->nr_dirtied),
 		   K(stats->nr_written),
-- 
2.52.0

