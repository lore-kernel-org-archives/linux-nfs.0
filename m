Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841658;
	b=kx5pjLOn1OA3xBvwMa7WcOGu07K0ek2UndM8l7oK0WY/EDgH4RacBVr0oim9lMD8FK56
	 pBhn8eum72NA63/ig9Kk28wIWuXAzbrhpRkjOCYZ8W/9WobWvJr87ws5FGVhkWhxYGej0
	 p/tYNTofB0BXZeXVI20ydkA6h+z6EUhTWYMNoGC3zZINo4zqOZWuyFmHveqLRCb28u17b
	 uK1z27xjo36orJvBy/g/hAh/6WD2KILqCAir1hOAhrCK4zqp6lRdUgeV/o5mzxZyMG3oL
	 pu7LlahKZUCkEyU3LwPn/7oC4huQCNsZ0tUyG7ZMbKEP1HPtvaUfk1420Suoh7omrZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DYpySPE5F6cJzEBn1HJM2Ma5fCYD25m//tf8gHKtHS0=;
	b=Cbs4P/iZdCNzpfeApQ9NrgkPDXuEAQMcSHm/vaQDi1fL0bm+pnIPVZj6n2GmaGkd8zH+
	 M7WtwDqU4SerR66tSxx+vR9NLLs/esa++whiCi1S9GfB8TGYUjs00zCGkoDKuDizEIPVY
	 eugSwoXFGlhhSKXMLU2dVBpNSv7s8zRCk/BZN/uy4ACLdizndnYVvNfXjA5JsTsJQcVpz
	 nUHcc8In+DDsGj2us48gQJTXL2Qj9kCoTcJGxKHHYLuhw6hb8Ivp3FCC5Oc/Bv+Lsyb0L
	 sZ530yi4VVBe53072OLJ7d1yXnff2vrhI9QJsD3NylUVzG3U25/MQBDgBv/2Fl2cGCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcZ6T1zB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EABE606A33E;
	Mon, 21 Dec 2026 08:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcZ6T1zB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841658;
	b=TduxCTu1LbeVKXY5E1SQy4jesvoHGg3VNTk/sCZTdUs3mT6F4TLV/GEQFGxALVo7RfWm
	 ZbMfmt5L5kcLcxgBfKLDb1/zIm5v7K8LuPSsLPm5h3NNPGXJ24Bb7WrtJyo3sm/wGJOnL
	 y1EkQScbsYnDMk4bL48ERZF7rahMLHeFCgBKm8G1OJl/+GPCV57NxuViEnUFGJ+jt+udW
	 DZ112NdYiocZ6YULAm3D0nb50wEu0tPjpIo/GchqQ4ZdraS9cTZ6yk4AEwhRx/8rgO7UO
	 3teQkm4UA2p3LEpLhKm8S97Xbk0r2mgI/opDfoKAJSMkx4lchhB+Rre7CeJ0Kw9M7rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=DYpySPE5F6cJzEBn1HJM2Ma5fCYD25m//tf8gHKtHS0=;
	b=qS547dT94Hw4BeRuciR7vVe1DA857bK6XjtKulRWmUYyrbDtp2LHOR1aVO+IZzem8PR4
	 nklU/j+/7uCu4MI5+pTsH0jdC5g4fsRLeSryBL4GToDYrapLaJueLdXrUpHK+aVVdGRuE
	 /TSNbz4qWhkVmx9BmF1OVrphScWEU17qoUHLT93/1J86M+QFzb/j3ihaOKMkS3jKBJNzV
	 Ez6ssN0obCGDPJrDlaBxR4Lz6P/9Uxh3CgUjLDdBXXleOmrWgGyJHdOR94ATfDRZHb7Lb
	 cp9fQWNrB2LDjOLDS+TqL2EH2Hj/1eZLKRh/Prhb25OTKmVNfKTjQAYm7v4IG4mbTFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 098311F000DA;
	Mon, 21 Dec 2026 08:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841657;
	bh=DYpySPE5F6cJzEBn1HJM2Ma5fCYD25m//tf8gHKtHS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lcZ6T1zBZZVe/wvr+zgwi4CROHd9DzJwnrx1SjdY1kKX6HZnX8pgv0+LVeYcHBu6W
	 Av2BOqd6PxsaEGGCkVhFKiZsVe304JBOtb618YwJisjWL8A1xx3xOZNncc9RLXhlf6
	 2dpYSbwmV+fnCjjGrnCQr3yBsoRiqIkK0mJ9Oltutwk/OXDiY2ctx+sSxHYe/3+wTg
	 RGtk4ebj7ypJl5HgPe2KNgXG3YI1lHSBC35HblGQgxtR14SuX1qbEh7UCvUEjr60t0
	 d+oMLEj+eTgOjqmdD4s5250S1zooQ6kTWfDTdAh1IgijqwFEMczGw3HNDscx7Scy4A
	 +fZpi1faaKGKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EFF755A37;
	Mon, 21 Dec 2026 08:27:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Mon, 21 Dec 2026 17:27:36 +0900
Subject: [PATCH v2] xfs: punch delalloc blocks past EOF before mapping a
 pNFS layout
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
Message-Id: <20261221-xfs-pnfs-delalloc-eof-v2-1-a6448b23eb5d@samsung.com>
X-B4-Tracking: v=1; b=H4sIAPfiKGsC/4WNQQqDMBBFryKz7hSTkohd9R7FRYwTDWgimTZYx
 Ls39QLdfHgf/vs7MCVPDPdqh0TZs4+hgLxUYCcTRkI/FAZZSy2E1Lg5xjWUGGg28xwtUnTYqP4
 mdW3I9hbKdk3k/HZ6n13hyfMrps95k8Wv/WfMAgWquh2ob1ojlXqwWfgdxquNC3THcXwB8TTei
 bwAAAA=
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797841655; l=3390;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=JsDPam6KvlaWJ30EOVIn/wJS6n26HTIVBJn4X+9JYKg=;
 b=k4q18iFhZ5HqiCNFry7m8ZVRWZ/WtfqKmvV6Rs/xbiRA5Ds6cbvUZ1jcI+kNG1KcdpmHO86Vb
 7cKDJrI702fBF08muUc0kK6RnWsPfNpkPbI0pvOGVT6z67eNKh0GSA/
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Writeback on fragmented free space can leave speculative preallocation
past EOF as delalloc. A LAYOUTGET over it warns in nfsd and fails. A
LAYOUTCOMMIT beyond it moves EOF past it. Reclaiming the inode then
leaks the reservation, and the free block count on disk stays too low
after a clean unmount. XFS_DEBUG kernels assert in both cases.

Wait for direct I/O to settle i_size, then punch these blocks before the
lookup. Also clear the eofblocks tag of preallocated and append-only
files, as xfs_free_eofblocks() does.

Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Changes in v2:
 - Wait for direct I/O after taking the iolock (Christoph).
 - Clear the eofblocks tag after the punch (Christoph), but only for
   preallocated and append-only files. With the tag cleared for all
   files, XFS_IOC_FREE_EOFBLOCKS left 512 KiB allocated past EOF.
 - Rebase to for-next, and describe the effect without XFS_DEBUG.

Tested with pynfs on XFS_DEBUG: a LAYOUTGET over the delalloc blocks no
longer asserts, and xfs_repair -n no longer finds sb_fdblocks 132 blocks
too low after a LAYOUTCOMMIT past them. pynfs and fstests over pNFS show
no new failures. generic/075, 112 and 127 fail with NFSv4.2 either way,
and pass with two NFS client fixes that are not in this tree.
---
 fs/xfs/xfs_pnfs.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index de7b8ac884f..e77c24ed69b 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -11,6 +11,8 @@
 #include "xfs_inode.h"
 #include "xfs_trans.h"
 #include "xfs_bmap.h"
+#include "xfs_bmap_util.h"
+#include "xfs_icache.h"
 #include "xfs_iomap.h"
 #include "xfs_pnfs.h"
 #include <linux/exportfs_block.h>
@@ -159,6 +161,9 @@ xfs_fs_map_blocks(
 	 */
 	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
+	/* Wait on dio to ensure i_size has settled. */
+	inode_dio_wait(inode);
+
 	/*
 	 * We can't export inodes residing on the realtime device.  The realtime
 	 * device doesn't have a UUID to identify it, so the client has no way
@@ -192,6 +197,26 @@ xfs_fs_map_blocks(
 	if (WARN_ON_ONCE(error))
 		goto out_unlock;
 
+	/*
+	 * Writeback stops allocating a delalloc extent once the page it writes
+	 * is covered, so speculative preallocation past EOF can stay delalloc.
+	 * Delalloc past EOF never holds data. Punch all of it, as
+	 * xfs_free_eofblocks() does for preallocated files, so that neither a
+	 * layout nor the LAYOUTCOMMIT of its blocks has to deal with it.
+	 */
+	if (ip->i_delayed_blks)
+		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
+				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
+				LLONG_MAX, NULL);
+
+	/*
+	 * Preallocated and append-only files keep their allocated blocks past
+	 * EOF, so blockgc has nothing left to free in them. In other files it
+	 * may.
+	 */
+	if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND))
+		xfs_inode_clear_eofblocks_tag(ip);
+
 	end_fsb = XFS_B_TO_FSB(mp, (xfs_ufsize_t)offset + length);
 	offset_fsb = XFS_B_TO_FSBT(mp, offset);
 

---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261126-xfs-pnfs-delalloc-eof-75b3260aecbc

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


