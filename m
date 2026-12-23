Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994446;
	b=vBU0gg6f9ry7G5FF50g5UD/b+h7jXtIru1elFPapQt4ihhBpSVFYZlAvrquQZScV3+HJ
	 ZGNRcqiL99MuHTpwvDfSY99gzh8YFXoVH3/cLbxFE5dcrIKP4lkR18O2j9wSTS7vRo4jb
	 2kUt9JxAyQ+laFa5uRBVMlRyMeC67kDXauJ7swkxIqtjFvRYYVb7O8rGmGNOh6hO0fTEO
	 D0QN9bqlq5ywC07VA0VYXW0NQKn2490zP85bcYnbrCIgCxalKv7LALmNboipwN35OgyKU
	 en6YfwvSNgdHWfJcaN0nmth2PsU+eSyZOVFt3VmIyHxrifomBe+ETnN75mOA/wbabyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZTuy6zJ8fT2iDFBb9IMU7Eu8JTrdGBrw1fle7HTrUko=;
	b=AdXO+Z0+bWvkl/ZDhbSMz4kQQ8wy1cfXLCxUL1e5NgKW/AX5gYBs1y63gKVVrzWywQPU
	 jE1ulqday26Wo3Z2RDY4wSA5Ei13VM5uvDG0nk1KBay+P6SyA7grYf93cdS57Vg4QTEV4
	 yjozO/s2+1wD0NSkf4fHp5jgCLvf2D3Xzl2TKdDGNI3Hds10sCrvYfAI4oN95Nis/3DKJ
	 zz89XYhl6+mEW9pvfr03MsqOqJ3a+B3jjEXgiBw+F1vTKgyqDr8rv0zu1wmNkTw3dwnQI
	 x+2umEDR429u3u79t/7s719UJQitWcDVP4QpL16D661VjBmLYUGonnzxDCfDIUS6IpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hElfaSJP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E5C606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 02:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hElfaSJP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E601F000D9;
	Wed, 23 Dec 2026 02:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994446;
	bh=ZTuy6zJ8fT2iDFBb9IMU7Eu8JTrdGBrw1fle7HTrUko=;
	h=From:To:Cc:Subject:Date;
	b=hElfaSJPZe0Lfbfol5P8rabMGkcDGsD/lDC+uM/R3kmh0HchUtZ3RMDnBz+XmNAeH
	 GR0UWfs2A0MxD+3dLNRjB3O7llWPsaYNGcl4iEA/TeVwbMt0t9eA/eJDghiQN5yRlR
	 ux0ptMcQAKDqfCdqa4IZgVwu60C8RCNjYy2YRyvUOlSzuDwmitzxv04pQegGhjHuEZ
	 nh+B75rgCpq/RJBPf8My+9uAOm2Mb7otELgtulim2185+FDu+TozBnVTcOODwYqHT+
	 yuAaTWijR17K8/vZevjTcZ2+NHIyGz7ZjxjfIvbMXpeQ6J7ShzVlLzUQx9GR+8+9PM
	 p45k3jXI564Tw==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] NFS: Commit O_DIRECT writes to the DS when the layout came late
Date: Tue, 22 Dec 2026 21:54:03 -0500
Message-ID: <20261223025404.99246-1-snitzer@kernel.org>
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

nfs_file_direct_write() copies the pNFS commit ops from the inode's
layout header before sending any WRITE. Without a layout header yet
(no LAYOUTGET, or the layout was recalled) they stay NULL, so WRITEs
that then go to a data server are committed to the MDS instead, and
resent FILE_SYNC when the verifiers do not match.

Copy the commit ops when a WRITE that used a layout segment completes.

Fixes: 9c455a8c1e14 ("NFS/pNFS: Clean up pNFS commit operations")
Cc: stable@vger.kernel.org
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/direct.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index a3c6e8f4ea06a..f9cf32916ea82 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -787,6 +787,8 @@ static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 			dreq->flags = NFS_ODIRECT_DO_COMMIT;
 		flags = dreq->flags;
 	}
+	if (hdr->lseg && !dreq->ds_cinfo.ops)
+		pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 	spin_unlock(&dreq->lock);
 
 	spin_lock(&inode->i_lock);

base-commit: 089be476fb959ce5a348be492fbb8b707e976f7e
-- 
2.52.0

