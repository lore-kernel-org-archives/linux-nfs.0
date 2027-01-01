Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812339;
	b=efKD4eE9EsG+3+XqV46PXGDGT0vBRDKfVrSFrpAyJ3RZX1+hQCIiw98gDax/vJ0/BRG2
	 arQDq3b8wTVCLbzRgV1EOJZ/EzLrZTC9CQE1QvwSSs7LTTguWvPmU1WDnRz81yAzpfxgL
	 QqQkV/QrGZZGo0YTxxusDCOeIQMNNkxZe5NoXRfKwrLgyX+hdDqkNCKWbxHOQGejkZO/E
	 QqyULnn3jhI+tMVGxQjWyuKyDoNp5waT232YaGmFsu0OmDvkyTSoNceZGQJBfT9UwjC9U
	 89zA7I/nnX8qzOAdonM2U2/V7tnQPZtADb8lffzgS7sEDDu9Q2FOkAEAN/YPtuqif0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812339;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xi+tJssl+PlpglHVmMeQ7i7bvNFhQE8/15VdqkgxcE8=;
	b=P29GG8V5nzPHDbo4oyUUJZngEMoBBaVdT7hH3n4oMpk3iCA6XeFaf2dR61iOByHzCHLU
	 OD9uLzMDHdxrCmQyDfaPkJ9OSg6OPawd0BFU2FidPjXmx2noZEJ4d6YA1ClckPHiauq3m
	 jCqpHJZ09ORQTnu6ZFaOooQgDq91wjqUdWFEFm2up7TDbICqfiUjcxBb3Ug+O0MvUdcl4
	 OOuv9VK4gvtTI3M68nJSWMwKu8zDNyoVvc853VCRXXQbH8fvh8C+J+QaoDZpHkseeTf6+
	 rjt+c3/jIu6P5p4eg5vSWYt4wHD5QczuRLll98za7HcfLdr6+pSvuiC8GdfkXHxQSgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9gLKeHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3161606A68A;
	Fri,  1 Jan 2027 14:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9gLKeHX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798812338;
	b=tYSADYR6skS9bGCyQiA1vCTMPUalcFkDYAjyZzOC1KiItSrzm1ReUvl8A+h/WpWKTVgM
	 Gr4BK/wcNthcrAIu3EjXmhZkl3nCd3JJtASUlRJ2bg969GlFc0aXcGcBX3dY7aFodg3Yp
	 /YZHM5QoHNgAToMcLf+d4PhEN9LxAknniILWmmcOB2trH6mzNUYhb/vC2MEZKuoND7KTc
	 tMbID56x3ScXqbC21BiXs/bVXLNjGVjwcSVfBuj1kHZ42GWh99HEkAFhIATd8EM9gX75H
	 UkqZ+8CM6VC6xJLjmFVM7SBwPu5XdPydt/Z1bjwe1pkWmZtCfWwrTEh7pQGiX3p5VOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812338;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xi+tJssl+PlpglHVmMeQ7i7bvNFhQE8/15VdqkgxcE8=;
	b=w4Pzp/IYRL6yy/hEyd5akSgWacAazOvsGM3+jNyMbb84JCwaRKKvP/uflC1AxP53are5
	 6hx+zAepmAyxmKFgLNJsseg4NQl9xuBiAmS5HGDvuMkyYtQQxsXFARl0Hcijaa6MwvVaU
	 Kgsjbpo0BYd++oECsfGF4LcjTRuXBPgyvGcTte2d2qYPuGl+rmTB1yikNowxfNtOTpdM0
	 6wHz+FQf9bFCadLuWoV8dJMnazKrU3n+MjpdhXkd5axYWZglXckGYQVR+METF4AOf59Ps
	 VR+oMJlOV1r/ONU8FwpOb9Q7PbpuU1CfBFbxgsnWzFsdgGuynhQwiLHnYP0gPZStb6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 470031F000D0;
	Fri,  1 Jan 2027 14:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812338;
	bh=Xi+tJssl+PlpglHVmMeQ7i7bvNFhQE8/15VdqkgxcE8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K9gLKeHXBfDOGv+csrecPMVG2PZRzpmT/2BskQxKWfCSkoVCG0MSP6hLOqO1WPOMg
	 S7FbE9/lbOWvQJqDsdYi0QGVJgcLKypUYAZr1oHsnvVfSr9gP2qzXCC3kuz8VAXYwv
	 3SNYQALGIChILVmtfVWPXvDucD0AQfkH1A+mhX76rM8ndS2eOPzwYwIMbYs0y7qusw
	 oghJRlLykAWSAm3jJb0EKwaTUk62RKHEm/vDQ59V6/6N/3eZAnQBo1rUND4hW461to
	 s0EB91IrJE/rTHP3030hhEevp7GfIA8n/L3HZTNABnGcBQxCCW2D5QIPIf42mGlySl
	 UTqSmMnnOADDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C749B550A1;
	Fri,  1 Jan 2027 14:05:37 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 01 Jan 2027 23:05:36 +0900
Subject: [PATCH v4 1/2] xfs: wait for direct I/O in the pNFS layout
 operations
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
Message-Id: <20270101-xfs-pnfs-delalloc-eof-v4-1-60e8e2cb3dcf@samsung.com>
References: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
In-Reply-To: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Josef Bacik <josef@bacik.io>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798812335; l=2248;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=P68DOigDAC4sdzgFD3iwAv0vqnA4qmEFHX90Y6KAMSc=;
 b=fr5mEmF+WVkm2HbO1qIoLh5gsXzn7Nui466PeKvV7uQK73fH7pZYS1/KKBtDcOs8kq2JEwNW5
 oC1tmDmHs4UBSRxyxFQsMNF3kddiLRo6COegRIwfcx8CWDJZIbQ5Pfq
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Async direct I/O completion converts unwritten extents and moves i_size
without the iolock. A READ layout can then describe finished data as a
hole, and a LAYOUTCOMMIT can move i_size back over a finished append.

Wait for direct I/O after taking the iolock, as fallocate does.

Suggested-by: Christoph Hellwig <hch@lst.de>
Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Cc: <stable@vger.kernel.org> # 23ba20ef280c: xfs: take the invalidate lock while mapping a pNFS layout
Cc: <stable@vger.kernel.org> # 855abf2cf8cd: xfs: test for realtime and reflink under the pNFS locks
Cc: <stable@vger.kernel.org> # e735d7fcc69b: xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
Cc: <stable@vger.kernel.org>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested with a new pynfs test. I/O was delayed and a cached read was kept
in flight to widen the race. The client ignores a recall, then commits
blocks past its layout. Without the series, 614 of 981 finished direct
appends by a server program lost data past the new size. With it, none
of 681 did.

A READ LAYOUTGET during a direct write returned a hole without the
series. With it, it waited and returned the data extent.

nfsd samples i_size before it calls ->commit_blocks, so the LAYOUTCOMMIT
reply can still name the smaller size. That needs a separate nfsd patch.
---
 fs/xfs/xfs_pnfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index de7b8ac884..f278969caa 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -159,6 +159,9 @@ xfs_fs_map_blocks(
 	 */
 	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
+	/* Wait on dio to ensure i_size and the extent states have settled. */
+	inode_dio_wait(inode);
+
 	/*
 	 * We can't export inodes residing on the realtime device.  The realtime
 	 * device doesn't have a UUID to identify it, so the client has no way
@@ -327,6 +330,9 @@ xfs_fs_commit_blocks(
 	 */
 	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
+	/* Wait on dio to ensure i_size and the extent states have settled. */
+	inode_dio_wait(inode);
+
 	size = i_size_read(inode);
 	if (new_size > size) {
 		update_isize = true;

-- 
2.43.0


