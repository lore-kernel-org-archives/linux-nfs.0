Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707260;
	b=PEcotUCeBtYTCIc+w/dsgyvH3zb4QzvY2KoX+H2yp1/yxjOGWc+G8pp9hXAphM1klxy+
	 cocKAlp7X2qxSa6FHHq6ulHdSaO9XFOdJBemO9AUkype3GMYPpkKizDDrruzYUq4XraCX
	 Y3GBwRKUyb8jT3kD+Ua3r4OgwllZYpHe5jO4gjMqpJw/Ufkiohm2cUfo/UchRa7JH+Up0
	 Z6q0gEhKNlMN1v2+8B48JPSR/ONak+O9OdxVFpTvfYKVap3qbX8cdzyDST25aACBUIYvW
	 jJBO/XjvMRRDGt/DEMPIe+qsfQ8CHx/4erKmiMLaDF9EPdxBUP9ZE7ddjCatJCOZ6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ou+l687lIYgE0s6BJpWIO3HMZCbcbmeujMYdSJ5UwI4=;
	b=mjHclFdP+ah6LYj5s0QygtBx5+YeBzOnnJcWgLi9L2g6P4vZdimLE6Z3dZSJLhNJpoyp
	 qR4+xhWAw2yUYXpXh4PBT36+ZE+9iCoIdCV5fom90vMf1tO+g80b0JyteJKkOFvoCyYvu
	 HvAvg2QOmNVwc9/c7cLm/W42p359/1koHl9iUry18rFkbbP1H0qH6xLZX9GCJITP8mrOc
	 sg2I09Fbk6aoxozjuT0mJ73SmsujlgZRUX3dXPNMr6WhmZLtsbep1hhejpl/ZtRcwND1t
	 GqmhZPOw6MGO8p3Awv3zHK+JnGluGwBUvPePpAOnj0+6DQn3zi2pJrKZg5I1vEcqK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK+XOWu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B14C606A32F;
	Sat, 19 Dec 2026 19:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK+XOWu3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2696D1F000D9;
	Sat, 19 Dec 2026 19:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707259;
	bh=Ou+l687lIYgE0s6BJpWIO3HMZCbcbmeujMYdSJ5UwI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WK+XOWu3FU/N7dV+57AlJSBlh2bY9NtvMR4s8MXoKvXN72364PFiJR5RHhYg2RR99
	 OzTiRHioKsz+OTrWrqEeUPGFVyA4JKs6wQTZ88qUhO/iZdrUn7XzqRsLY2o3Y73LiX
	 Gol2zucDrkvSvOC7EgA5mRMWE/AZo9LB1pJ57tbefTt+F8iU+UxYov58UFik5l2/yf
	 /SWkLxIgFqzO9CnAYATRZz00EziBoxg5vzE8YWWldHi1U/ZXIjDKYWfCwlZJ88vl47
	 Bgz+W5JqwUSjocLOnGK3Qqe8Jwk81zdP77E25XymltRuJjA9a4yZ6Kb3U7+gqijWHN
	 hnJd4mSkrGdRQ==
Date: Sat, 19 Dec 2026 14:07:37 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aybV-VcjXdxKfNNf@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>

Can a maintainer please pick these fixes up for the 7.5 merge?

Thanks,
Mike

On Mon, Dec 07, 2026 at 11:05:41PM -0500, Mike Snitzer wrote:
> Hi,
> 
> These five patches are the fixes from the DONTCACHE series: v13 1/7,
> 2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
> keeps partially written folios for subsequent writes, is held back for
> more work.
> 
> - 1/5 moves code into a helper, with no functional change.
> - 2/5 fixes 88d6f128d06d ("mm: track DONTCACHE dirty pages per
>   bdi_writeback"), in v7.3.  A cached lookup could subtract a folio
>   that WB_DONTCACHE_DIRTY never counted, or subtract it twice.  Once
>   the counter is negative, the DONTCACHE writeback kick writes nothing.
> - 3/5 reports WB_DONTCACHE_DIRTY in the bdi debugfs stats.
> - 4/5 adds IOCB_DONTCACHE_NOKICK: a writer that syncs the range itself
>   does not kick DONTCACHE writeback.
> - 5/5 makes NFSD set it for a split FILE_SYNC or DATA_SYNC WRITE.  NFSD
>   takes IOCB_DSYNC off each segment and syncs the whole WRITE once.  So
>   each buffered segment kicked writeback for folios that NFSD's own sync
>   was about to write.
> 
> Merging: 1/5 to 4/5 apply cleanly to each of these mm branches:
> 
>   mm-unstable  22fab53b81ff ("percpu: skip sidelined slot in pcpu_balance_populated()")
>   mm-new       6855c02e7d65 ("mm/memory-failure: don't leave a filtered HugeTLB page poisoned")
>   mm-stable    6cce17ffe54a ("Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging")
> 
> 5/5 needs the NFSD direct-mode changes that are in cel/nfsd-testing.
> The five patches apply to cel/nfsd-testing at 02b8b9287718 ("NFSD:
> Raise the DRC's maximum cached reply size to 512 bytes").  Each patch
> builds there with W=1 with no warnings.
> 
> Changes since v13:
> - Only the fixes; v13 4/7 and 5/7 are held back.
> - The NOKICK pair, v13 6/7 and 7/7, is now 4/5 and 5/5.
> - 3/5 drops its Fixes: tag: it adds observability, it fixes nothing
>   (sashiko, https://lore.kernel.org/r/sashiko-outbox-251237@kernel.org).
> - 5/5 sets IOCB_DONTCACHE_NOKICK only with IOCB_DONTCACHE (sashiko,
>   https://lore.kernel.org/r/sashiko-outbox-251241@kernel.org).
> - The messages of 4/5 and 5/5 are shorter.
> 
> A narrow window remains in 2/5 (sashiko,
> https://lore.kernel.org/r/sashiko-outbox-251236@kernel.org).  Some
> dirtiers do not take the folio lock: mark_buffer_dirty(), or the zap of
> a page table entry.  Such a dirtier sets PG_dirty before it counts the
> folio.  If writeback cleans the folio in that window, it keeps the dirty
> tag.  A cached lookup then finds PG_dirty and the tag, and subtracts a
> folio that is not counted.  v7.3 subtracts on PG_dirty alone, without
> the folio lock, so 2/5 still removes most of the drift.  Closing the
> window needs a different rule, such as clearing dropbehind only on a
> clean folio.  That changes what a cached lookup does to a dirty
> DONTCACHE folio, so it can follow separately.
> 
> v13: https://lore.kernel.org/linux-nfs/cover.1796367526.git.snitzer@kernel.org/
> 
> Thanks,
> Mike
> 
> Mike Snitzer (5):
>   mm: move clearing the dropbehind flag of a found folio into a helper
>   mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
>   mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
>   fs: let a DONTCACHE writer that syncs the range itself skip the kick
>   NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs
> 
>  .../filesystems/nfs/nfsd-io-modes.rst         |  3 ++
>  fs/nfsd/vfs.c                                 |  5 +-
>  include/linux/fs.h                            |  8 +++-
>  mm/backing-dev.c                              |  6 +++
>  mm/filemap.c                                  | 47 ++++++++++++++-----
>  5 files changed, 53 insertions(+), 16 deletions(-)
> 
> 
> base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
> -- 
> 2.52.0
> 
> 
