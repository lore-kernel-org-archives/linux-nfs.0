Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821018;
	b=mSjoqIVbmK0Sg9eXajaXCmb8Xd8elNBuc75ZaUCXVJBou5MFbESrkh9WDcyvh9hOLTl9
	 EEQkoCIZL2t60uaHadXG66HMW10dTdyu5A44kLN7theALZZHtnETvbuf+0jv5fXkB/DOv
	 UEbrycpmwSs0auXMlKQJ4Bt25taYpdUaxn9M378nitrj//UwlfFJfOMIQGhudIBDl5yHd
	 PZ2rTXvHed0S24YVr73TEXSCRHdA40qVTIaFy5awluKcErnRiBGATq/hC1JZcx7v4v+bo
	 Uv57Y7KuUCwFx2S3q0ndL23n4deBy/rtmKCgElkAOIvHzaIKshluE1U1bpQyBBGbJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821018;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MZQjKvT7BCTBpUioxdnFIo1D4Yb/MQObe68yPGStNCs=;
	b=M+n4VyKZSUqtOQypvLobzPxOQuqXlxcBOiIxVFc7XDblD1kUQfjBoJq2wyjRjoqrX+U7
	 3Xfe7eq7TDH+K2ZR4mFvRQxH3R4EGWTJNXRO/3mo2lS5h7l2+nr6B2GUyFeouJESeyRIg
	 O9tR9xbM6zWQyUqq5dcSWDMbj7E4B1H7gw7V8jHrO02/cxwOilt2ASQQZuJmxeldi3VoQ
	 pd3AvvShgnbCnpNGHUApjSEONI9+ma7UwJR2F+1pvLrd2tz776vIxxsfejhmhXkW3MW7X
	 WL+VW49wpX8dqnjSAXlsy3IwJcQGhNhuFqH2Pt8ikXI4mGKcYomay8P4Ly4+B9lN/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JBZ2KrxQ;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A28E606A33A;
	Wed,  9 Dec 2026 12:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A28E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JBZ2KrxQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796821015; bh=MZQjKvT7BCTBpUioxdnFIo1D4Yb/MQObe68yPGStNCs=;
	h=From:To:Cc:Subject:Date;
	b=JBZ2KrxQPOUYLFmwm1MpIwlbLBQAs1V5i2UujJ/dKRODZw7i9V3Td626S+29eqVIG
	 /Hb5B4b0LC/WaF2XVa6tfRqhyS2Op7/XOJs8meK/rvFj9d0QFTwYMJDjRZ7g+Ucrby
	 M7m4CW6XMkez+ZESCKhX++4NHboqH9esDo9a4wbo=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id E3100E35; Wed, 09 Dec 2026 20:56:49 +0800
X-QQ-mid: xmsmtpt1796821009tgp0o2wkd
Message-ID: <tencent_224AF002687B2DAAA75DEE52BAE315AB4208@qq.com>
X-QQ-XMAILINFO: NLwn14CVVjrD2W2xOkt0lIumbTBUAf6WAH3jADcacSWTR/n1CTjGBi+5MbbkUK
	 aCEeS55lC9kBke9U4rmGDcR61KCsyDf811bTt4SwhLxaX0yYaz7e+zLvxvR6qS0MNbkEZuIVrpJW
	 eoi1AtBldPSUKhCjpuL/IHkkmXnOWv8OHybfgLsZGekkiOss0uBUivNLsdd+u6sxEyama0ueVyOd
	 hvzWRicmYsIly0ginVZ48vFcDiKW/N0F2EOEN79/PkzWS/cZR+j8m0AIAAyVKBVrrrOgxd/eymru
	 7qezWFP9ataqOtawy4nRQVbul1EGTu5HB6y74RV0SWibnfgX4m6sQyvI9YEo1Ujqb4HlXLRmRUtd
	 YXrrXa959CLMduT9wvN0g9VG84ASV+ek8hBHBpnYkqKlJU5NkNRA4k1pRkWj0gv5m4Zy95Z0Q1nB
	 /fAFozubiNpp7mzP5cjQmUCREdR7wZYIr87tzT/pykztGPe3nJZVEacIlrAllV1bcYmHImNo8X+t
	 ovTNliFtCf1nkP8MLprRBp1Xb9uPTpdXcSYeCPlzqfSy/VDEwZuQqvowESi4nYImqY3hov/TcK3u
	 uLCOZN2BZdB2FoV2J6M27B1GUIlEQA7KvNY6XU5crQRoR4hgU0/d3pXHkTn4RU7PJVIYt9e0f9OB
	 3EXXqBtlSDKyiWYh+0oMIdnyInkd8z8+8GwNh9enpWpOsNxbsAYMvgDi9W12bvp+jzXSecB48Ypj
	 +a+DbxKRYKdUC7at6orw5ToiDjLKdr9Gq6j295pyUJ60yMIWjiczi1Ff3qCLBlT87pxnIdFkdULJ
	 TlcKVwbdOawWNGiswetjvdGjWFsLDdnfU75L0dRPVSo0olG+Jjn83QnJR5FpwzJjJ0NMNXKUg28N
	 wN4l0Wb5aKEpzGmaHUkds+1txrNpfiAMDgsMeEVPOX+P0bhDlq5VGI/6p8uSG7PGeombeWk8IG0s
	 rLYGvVVuk7lhhG9vlFG+GLJU2I7Jovz7yMs5D8Mxw/EXXYtwCtgMbZsUnTRGfZnVta3FJf7z9yh4
	 glxSJliOYN0oKVVZRbSDsFmwx3GTO00KPcDpQNl2P9PeNVzYiHc85Z+SuUoyN63Hopd3rsA4Fxqb
	 +NpQMO9iVw2A+jXvsj1djF3OauSgL8t0Gm2YS9
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Jingyi Sun <1045704958@qq.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pNFS/blocklayout: avoid 32-bit truncation in pnfs_num_cont_bytes()
Date: Wed,  9 Dec 2026 20:56:47 +0800
X-OQ-MSGID: <20261209125647.473-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In pnfs_num_cont_bytes(), both `idx` and `end` have type pgoff_t
(32-bit unsigned long on 32-bit architectures), while the function
returns u64 and i_size_read(inode) returns 64-bit loff_t:

    if (!end)
        return i_size_read(inode) - (idx << PAGE_SHIFT);
    else
        return (end - idx) << PAGE_SHIFT;

On 32-bit kernels, both left shifts are evaluated in 32-bit unsigned
long and truncate modulo 4 GiB for files or contiguous write ranges
>= 4 GiB, causing bl_pg_init_write() to request a corrupted layoutget
byte length.

Observed on QEMU ARM32 (multi_v7): pnfs_num_cont_bytes() returned
0x10000 instead of 0x100010000 for a 4 GiB + 64 KiB contiguous range,
and returned 0xfff00001000 instead of 0x1000 on the !end branch with
idx = 0xffffffff and i_size = 0x100000000000. With the 64-bit casts,
ARM32 returns 0x100010000 and 0x1000 respectively, matching ARM64.

Cast `idx` to loff_t and `(end - idx)` to u64 before shifting by
PAGE_SHIFT.

Fixes: 6296556f0b31 ("NFS41: send real write size in layoutget")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/nfs/blocklayout/blocklayout.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/blocklayout/blocklayout.c b/fs/nfs/blocklayout/blocklayout.c
index 82873ff370ef..f3401b367991 100644
--- a/fs/nfs/blocklayout/blocklayout.c
+++ b/fs/nfs/blocklayout/blocklayout.c
@@ -885,9 +885,9 @@ static u64 pnfs_num_cont_bytes(struct inode *inode, pgoff_t idx)
 	}
 
 	if (!end)
-		return i_size_read(inode) - (idx << PAGE_SHIFT);
+		return i_size_read(inode) - ((loff_t)idx << PAGE_SHIFT);
 	else
-		return (end - idx) << PAGE_SHIFT;
+		return (u64)(end - idx) << PAGE_SHIFT;
 }
 
 static void
-- 
2.43.0

