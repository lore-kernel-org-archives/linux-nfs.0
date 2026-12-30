Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624058;
	b=uCNTScCwuaX/JIaTEBfQS1yA+6SlbDQo4WvoCIvZ/eknHyqwAbpbybqgyQgfxzBfvslc
	 VdBsk1YaS194BcGT8O71HqCGh0Aj7kDe5z/3erv2YX6xlj5lyRZSchR4oBxPxabhWJMwW
	 EHrpcFwmvufgjAgpGTTgEpwSYy+lEvgcwayHcWrY/V+NgIMvWqmZ1EapxQ537d+EtiLaD
	 D0FtC6SQVZks4uWWrtMbrgd532cG3SR9u9HdaT5uYhTAJ2AZliWwDanjHRyiF9qy9z34v
	 B5O2CFLVTk4SBPrZ9aFW8+vQWuTs3NqZxeVgyciSKndaB45L6U2XLrilOOQvDX8Xgog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4sceX4daqDU/ALywDOEjXeVlRPfECswkoIXjY/e7mRA=;
	b=jGq4/VaHle5s9MgpiQe+4wuOg+1bSOZnrGz6mnoVm6VFkFiDQN4H9GvtPBJE9raBW4OM
	 uGtGJGszPrDIc8r5dO+KiDiy00TQE/y669F9Iu2FhNZo45Flr0K2gCQHP52PpS5M6SY+k
	 JocoAQmfDc1Nktpx4ubOKgHNbxHXIC9CgiMTf4GA/Ii6I+buZGzITIakMmbYcLL5rOGhX
	 H0S1QElKMiEwB8Mo5BSQqxmcpSFFMK2S3YatwUPuMNUuKH/yjYpAVl8BBSWzpoygSvaK6
	 OuLvit1PvbzF9w/xpB+qPjep+XUztNu2Fl8fYuap5rFRQgMrjeESa1vKFkE0QYN8x5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lH4IbJdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55939606A685;
	Wed, 30 Dec 2026 09:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lH4IbJdA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798624058;
	b=P9oq44DoixZ6VFcATbuUZ8GdfDGHHlMQDdBDguJyeImIF3SaRfFWrTqgj8r4YL+PGNVQ
	 tIKCACwjpS+FcPF79cOvarsSMWs4F3a/weYanSLe+i9rI8kRqUNBelaYveOtdxialFsLh
	 TD0+HvP5AnUyItX8EN09q0ze6WGQrCtPhwCBif44S0fSeMoSfygS95VwpraQuI1IdEyM8
	 ruQ7Sng/6xFGnIuXpsZs5ILHn5jHPLFXXtVOh2uQO0bTpPJHjmNhfodpYtc6rpFAtkAek
	 /8gWg7iMcG5s5x4wwVwDYB4eaKuJfGmOlxQB9AVwyLL7obd10iU4QP4MBdCyNkm/0iA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4sceX4daqDU/ALywDOEjXeVlRPfECswkoIXjY/e7mRA=;
	b=zGqINNAFl/qqWh5HX3xChFEkpdMF8G9mFDE4YLn0iKjQa+0nnmuzlIeGnxUqTMN+1qPF
	 iCmYXnzF+ZvSb2ZGQa0H/fDHuUiNX8bbPZ8Qr1GtUWWNQ5V/BSCNSnGyl4r7O3dQ7mtNF
	 loCa/Hs7OqvyODOCG27b3/mZ3OBO0K4iSD9pJGvVkkKEt4Fwy49PNINoUNFDnytEeBY1a
	 uCewN4RCJ36cxGh74zbM7DRsq9ftGJCSxT6eOisPOtbjkGjCK66jmN5vXH8ixrK2QRYV1
	 hR9pr9jcrd48jMTgxf26FCT9MWDn71W0MNdb51y3b8PUgv+m1AYI+zaCwiEV3eqZTrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74EF41F00ACA;
	Wed, 30 Dec 2026 09:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624058;
	bh=4sceX4daqDU/ALywDOEjXeVlRPfECswkoIXjY/e7mRA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lH4IbJdAHDWb4fGmThFRJuHDqXgLG7mLnQyXZIp5ScKc2S/PCAeeSlGhlcBB8rbdc
	 q7Ij91oTMjQi888EEFRMl0VSYE1EJixbSMvYeDjRjo4mg2VmYWz06t0b0c4NvEN6ab
	 fs+O8lZnN8aNdQlIHHcjeqARv2Wtb2a8s3ctUYbnZ1aRE6mRX3VRQRu/bMYhQZD7yj
	 UJWeaCF1aKxX8JRUPn5n1/2gst8NSi3omvzlmHGfeDfR5SOUFnpA5viJZg0i2XyyT3
	 d24pL1Kx5XtU6lcPDCc8jTQmU7JptJAjfmdGterqykCG3BEuylT7OGqvNtM/16rUf0
	 zV1YqTbMi30cQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F2D0358A9B;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 30 Dec 2026 18:47:38 +0900
Subject: [PATCH v3 4/4] xfs: punch delalloc blocks past EOF before mapping
 a pNFS layout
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
Message-Id: <20261230-xfs-pnfs-delalloc-eof-v3-4-c04e646b0abe@samsung.com>
References: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
In-Reply-To: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798624054; l=1488;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=xH+wbgtAd0KRzZLr1ubj92Og+hugkTgZNj7nFseTpkk=;
 b=6LT1UNaqNQ8cLirLBhZFYp5Lxsng8En8yJmVYeZwLIokrnikg3L9R6mxOWrJfjVi2jH+/Zxt4
 yDHg5jL14NfDS/lIsM59TymMxDxLoNa/3I6FkyqMTuHawljBKYNCSg9
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Writeback on fragmented free space can leave speculative preallocation
past EOF as delalloc. A LAYOUTGET over it warns in nfsd and fails.

Punch it before the lookup. This needs "xfs: handle cached and delalloc
blocks past EOF in a pNFS LAYOUTCOMMIT", or a local store can be lost.

Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested with pynfs on XFS_DEBUG, with the bmap_alloc_minlen_extent error
tag set to leave delalloc blocks. A LAYOUTGET over them no longer
asserts.

With blocks smaller than a page, a direct I/O append on the server can
lose a later mmap store into a hole behind the old EOF, also without
pNFS. Delalloc blocks there hid that, and this patch can leave a hole
instead. I will look at it separately.
---
 fs/xfs/xfs_pnfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index 3e90dfefb1..1dfd253afb 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -196,6 +196,13 @@ xfs_fs_map_blocks(
 	if (WARN_ON_ONCE(error))
 		goto out_unlock;
 
+	/*
+	 * Writeback can leave speculative preallocation past EOF as delalloc,
+	 * and does not come back for it without dirty data. A layout cannot
+	 * describe it.
+	 */
+	xfs_free_posteof_delalloc(ip);
+
 	end_fsb = XFS_B_TO_FSB(mp, (xfs_ufsize_t)offset + length);
 	offset_fsb = XFS_B_TO_FSBT(mp, offset);
 

-- 
2.43.0


