Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874343;
	b=tJCuny3B7/1Hhm3jacUyYEMPhIU5VdabsUraBfj8Jyn2r8td6Yk8WvqDg7Br/KAV3XTr
	 1pKZAauKIHWwjixA+FumZEPO1UQ6z1/x3D5W9ODMIHzEujHtQwOIw3BPb9iI/xSFONvut
	 xzHzobM17FvBqV54G2kDGjOzTryPfZAaOA+jUyb+bs+UAhhNlV33YLEPjwTs7Gxrc5cE6
	 Zvqg0lLZp3TmwPv60gJpGZ5LokqQbpNbh7oNvuh7LinA8upfsyfQ4dVQzXZKlOAXN3ZS4
	 yrIy2SijLM5CwUqcervVKveCr6dmuJ5gazAwLb/3KjjRXNnDlgpr8D9AltRDCEXpyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874343;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KeEROkS6rP3zt+xYGyTptl2lgyuITp0hCaeIi5G3WPw=;
	b=KpJgA3bioj3YwZVZhkSrUDCM4HzSRskpJqcvHBWh1XT4d6XTyR86C+3s40fXL4xLrjpN
	 mSrsDI9MfDN4JIfzc4UY0kyRPFKqRrmNqmQ24c518yKSVlgc12x6IpUTf+wvc1B/WcG1k
	 ymwLORP56NokaGiUP0F0Sn1y79Ab6sGs7vg+v9Ohq0UcpMW8wgXKlQ788x676PTO0otNR
	 bWVlPuexdLBfi7GGU9pMwjfU/j9kEteOo6dPeIvKLzfUsZMN6mCxK2t8HR1zsZ/1tum/2
	 Ue97zJf5oSHDX7dhDZ4Mi/iT3VF3n5Zf96BO3HSpbA8w20e0LG/vU96fPS5ZVqz46Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=VYYl5JiB;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D593610A065
	for <linux-nfs@vger.kernel.org>; Mon, 21 Dec 2026 17:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D593610A065
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=VYYl5JiB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797874335;
  bh=KeEROkS6rP3zt+xYGyTptl2lgyuITp0hCaeIi5G3WPw=;
  h=From:To:Cc:Subject:Date;
  b=VYYl5JiBTTMUb1P8dghK6tel43tUGd0vWdMRyohhc7XWubrVdmPN7wOJmOiqcf7g1
  kUdkeyOaYMdXpubgSsDVrM5J2jilyfjCgCNJ2P0brvpY9NUQuRpH/xtrmcpzkEvgVM
  XMhISuDLIcz2VKwfyUn36BGUvBovhv9RSo+McSiIP0GFiOoiijMLpE0yZ6Ja5YLTdF
  SVzEEwp03IvJrSTrlGbBkyCUQyWHEw7jxmxclM3aaECrUp4dmHUmKrmNu1hw35JsIc
  YAS6hAd94I8XtZ5s/uFqWAzuGHTfAq37xKmI0nRbZG11RaBtw/5O0mBYwBdTGE43Zi
  YmkXZJapdWnVA==
From: Eric Hagberg <ehagberg@janestreet.com>
To: Trond Myklebust <trondmy@kernel.org>,
 	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
 	Benjamin Coddington <bcodding@redhat.com>,
 	Eric Hagberg <ehagberg@janestreet.com>,
 	stable@vger.kernel.org
Subject: [PATCH] NFS: Don't cut the first readdir pass short after a cache fill
Date: Mon, 21 Dec 2026 12:32:06 -0500
Message-ID: <20261221173206.2438935-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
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

Commit 85aa8ddc3818 ("NFS: Trigger the "ls -l" readdir heuristic sooner")
makes the first pass through nfs_readdir() stop after a few entries, so
that userspace can prime the counters of the readdirplus heuristic before
the rest of the directory is emitted.  That fixed "ls -l" of a directory
whose page cache was already populated.

The first pass is also cut short when the page cache is empty.  In that
case the entries have just been fetched with READDIRPLUS, because
nfs_use_readdirplus() always selects it for ctx->pos == 0, so there is
nothing to prime.  The early return then only helps a reader that calls
stat() between its getdents() calls.  A reader that reads the whole
directory before it stats anything, such as GNU find and other users of
fts(3), reports no cache hits or misses before its second getdents()
call, so the client reads the rest of the directory with READDIR.  Before
that commit, such a reader got READDIRPLUS for its whole first getdents()
buffer.

With NFSv3, entries from READDIR have d_type == DT_UNKNOWN, so find has
to stat() each of them, which costs one LOOKUP per entry.  For a "find"
over a tree of about 270,000 entries on an NFSv3 mount, with nothing
cached on the client:

                     LOOKUP  READDIRPLUS  READDIR  seconds
  v6.18.70          256,154          393     2083      221
  v6.18.70 patched   92,336         1731      745       82

A v6.1 kernel, which does not have 85aa8ddc3818, makes the same calls
as the patched kernel.  A second run with the client's caches still
populated makes 257k GETATTR and LOOKUP calls in 98 seconds unpatched,
and 96k in 20 seconds patched.

Only cut the first pass short when the first folio was served from the
page cache, that is, when this call did not have to fill it from the
server.

"ls -l" of a directory that is already in the page cache behaves as
before: with the patch, the first pass returns 19 entries, the GETATTR
calls for them (18 in total) trigger the heuristic, and the rest of a
6,782 entry directory is read with READDIRPLUS.

The cost is that a reader which never calls stat(), such as a plain
"ls", again uses READDIRPLUS for its first getdents() buffer when the
directory is not in the page cache.  For the same 6,782 entry directory
that is 22 READDIRPLUS and 32 READDIR calls, instead of 1 and 53.

Fixes: 85aa8ddc3818 ("NFS: Trigger the "ls -l" readdir heuristic sooner")
Cc: stable@vger.kernel.org # v6.2+
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
---
Tooling: the analysis, this patch and its changelog were written with
an AI coding assistant.  I reviewed them, and built and tested the patch
myself on v6.18.70 with an NFSv3 mount (results above).  It has not been
built or run on mainline; fs/nfs/dir.c is the same there around this
change.

 fs/nfs/dir.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 8ea0cbec6aa9..f296a3043530 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1073,7 +1073,17 @@ static void nfs_do_filldir(struct nfs_readdir_descriptor *desc,
 	struct file	*file = desc->file;
 	struct nfs_cache_array *array;
 	unsigned int i;
-	bool first_emit = !desc->dir_cookie;
+	bool first_emit;
+
+	/*
+	 * Only cut the first pass short when it is served from the page
+	 * cache, so that userspace can prime the readdirplus heuristic
+	 * before the rest is emitted.  If this call had to fill the cache
+	 * from the server, ctx->pos == 0 has already selected READDIRPLUS,
+	 * and returning early would only make a reader that does not
+	 * stat() between getdents() calls fall back to READDIR.
+	 */
+	first_emit = !desc->dir_cookie && !desc->buffer_fills;
 
 	array = kmap_local_folio(desc->folio, 0);
 	for (i = desc->cache_entry_index; i < array->size; i++) {
-- 
2.43.7

