Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752040;
	b=n+8INQqOH75RwHv2wbXvCuYZPGda0d2UyPBo2Wz8BouvKvqBvfsMabivSFGlShcwBLV1
	 5rX4MeeXbym1kA5iEzRFQNijiO0Lh8r1PfqZlEQuWFBMjpYJW3DsIpBJEGarodlr1WVr3
	 5GUEQJ207MHXi65kAcyg9Odmay2HU+WgiHcip9W+lwFs8crqTZNAc4h9m8HNplvLQOIeU
	 U5eCX5V6MYnjbsKkga1QaC2cnzzvZeBklUEXnVY4RZcfBzk+HWunxHuGa30igjOZfa8dQ
	 8qlZ8/LtcobB48aQzu2cOk9WRKM1Rn8ea3THCVtnqb36Iagx+Gb/9Rj1XPZtJjrBnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
	b=o7R9IcyVcvaXtpVe0LsQjPnJuh3RL5HBE5pKOFWYxdqm7K8KuwpGbetB+H1seACV7KNA
	 wpbKgsRpNmQO/E5GVClNHg5xtp8pwVBXp4xd1a1as3BIoQ0/aMiqWFmKxu0JSC7ywkydh
	 G9iWCAluQrKjSCagS40JAX0cobXTBulw1w7KI0LLxjyJLBZsEmBEhGGwjF5cRcnIBBuLJ
	 BtFa40ktM8eaOAx+vdkY6eNv0pOKkmQOyh+EIAHNrGk2wrOmj1BLKPH/s750R9TDlyfSO
	 RmmYG0uzc3DcH+4JC09Ya/mMsU8BFrIpWxP4V0CVuBgyiNwCiJLZG+9bw/OHd6qEFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=o7uR9r2T;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017B3606A335
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017B3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=o7uR9r2T
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 145033F71C
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796752037;
	bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=o7uR9r2TT7m6FzTuIQIjVEgrPPNyXR4Vl7FqOWWJHjCKhIOjO9mMN/Iw9TS4M7MBf
	 KWTmd3R/yLRo4yzVeTi4C0rOeeaZVjjXbISfNiYOkY63Egmy+GKPIlkMoRV20QRLH9
	 QGM5edyO768ewOuA6owKmp/7jV8dCZKU4gV01L1/wTJcewU4EBEbyL0jaSOfOVovSV
	 PXMD8AE9QAEqqa3h/lv7dU1nJyjfyfMS636WGHiLs7z4E6ZzyD5435zH50ZNGYMuKO
	 CVA9N0OCxxxJnp/18zdvYixPe+vqTDYvQwY26YHSnTU5dL+DZsqpjD/RuZyV/umdni
	 OZ5As2+Z05AJwKZMiw+tgH7d+oUXCjDDJTgG6Fx7I1E3PwCDdlUCswcktFxHEWzBf4
	 8JQkfSBKqmrqddEKTGsLvECs/oZnCW5hUCT90Ow876TNY8reRr7p8c5STHCnNRsqj8
	 fL23i7VgYKavxxQ4TjT0m8d6eERTlZ4ApCk+/4Ak1B6Ak0XcfYCFDBm+Hn685OZDJD
	 rCDyptxDdVxt0SLnbaeDoH/YkHBlhDo1Ptm14mlk2wEYKip2Nm29cRn3+pWTYHpcYN
	 0d1YdvakfUGLp5O6Fjtw1i6Ml5YBlftZaJvxnjG5YulXEojNOHbHT71+2t/f4exM4j
	 N4eLY+MzxA8O4BhNIRnEFaZI=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a17741243eso10245e9.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:47:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752036; x=1797356836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
        b=qk9gPg6O949ldzco1U6uYfe09/N4FFxjIUwNyuT5301uPV0s/WlQ4SoAUhaLhT8TP/
         IuBEcmrAyk/K1MkyhzaJ4bFsNKiLaIrPTmnfUNATfmeCYRwUtaFLcGieLO1ICxlB7NpY
         o4NAs8dkh86aJ0xpoSrRxXRaKPUsJPg8pv9X90erep3FQRPStcj6TgXpMxCDtPqtugdK
         PPM04TlVbmw8adIeeYh4eXEI73SgPvo0fBjTqzcsE1AATHKYd9NfOvS5/aaUvkQ9H758
         /SqjsiNNQtPAiaCjmkWe7caHPc5xP4gG+qZtYrZwmeJibKU6pU35iATrZBOiwYwGr3bx
         WiDA==
X-Forwarded-Encrypted: i=1; AL+hErFTJBAyWeOHtVcvhlJ4yA3qcRo54bS30a1tkXB2WC6dtzRwoi2JQGUkBBJhngiqVWnuM4ZFV1HTnMs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SwIzqCOW0Gp4azF+p/WLvibYq1KJ0K2LaxF9yDw0oQdbbRnlx
	zfgGb/THwtxrz/Wm2CHmK/9DDwawUNM4sjDbcWZMIi2PfqVosylzlV1OqfOnUv4U6z3Kn6TS1xh
	theJH548mfLt1xyHZBLIY5hXLOVBgwW1polbheu/izOYfkvHO40q/MS8fWRI00MoFvzmMJlm07k
	Bfbg==
X-Gm-Gg: AZFdTZcKpZo6rsfD3zZfbrPlnuaCjMVFmHU/PWrQncqtMcJ8QuJcim5P2u60cYcH9eF
	scww2bXlKvWu3RKLGBn9gYzGV2MTCqZHrR7+HuQBjOZ9bnNhN2c4QLjIwYK7k/TK2WmDbj17KFK
	z6aCFRQuASYVz7weCX7zXpUH0sVI/eGMH3MHLULUb9rjwWEj5ra9HVsWvbtqS2tQYkk/Lh/zkR3
	Meh3OcCkZjnRoz/acaWVPN7GM3dzYctrIrkGc2Qr747STyFhu8HrEmhfbscKRrR4ehIVouPW+uy
	3bryIZSNLY84LioP011K1igSKCnYnD1w6bJzWYovWtT4mWfceSi+hyPQJfEhrI+0B/v6a1CYQD4
	P14V/q+ZJLx4hoIJRhqozHIkmjIvpM3JN66ey+6C7V++ZEZ1/SiQB2OHqaXxKi2kObic055EyV6
	gB2fGNBt8x7uR9aSFStmHoi3YNfeSgqqljYiiQBaTZZfY=
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr1274915e9.22.1796752036543;
        Tue, 08 Dec 2026 09:47:16 -0800 (PST)
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr1274565e9.22.1796752036226;
        Tue, 08 Dec 2026 09:47:16 -0800 (PST)
Received: from localhost (cos2-04-b2-v4wan-171603-cust203.vm10.cable.virginm.net. [81.105.59.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed62663sm518235e9.3.2026.12.08.09.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:47:15 -0800 (PST)
From: George Vernon <george.vernon@canonical.com>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: George Vernon <george.vernon@canonical.com>,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	contact@gvernon.com,
	stable@vger.kernel.org
Subject: [PATCH] NFSv4: Apply attributes before installing a directory delegation
Date: Tue,  8 Dec 2026 17:46:47 +0000
Message-ID: <20261208174649.207365-1-george.vernon@canonical.com>
X-Mailer: git-send-email 2.53.0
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

_nfs4_proc_getattr() installs a directory delegation immediately, before
its caller sees the attributes returned by the server for that
directory, which may have changed.

nfs_update_inode() then sees have_delegation is true, and doesn't enter
the logical branch for a non-matching cached change attribute [1], which
would otherwise invalidate cache data and revalidate the directory's
dentries. This is correct for changes made by the client while the
delegation is held, but wrong for changes made before the delegation was
granted.

In the case that the server reply which granted the delegation to a
client also has a non-matching change attribute (such as after the
creation of a new file by another client), then any existing negative
dentry for that file is not invalidated and wrongly persists, causing
lookups on that file to fail.

Apply attributes with nfs_refresh_inode() before installing the
delegation, to ensure that attributes and dentries are invalidated by
the normal paths.

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/fs/nfs/inode.c#L2340

Link: https://bugs.launchpad.net/ubuntu/resolute/+source/linux/+bug/2178273
Fixes: 156b09482933 ("NFS: Request a directory delegation on ACCESS, CREATE, and UNLINK")
Cc: stable@vger.kernel.org
Signed-off-by: George Vernon <george.vernon@canonical.com>
---
This is a minimal patch which should backport cleanly to stable 7.3.8.
The cost is that we call nfs_refresh_inode() twice for the same server
reply. Avoiding this would require a larger refactor, which I'm happy to
discuss if it is preferred.

Tested using a reproducer for the steps described in the linked
Launchpad bug. The reproducer spins up three VMs using LXD, each running
a 7.4-rc6 kernel. The bug reproduces with mainline 7.4-rc6, and not with
the patch applied. I will upload this reproducer as an attachment to the
Launchpad bug report.

 fs/nfs/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..83e41fd43bbc 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -4495,6 +4495,10 @@ static int _nfs4_proc_getattr(struct nfs_server *server, struct nfs_fh *fhandle,
 		case 0:
 			if (gdd_res.status != GDD4_OK)
 				break;
+			/* Attributes must be applied before the delegation is installed */
+			status = nfs_refresh_inode(inode, fattr);
+			if (status)
+				break;
 			nfs_inode_set_delegation(inode, current_cred(),
 						 FMODE_READ, &gdd_res.deleg, 0,
 						 NFS4_OPEN_DELEGATE_READ);
-- 
2.53.0

