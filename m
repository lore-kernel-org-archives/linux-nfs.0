Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702753;
	b=tXs1mlRBTlxBL5/dTd9T9HhFePngOQKeQhK7A2mEXDLaDaw5onqGiHVN8SWEGIIH4vdz
	 twmGmzoM8lS7H0iYmKlR7z8F6sROJABbIGsk/tPbO83Ni4a//PWnXl5/jREzzOenciSzt
	 aHeCmUWoLU3FXyn1YxYQqZ885wD2dr8ZcZDMD1seqOunmgg0UWhe4W4YFnncrnpCkdAir
	 xAev8BFrz5t6CxsSiKNz/xPue0GKM4pj4VyQRwSE/EVQc373KPzeLmJ9PtB/UyY2SJuy/
	 LgPQ2ZDOxL9CbdDQkqzWWFmFXoQezaavGcD7/H3dwHV/dHXBQyQYu6lOIcifEVC7ymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJZ+1gTlGc9xt+ecihTzYZrGe/y3YNRrPFXPKOnyrso=;
	b=LZCGHdqFizKAiSmgqL5kqHokGBfZcQXGiVGEZTQr5r6EufPQTjOhyIS2gpLK3qIDwgI8
	 d31B80HSR0hTCaYXlhnHfmAJI33A0REOgp1LGVVsgPHgsVwOaPQAUzdn/Wlydrd9qXFM0
	 xeY5FQJaBHdFHHUqursCFy2PUkHrHB8P1UOejyP7vMBc8OlAUfGHp2eI6FLiImUvVOS/C
	 5k/pqxaHn816ZvQo9/7hKx9qCODxlOSljLjxrAK8gwlAppX/WDpybtfMjep+nRUjH0I5V
	 0YvrIBqGGxoGPJSL7WiVYQbo+xKo02tOcrVx9r2JKtxRqax2w2gsmNOHZnP63rtfrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2fgdVDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72190606A31D;
	Tue,  8 Dec 2026 04:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2fgdVDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80E51F0092B;
	Tue,  8 Dec 2026 04:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702753;
	bh=vJZ+1gTlGc9xt+ecihTzYZrGe/y3YNRrPFXPKOnyrso=;
	h=From:To:Cc:Subject:Date;
	b=O2fgdVDaqnMt0my5ug9UoQnusvnJceIv6R/B3Lo4CXDf+G4bjg3NISBiYHGbpUTU5
	 gD/QrTfDu5cGRPh1bZ/vu9hPy7sC1rHtCOly5GqGJfQvClLXOVo8+GA0tezo6pga/j
	 hp2KNJ+rHGoQWBP1MBuSmROzbQ8iJP7D1GqRPhdef9uG3hX4KphQ71MTggClzNs4mj
	 lm+EK/rSmMjGU4P2bS++D0RuE3FTEYMv3ov9+BFoWMbr6HpYdYtasx4R23AissuD3r
	 VwXjv9rwzxGbJvczZAkoqJyBwQrbFqUEYJXabPxG590PaTmoORTGfSQetiNpI445wd
	 4OTaEjpVJe3+w==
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
Subject: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip redundant DONTCACHE kicks
Date: Mon,  7 Dec 2026 23:05:41 -0500
Message-ID: <20261208040551.94273-1-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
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

Hi,

These five patches are the fixes from the DONTCACHE series: v13 1/7,
2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
keeps partially written folios for subsequent writes, is held back for
more work.

- 1/5 moves code into a helper, with no functional change.
- 2/5 fixes 88d6f128d06d ("mm: track DONTCACHE dirty pages per
  bdi_writeback"), in v7.3.  A cached lookup could subtract a folio
  that WB_DONTCACHE_DIRTY never counted, or subtract it twice.  Once
  the counter is negative, the DONTCACHE writeback kick writes nothing.
- 3/5 reports WB_DONTCACHE_DIRTY in the bdi debugfs stats.
- 4/5 adds IOCB_DONTCACHE_NOKICK: a writer that syncs the range itself
  does not kick DONTCACHE writeback.
- 5/5 makes NFSD set it for a split FILE_SYNC or DATA_SYNC WRITE.  NFSD
  takes IOCB_DSYNC off each segment and syncs the whole WRITE once.  So
  each buffered segment kicked writeback for folios that NFSD's own sync
  was about to write.

Merging: 1/5 to 4/5 apply cleanly to each of these mm branches:

  mm-unstable  22fab53b81ff ("percpu: skip sidelined slot in pcpu_balance_populated()")
  mm-new       6855c02e7d65 ("mm/memory-failure: don't leave a filtered HugeTLB page poisoned")
  mm-stable    6cce17ffe54a ("Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging")

5/5 needs the NFSD direct-mode changes that are in cel/nfsd-testing.
The five patches apply to cel/nfsd-testing at 02b8b9287718 ("NFSD:
Raise the DRC's maximum cached reply size to 512 bytes").  Each patch
builds there with W=1 with no warnings.

Changes since v13:
- Only the fixes; v13 4/7 and 5/7 are held back.
- The NOKICK pair, v13 6/7 and 7/7, is now 4/5 and 5/5.
- 3/5 drops its Fixes: tag: it adds observability, it fixes nothing
  (sashiko, https://lore.kernel.org/r/sashiko-outbox-251237@kernel.org).
- 5/5 sets IOCB_DONTCACHE_NOKICK only with IOCB_DONTCACHE (sashiko,
  https://lore.kernel.org/r/sashiko-outbox-251241@kernel.org).
- The messages of 4/5 and 5/5 are shorter.

A narrow window remains in 2/5 (sashiko,
https://lore.kernel.org/r/sashiko-outbox-251236@kernel.org).  Some
dirtiers do not take the folio lock: mark_buffer_dirty(), or the zap of
a page table entry.  Such a dirtier sets PG_dirty before it counts the
folio.  If writeback cleans the folio in that window, it keeps the dirty
tag.  A cached lookup then finds PG_dirty and the tag, and subtracts a
folio that is not counted.  v7.3 subtracts on PG_dirty alone, without
the folio lock, so 2/5 still removes most of the drift.  Closing the
window needs a different rule, such as clearing dropbehind only on a
clean folio.  That changes what a cached lookup does to a dirty
DONTCACHE folio, so it can follow separately.

v13: https://lore.kernel.org/linux-nfs/cover.1796367526.git.snitzer@kernel.org/

Thanks,
Mike

Mike Snitzer (5):
  mm: move clearing the dropbehind flag of a found folio into a helper
  mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
  mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
  fs: let a DONTCACHE writer that syncs the range itself skip the kick
  NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs

 .../filesystems/nfs/nfsd-io-modes.rst         |  3 ++
 fs/nfsd/vfs.c                                 |  5 +-
 include/linux/fs.h                            |  8 +++-
 mm/backing-dev.c                              |  6 +++
 mm/filemap.c                                  | 47 ++++++++++++++-----
 5 files changed, 53 insertions(+), 16 deletions(-)


base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
-- 
2.52.0

