Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022319;
	b=C/0hC8NlClGd8URFIsqYjAUAtC72hYSrdKbE0BBxY/N3Yhf8swk2iciSi7daJcxEm13O
	 DP++ffF53f9MLi+ceOAideiVqd3O3e2LC4+rsF6JTKCzgOrNsCmau+PbPk4tSicTuzRFO
	 6vaTvz5xS8DFh/zAQK0DiEkFbr2b4ybGEWDEWvwk0fmWCdkCHTpEZOXAxc/uwm1Rfl17n
	 hQk4yP3JHjzlOrOqw0uJkjbiY/fw9+cykqany6ZM4YoZFU5v6knZk02fssWR3l/ERR9zp
	 23b2DQm+C7A6ybK8pjlHJkbLnfYnx/1rrFRBodjTSCFzOCBrQdRbaauW6/dcLmPmO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
	b=fZ7rOs2AJgt5arEKG1o0UF1lV/ddDSJModvu05ILpdX01ZcrLZxgEeGjr1nj2OEDo2Yb
	 wAOywx7PEnWD2iV0oJnHa9KoV7nD75Q0+Fu3tNIO6j/WnJrvXh+iXuW/fI8MvVZqDZHaC
	 rLYBYDSXvuYMU/VZet/TOlUmVqg2+Mq6J2tqUlBclyzqZkXHMTt/yeAPYt1gFfJcTUcQa
	 iAI11pxt5bFqLvskxmEf+fma61lCYsao8m8pOlUkVVz0q97hjNLJBOSBOKmPms443g+8n
	 p324mfdaySg+GpamG+OYk7z5YFxCIIpQIewwg6CwPbLwQQLlQX6rQm26IT7a/YFhs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7RYZduG;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDFE606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 07:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDFE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7RYZduG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3ac9f49b984so5576455a91.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 23:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022319; x=1796627119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
        b=y7RYZduGC3/Ig3Lhk4DF3MOwj8P50Gqxv6h+BVRYB/xlDHXD5VetlC6yBSUSRn7Bj3
         3+aridDV0OHn5VZSl2lKBQsgPloKJAYkA0Z5fcOUhuEnpCucrw6mXlQK8NyL+Is+smb5
         EpNzr0A7P4gRzVTWs6Ox9rj4CM2qZ/mS2BM61HQTv9FzmaTl1/41vw+tP95/AVHC0syq
         MHbniWlq03vu+elLmOT438pJksg4CzXEgYJX3IZq6VRlq5UrDKTCa4t2HKNiPI7IcO+g
         w3W4VfNA0XocHAaqSQZcMnojBi5UFNMgqxisArrdUt4IOOHChtQ5QU5y6iAgvjuQz46z
         rDbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022319; x=1796627119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu4HgyVMgeszvwh9Z0iXAIFhSig6tpIHUclrPYSojLA=;
        b=bGtVmZq+DFrwnmpgYtlG7aIrnaoELtz8t8wOOs+lmJiwOjbeFZTfSCQsrUFvi8MN54
         nRQb+4ClLwGG+M8at3+FqWn98wq0wOz+su3j2VSLeWv59ZmT5fcARxBwbs56dUVMEQmI
         9Jb885i9MtmooIz5DXkVxS7gWkGA7teKojbIUzfwXeslP8840OhhqJmifiZhjfcmnH2t
         M46P44Dg9BSKTHYiDKcpbYqVnYXy35OW+Mm8oHwiNz2+MHGly3Zz9pbVuFRMztHLdDXP
         E94P5Xl+9SY+2aLwF+epD21k45dJkZv0H8FEvXUyuwWjeR4ku12/mq9m3uzlMspcglj/
         nKIw==
X-Gm-Message-State: APuU4Z+Xo71YlGplxX/adRlTboVzyDba8IDNip55ZK65UuUUIMJzhKCL
	OtzA4p0YATrUoU48jNt7aKGWVkOw8vtVUVPg67svnETOrPUqoen78Q9g
X-Gm-Gg: AZFdTZd8JagPic20WFfUDED2DSCHXtNpN6tx8EC1PSR+oTHyTYVBRNHpXRotWTR0Wzk
	OHsOwPoqighdETHlP5Z0s52md9IFDsHkIbEU95zktiLNXr0Rir69jW2xkjvxpKX46M/NPya+0Ln
	I7J+h/318sb+yL0oCXXTNQXyxs7+5/0CQm6ynSu4E/HsG0puxqcCqEHNBj9SQm/2xmHMOM8t4fu
	3Im9cvDwVhIQ7fpKe3N6A37PhtUxCJejLS8kqCtJqLj/HquXuag8vqOQIk8t50GJNNj0WXVG2sP
	KQ2+jnJ0/9JcGzA9YUr/MmUy+N5P1sOG9wPwpUZ282549YqoCSsObmvuevMm6qJkfd9ASIDgmVP
	jdGV6c8tAvkaymqUOfWiEAkkykynvVb6JqZliqukOsZfx0q7T4VtmD5NAFyS9wcoyPalS7xmOlD
	H4pAqcx5DpANXCOaq1OmhK6lUjC/jPhy1VtXIvVLmkeAUSx4P6FcStXo9CLdGg+Tg+SeTB0+AdP
	mnTonnUB7abYMuP79x1w3rFqfiITWzYD6eL4L3w5MnZdjauZh2Cr7LTPc6UY/zzK9w4y7jj86xn
	vgm6xaDu5fO+NejK8/3ODEekPvi4BhYBrMoE9OVGkNZzbQ44/3UpcQ==
X-Received: by 2002:a17:90b:4d0a:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b41c8dc9f1mr20758586a91.9.1796022318636;
        Sun, 29 Nov 2026 23:05:18 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm50310443a91.7.2026.11.29.23.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:05:18 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] nfsd: reject LAYOUTGET on non-regular files
Date: Mon, 30 Nov 2026 16:05:11 +0900
Message-ID: <20261130070511.65684-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

LAYOUTGET expects the current filehandle to identify a file, but
nfsd4_layoutget() passes a zero type to fh_verify(). An authenticated
NFSv4.1 client can therefore request an RW block layout for a directory.

With a nonzero minimum length, the block layout provider asks the
filesystem to allocate the requested range. On XFS this can create
noncontiguous directory data blocks. A later CREATE can then index beyond
the leaf directory bests table and cause a two-byte heap out-of-bounds
write.

Check the dentry type after fh_verify() so its security and access checks
retain their existing order. Return NFS4ERR_WRONG_TYPE for non-regular
files before any layout provider or filesystem callback is invoked.

Validation used an arm64 kernel with 64 KiB pages, Generic KASAN, and
lockdep. The full kernel built with GCC 13.3 and CONFIG_WERROR=y; the
changed object also built with W=1.
The unpatched three-block directory layout trigger reproduced the
out-of-bounds write twice. With this change, directory and symlink
LAYOUTGET requests returned NFS4ERR_WRONG_TYPE, while a regular-file
LAYOUTGET succeeded. The CREATE following the directory request and
NFSv4.1 mount, write/readback, and unmount tests completed without a
KASAN, Oops, or panic report.

The patched behavior was confirmed on the nfsd-testing base shown below.

Fixes: 9cf514ccfacb ("nfsd: implement pNFS operations")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9a..92a92b3e6d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3082,6 +3082,10 @@ nfsd4_layoutget(struct svc_rqst *rqstp,
 	nfserr = fh_verify(rqstp, current_fh, 0, accmode);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_wrong_type;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lgp->lg_layout_type);

base-commit: 36fd4049e3c2bb901118e11be63bf7a7922bea8c
-- 
2.50.1 (Apple Git-155)

