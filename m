Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624057;
	b=aDTjcRB6R6GeT+pnnJuVy56Vzneagkc1swoyeQfiMQbIC5Oc2N+uKblA15AsApjvWC18
	 280M4T/Yb0EsiLX4Mb4gREw4wv8q+lzTmNruNTawfaqr+mENgRf/iZlueQhC67Y/t2Qnr
	 f5DsS/KeqZNCN3i8qdSMe840aP6ZdEZqPylDkHSv//8TqOWTzyIlBjdoLkpEO32v6Pj87
	 5ZoD6jSBclqPgevenJjC/sg0u2GSWP4bDxRzShNyXK3DZcGFrUjnfK5aBECbg4wQos5J/
	 WctASzim/lJRdSyKQiy/q1WPDXFmKmEYbyxXvGJwLei332gXLpn4bC4+8+KfvjoPLDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RWS27VYyNlk+bbaSVSMkAOZE3xZzqNPtx00Jd5rUL10=;
	b=hLs7wbN9pgjZC8/gGIy/UUmCPWMWjcQgZxXb2oqvRyWDtwONMBWBo9nPiGbIYsvW2L+Y
	 bDKnsqZkcWQRMfZGo5PL+Ji4DvqQWZN4Funou+QkHwt0GQwQitjD4YqLk+ll3llgyehup
	 uDacsUn6GKIdENxp+FSSr+4M/RIKisHW7O8UEy76eQdGsT20LGSOnA0Zv6BsCdjsdtmpb
	 qrmZI2OPbSPG47FvY/bm1ZPHMspWx51D/4xLRR0jgvKj98LTFCE3ti1zyOstfUw/35Qng
	 K6VfJo5rE5BOfAQJa5PiZq0zVMETAyGT/bRy7VFLChVEmZWJ+thQkfVFmDQrc40OD9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTiKV23d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA01606A6B3;
	Wed, 30 Dec 2026 09:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTiKV23d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798624057;
	b=D5QM2HAiJF2xpCEqA0zFeG9mk+9p7O9KUGHuGNyCfxC55mBNHBxiVhO1meh/aQYJIKiM
	 fyMmvV/+mg6YW9/6C2yKgnjrSKWWo/kAxiuZnAa02rdq5X3PphgGJhUXuM4hagKxIY8eR
	 /N1/rFu5ZIisqBErIof2R6fXOTtypo8OSpjn6ega7kOSlKtBZ7Ccc4J4ImAAU6v8ehdoc
	 NQ6XiDGzdVT1sTyx/lsx6P1sjPIkH1qU+t86Esz7Ey3NFSk5LuovGerf/sfcZPq+UJ1Pw
	 iPjTZaAA3RvuNA96UHMZGcQ4XGCNpHL3tBbKYqFAWYSO7yDSd18cC0vQQotbejvrJrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RWS27VYyNlk+bbaSVSMkAOZE3xZzqNPtx00Jd5rUL10=;
	b=JZM2/hW5k0WMySpPvrUtDvbPAc0502TIGNcZkhRQbLSVfQq/GHWhjxZmXMsgeY+C2OBP
	 n2MtmJs3pG8hvq+76V6C8kTkGHIBhU3BNZZHo9u/kM8Pvf1RCgFDZBY5sbKDoKsKrVXFq
	 fZzzZp8iYd6Kd0HikoSUfV5xzpoqMtiX0+8JkN0JqIZTaGPAgRDi2bqa3mkF72yQc3sCe
	 t4rf6lzIu4C0C9Nh5ZpChA1w4vgs9SCGifUJJyQeQUGLjlUWFeAdJ51Vc7WgSTwRw5233
	 sXUqICSgYsTEASDDrwbFNC16BAREUzWnGa91MEj9ScvPt0wna6We3zFXwszz12uHYww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F22901F000DB;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624057;
	bh=RWS27VYyNlk+bbaSVSMkAOZE3xZzqNPtx00Jd5rUL10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PTiKV23dwhKJ15fcVZG1mwKUr+gRLNxLiUFQ1Th9mkEpj+s2lR4zSiAGVbNVepo/H
	 E9jkSQQ7OsyF3mPa1R41erLGRS5M3Z0UskXZ9I4Hw8GWSWyDGIdOmNpTY9GBdLemg8
	 Dj0NfWFp2FYq7P32S3Rc0Gi3fpRCXkZvTtMerTsm6pzubKybV2hpr55pkYkwB2lScl
	 20SRl3yyzttu4Ycn7Rx8/7tt1n1ziB622vISHZyCu8eaDoODmkt0Xd5SS2NMsJbNZI
	 Y5C0CpxE8/wONITQp0z/sfgw8u36AXI81u/fM2ahp0IXtDCS7ir3kFMXxdeF6oZP5v
	 Ytt559F5tBNRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C1E658A93;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 30 Dec 2026 18:47:36 +0900
Subject: [PATCH v3 2/4] xfs: split a helper out of xfs_free_eofblocks()
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-xfs-pnfs-delalloc-eof-v3-2-c04e646b0abe@samsung.com>
References: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
In-Reply-To: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798624054; l=3451;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=dxOfCInYoLSSE4K/iExYPh7OMUE6a5vOnblCbyxHQM4=;
 b=TstPYavxeEzYAdiPznQ34catk0GDmPtaTokESH44c9fnZAmsvkBL++cwZpAMMwo60UNOwuiJE
 M+VuApvAhywAkp2xHov7QOOU1CLCbeHNdG66+qnx3q+/faL3wNmWBV5
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The pNFS code has to punch delalloc blocks past EOF too. It can leave
the allocated ones alone, as a layout can describe them, and freeing
them takes a transaction. Move the part for preallocated and append-only
files, which only punches delalloc, to a helper.

The helper also skips an extent list that has not been read in, and an
eofblocks tag that is not set.

Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Nothing changes for the current callers. They call
xfs_can_free_eofblocks() first, which returns false while the extents
have not been read in.

Calling xfs_free_eofblocks() from the pNFS code does not fit. If the
file is not preallocated, it also frees allocated blocks. A READ
LAYOUTGET would then need a transaction, and a check for a read-only
mount. A LAYOUTCOMMIT outside its layout would lose the blocks it has
just converted.

The tag stays on a file that is neither preallocated nor append-only, as
blockgc can still have allocated blocks to free there.
---
 fs/xfs/xfs_bmap_util.c | 32 ++++++++++++++++++++++++++------
 fs/xfs/xfs_bmap_util.h |  1 +
 2 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a..dd748859ea 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -567,6 +567,31 @@ xfs_can_free_eofblocks(
 	return found_blocks;
 }
 
+/*
+ * Punch the delalloc blocks past EOF, which never hold data. Preallocated and
+ * append-only files keep their other blocks past EOF, so nothing is left for
+ * blockgc in them. An extent list that has not been read in has no delalloc
+ * extents, though i_delayed_blks can still count COW fork blocks.
+ */
+void
+xfs_free_posteof_delalloc(
+	struct xfs_inode	*ip)
+{
+	if (!(inode_state_read_once(VFS_I(ip)) & I_FREEING))
+		xfs_assert_ilocked(ip, XFS_IOLOCK_EXCL);
+
+	if (ip->i_delayed_blks && !xfs_need_iread_extents(&ip->i_df))
+		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
+				round_up(XFS_ISIZE(ip),
+					 ip->i_mount->m_sb.sb_blocksize),
+				LLONG_MAX, NULL);
+
+	/* Do not take the AG lock if there is no tag to clear. */
+	if ((ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) &&
+	    xfs_iflags_test(ip, XFS_IEOFBLOCKS))
+		xfs_inode_clear_eofblocks_tag(ip);
+}
+
 /*
  * This is called to free any blocks beyond eof. The caller must hold
  * IOLOCK_EXCL unless we are in the inode reclaim path and have the only
@@ -595,12 +620,7 @@ xfs_free_eofblocks(
 	 * place for preallocated files.
 	 */
 	if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) {
-		if (ip->i_delayed_blks) {
-			xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
-				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
-				LLONG_MAX, NULL);
-		}
-		xfs_inode_clear_eofblocks_tag(ip);
+		xfs_free_posteof_delalloc(ip);
 		return 0;
 	}
 
diff --git a/fs/xfs/xfs_bmap_util.h b/fs/xfs/xfs_bmap_util.h
index c7b48b2602..b8562acabf 100644
--- a/fs/xfs/xfs_bmap_util.h
+++ b/fs/xfs/xfs_bmap_util.h
@@ -71,6 +71,7 @@ int	xfs_insert_file_space(struct xfs_inode *, xfs_off_t offset,
 
 /* EOF block manipulation functions */
 bool	xfs_can_free_eofblocks(struct xfs_inode *ip);
+void	xfs_free_posteof_delalloc(struct xfs_inode *ip);
 int	xfs_free_eofblocks(struct xfs_inode *ip);
 
 int	xfs_swap_extents(struct xfs_inode *ip, struct xfs_inode *tip,

-- 
2.43.0


