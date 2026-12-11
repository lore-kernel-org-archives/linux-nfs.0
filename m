Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021613;
	b=BfDUqLG7M5sJ2vz+mr+t25+mLAH+5cbs8n3SMttpsvyFpIUfxQ+Auw4rN7dLXaQ47Ff6
	 KW/fIa6hR6K+rDbU2ECRaDha3nMrBYpGQGIYK/HUobOuWVRF4oGXDPHRLNFcJ8dAMAxVa
	 tz+rIrOhWSFWH7k43WuztRyeoc7hQXJKLnuZvLlU3mEz9xeKhRYb7IAGAN7NvRxORl8UR
	 mN6/WMCsocWkhUaVjf/XEEzelykX5i3Qro82hz4YWIrGqj8169DD3cEkpW1PL2ChfIZLz
	 HWn0z2G7NuoID8rRyTzBJgNiflOVEoNVSnsoaKl+utrGtImjjcfupXxV1EjqxuGdmiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021613;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Xtb36RGz0GZJdwsQoawPGR9XL+Rx/mbaDDIdWXncpG4=;
	b=Wtl3RWpL84YS1mLCwY8kcIWfg9+E06vXJ2ZKNEGvVHFZvm3CEcf2OO26jbKwsadaQjig
	 VGQDX5E6Aa9xcLM/9jpGfaiT78pFqI5X4epw8zzDLigMBwapXWTXJHZE8TGvg+WCKmYeL
	 d9lkaSy+q5Q6sTO9K7QZQhwH/KeZ2EHdblp7k1k5uQ5AlevS3UkhiDP9reKbBdVWh4Aas
	 rFmlhdVj6IACvPkUrKkBXJ5pYnPA6dgoqH8KYR48QSmM2qzd85uwDYeb35/reg2kkzQO8
	 j1BobropQR/e73k3phMEHrzNQPjwlA+/T93Go8iGKsNTfkDT/auqe7RUPE3qikZnMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCsZ8INN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F43E606A31A;
	Fri, 11 Dec 2026 20:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCsZ8INN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021613;
	b=0sfzZgV76WHC0eH/bj2a1woBtmXvocBFKbebrY4vYdKXqQQV63qBFjlmnOkNnDsyRtFB
	 0ZlEHMY70TD2wBqE3u80z23Krgdn2fLLnOEpUO+rhigXJoU7tQOU+ObnfTzh8yN3myjUB
	 fmwV9MGgzSA3vIoHkJ6UEe2lJZ4mC5WXO58QAnhHceWaYShGz8taVLTxHVp39MlwfSRFy
	 73mvEMfMMw9Rj1Os9fBq4xvdWgnWZyHxgbdWnlztcCJ3NzeU/b7a1fjYeoE4jHNUQnouk
	 x9OzBWfAqfNXZS0s8QqNrAfklhW3fwY2Wm233hyCdLHB1dwqsvw8gUhVZuYnBnkVk4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021613;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Xtb36RGz0GZJdwsQoawPGR9XL+Rx/mbaDDIdWXncpG4=;
	b=TDhB2DSfjsldLnnPR0RCUbGlD9ZluIvpPS42lMV3RUpaN+3JbYbBFutK0/03ciivebh7
	 l0ogtqh2gomdx4oM+Jy7qfiFmMKalu3Hzy/C08U3te6RYSgJ6PkpUCfBOs8X1Lccm9kXW
	 IptD9ZNCKuVvL7Dc5tt+XnxU6oGmh/5JKjyGbz4D+Z6XHkRs9dkk7ZCMHO/JOchEXiwqT
	 FPBYtHhcPXZKGHacZBioZBXu8gNzZAsMAcGW+3dS1DxSrAGZ6pAp0ru1Cn8DtYTl1YXMw
	 2uQtbHUkJOuRZ5/Ghc6LemnB3uoJGPT8LB3CQrS8r/8Fi+R2KmS87pGUI4qkLxteHxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C53241F01562;
	Fri, 11 Dec 2026 20:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021613;
	bh=Xtb36RGz0GZJdwsQoawPGR9XL+Rx/mbaDDIdWXncpG4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kCsZ8INNR40kIIXW+4c59hHvR9C2o8y1ulLY0ym5NlBQqfPnZNDWXInmp7wDBv8rq
	 7HkFa7zSp2Envlon5Cc9jknHH+EX/MSo3sHrx5p4EGRij7hhNvmW2f51+LXQe6dunF
	 p22rlipHBk+aRPiFjGMmLyLfCm/ptUsmZkFOlEgHZp4RxXcwgtXTvkjk7T3g2M1Xq/
	 YAf2pNbj7uu7MbZjLGrpn6tDzzvzuKgn7slPML40XRNMF616iV5Lxh3EnN8pxWGTcq
	 8et4Y7JbZe1ccS0fSkQujFrutJRhnzvuluuhRok/Puzs3J1PPOwip2pS69bDlZz4JV
	 SPyn9JzlgO3FQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 559E152A69;
	Fri, 11 Dec 2026 20:40:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.6.y 0/2] NFS lock list traversal fix for 6.6.y
Date: Fri, 11 Dec 2026 20:35:34 +0000
Message-Id: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJZeHGsC/02NwQ7CIBBEf6XZs1sLJlvjr5gegC4WbcCw1Wia/
 rugF4/zMvNmBeEcWODUrJD5GSSkWILaNeAmEy+MYSwZdKdJaaUwesE5uRsS4UGR74+WufM9lMU
 9sw+vr+0M1FL7huGH5WGv7JZqqkVrhNFmE91UkXAcl5RmrHz/9wDb9gEbGIVhogAAAA==
X-Change-ID: 20261211-nfs-lock-66-316f78bee0f7
To: stable@vger.kernel.org
Cc: Yang Erkun <yangerkun@huawei.com>, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021334; l=1815;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Nu3xFiyeAcc8t9cIKlwL+uE9pSJNqOlTr0U9dMVs1mI=;
 b=4p9BYwRiyrk1V9iAtFRyWxG8i/Tw8pi93nhzL8ZZxSN2pt68ExvUnEQi7R0dGe4JYgGG+C0/r
 2UtK4sSmrLpCx69/cA2gUMfkIF8TGD/lJAomhUa+44hMrjxwZgC5Yjn
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

This backports the fix for CVE-2026-72472 (nfs: use nfsi->rwsem to
protect traversal of the file lock list) to 6.6.y, together with the
prerequisite it depends on.

1. NFSv4: nfs4_do_open() is incorrectly triggering state recovery
   (0460253913e5), a clean cherry pick. It adds the session drain that
   the fix relies on before lock reclaim; 6.12.y and 6.18.y already
   have it.
2. The fix itself. The only difference from upstream is that 6.6.y
   still keeps the lock flags in file_lock::fl_flags.

Tested on v6.6.164 under QEMU/KVM with CONFIG_PROVE_LOCKING=y and a
loopback NFSv4.1 export: fcntl and flock contention from several
processes with blocking waiters, lock reclaim after an nfsd restart,
and 400 opens/closes across the restart pass on the base and patched
kernels, with no NFS or lockdep warnings. The race itself was not
reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Trond Myklebust (1):
      NFSv4: nfs4_do_open() is incorrectly triggering state recovery

Yang Erkun (1):
      nfs: use nfsi->rwsem to protect traversal of the file lock list

 fs/nfs/delegation.c     | 13 ++++++++-----
 fs/nfs/nfs4_fs.h        |  1 -
 fs/nfs/nfs4proc.c       | 29 ++++++++++++-----------------
 fs/nfs/nfs4state.c      | 12 +++++++-----
 include/linux/nfs_xdr.h |  1 -
 5 files changed, 27 insertions(+), 29 deletions(-)
---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261211-nfs-lock-66-316f78bee0f7

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


