Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982826;
	b=Flsmi9Dh7590sFFdiPLv4g+G7mIstkcwct7ZHZm/6khX2Dr3JWMNL2SX3Iav7NdVCXYI
	 mcNwSabitod4BqKMii0OlJeq1KWklzJj/0dLDAQwv32fMqEO0ntR/djF8HPU+Ke9icDcG
	 RGDo7/ExyabmowqeWDTwDLSRuUo9U90e/kjZMoQXfKqE5B59zJ13FGVLpsqqLVjPDOKFI
	 ZaUyasZuN1qaiN/fDg+DcijcK7W3DAUanOwQBhyJucSRUfxD/GwpiC2dH6ku5MfKHraR3
	 lsBC3Xx16MaTdIwpEDmjChhHtggjY2ivtMhVpKtwVh4c1U46ZKUwT0S7dpcjwQBdjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Wk9nm613WQP3R9RRFTBE9a6Vi3A4OQxCYMxwidxhsSc=;
	b=fy0RTKePMdWXNThuBaxjmkXc8zQnZNsbAWRYlcTpwGPOffGQ6zKNqW4x724XJrgPQwqD
	 BU2UBPxIJiF4qHT1Ua95iiLiWhF+u5jcZr8J6KgL0imXuTpaB0iXHu4aMYcKLN83xz3R4
	 KMMUv7B6OutY1xVEUT2mMJzZ5L5dTCT2gcRhfWgYa+tssYef1aG7RbvshCb6RJXiUgxGj
	 5m75d4CfnaOJ4DrPBVjgNH3JUAhu5h48TxPE8/Zb/RBiM/8WcQxen+RSM4oPWW3mpN93X
	 iN/H+5Nw+zKdLZVkgjv8Mx1c6Sa84OkscncFqnO8avkLvET8maeAgcI20mV1EiGWxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pw3aEaAh;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B80606A31A
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 23:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pw3aEaAh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so2074484eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 15:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797982825; x=1798587625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wk9nm613WQP3R9RRFTBE9a6Vi3A4OQxCYMxwidxhsSc=;
        b=pw3aEaAhyLTwkkLQiexmLsPWFomtTFH381luda822nF5wdZN404xYnLG6LwH8pRxfK
         WrcBX9kt9Uu+qw4cEuuj9wVDtYc2bMvkQQnmbrCfZRn37UNG1bNYwXlA80hqWfiwjZlH
         2WmA1g90PKOiaqG//a8djVjqPZ7t9iAuH5SYSJjU8z1aVG9Ma4h1md+8FKTI/XH/aFsk
         6Y6AyIEWunRVhoKtneZhN4dW4BDUs+gVZbW8d7zZOOr0uGGHt3QYJzGE6b+SR+rVsXsT
         Y4g/4oSP3LqvsAYxrRAfGkS4bfN57OmqJYTIZyLDqEZ+M8HRavMe/uJoQdpdvJlMhoPh
         oOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982825; x=1798587625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wk9nm613WQP3R9RRFTBE9a6Vi3A4OQxCYMxwidxhsSc=;
        b=ptiVAcki0A9P1l9LeD9n3FRv3PGn2rmywjTS0s2ZGM+KFcoYn2VAw2R1NTQVOl4AOH
         A7VGDUTEFEbqauPtsuk8tscNASUTJM6nKcWHoA+n6/7k9ToGyjzi4SWu1JQLpf8W6X53
         Y+QgZ6Bupf5FCI3dK7KmGZb8fRDKZk8t2nq2mB0YZAv4OMFxxlN4BzVzceqW7ctvaw6u
         25J8Q+ZUkcGZTvtOyew9kh9sNW4R57I/mAIpqwx0CS5KvX7/VHANUhzK3gTDuEzHAjUG
         bZtPBjg6Hp/QghPR+tp99bhGiAF2h/ZiRn3CyEIqOPCYBPoxKEVq10LQHIOWteauTq+U
         yRnA==
X-Gm-Message-State: AB4q+uGRkGUDOq/DOqWFPRBGuIWWNsRSDNLIwimwFfvOpiedsPD3+dRA
	fFIkh639tvJnWWfKgqPD1Fc6uq5KwDeukQrC1OO3Iq3xXHPTYEBFCxppYDLkCMSd
X-Gm-Gg: AZFdTZeV0Rb2tQDyHwm1Y9x559F2GRvdnsjJqoyWDOsPaR1xOfMqxIrKPcFie+90/+F
	n3NAjKzluRJEXd+HiabL/cTO96N5FyBnoPCKsvZw8K/4qwHLKai9ST6K2NR5OkK9WZklJC68H1g
	TosjKdtP/7Wi8ppHByEhnQ1ta1IgdwRmzNWYBfXG8EMB5tJrwUKh+cTn9BYsCM/gZTe7kRr856/
	SPlSRhzcNZrOPzj75zS/gEOOYHWFlTpVFgrDFSOGrND/PC+DhHjo6i5vzlJqgHIa52XDowfTx0G
	9E6GfNDgkKTWAhWNRmFPO5nfN+tBhSwioDlJHhfaqLv+zYhLvoHlY3PMLHcuozE7aJk9uFaoK76
	Tolo/bsE1x3JXp+UBLajZDXk3CGnzb38v8QctDw8PrwnkpAdM2YxmQkAIdoTXHvqbAlDJDH0V6B
	BNoEt66F0NSRFTwaLq/Alt1UjXHXvej1pkckFIlarT6CaR3WWBLIuraVuWxEe3uPzRiuRGxyIVP
	VNWTZL/dBCR+QP5YR+yjAHWKl1Mbj1DloquMATrMjJEgmuJNWdhuFKzjNYsSuA5JreyszsWDnBq
	uHR2N8KHBQArPVb3wjczXai5QpRdZGumZz4QhuKR8oi1YXTd8ZMa0G3JxtUVaxdG3aywCqkQmRf
	ZgQZAguBztkoqtSpfeAjd3euanVmkhHXZ7NZRDbxomvxurRygPZeSDZGIW4rcDB0X0Ru4QTlUJ2
	uGWrnW+aXf6vAc
X-Received: by 2002:a05:7300:6d21:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38b27881b72mr4843449eec.16.1797982825110;
        Tue, 22 Dec 2026 15:40:25 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm36757825eec.20.2026.12.22.15.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:40:24 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Chuck Lever <cel@kernel.org>,
	Dan Carpenter <error27@gmail.com>
Subject: [PATCH] NFSv4: Fix fattr cleanup on allocation failure in nfs4_try_migration()
Date: Tue, 22 Dec 2026 15:40:24 -0800
Message-ID: <20261222234024.3373473-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfs4_try_migration() allocates a page, locations and fattr before
checking whether any of the allocations failed. It only assigns
locations->fattr after all three allocations succeed.

If the page or locations allocation fails, a successfully allocated
fattr is leaked. If locations was allocated but either of the other
allocations failed, the cleanup path also passes an uninitialized
locations->fattr to kfree().

The locations structure is about 90 KB, so its allocation is the most
likely of the three to fail, and in that case only the fattr leaks.
The uninitialized kfree() needs the page or fattr allocation to fail
while the larger one succeeds, which I do not expect outside fault
injection.

The free through locations->fattr came in with commit c3ed222745d9
("NFSv4: Fix free of uninitialized nfs4_label on referral lookup.").
The leak came in with commit 37ffe06537af ("NFSv4: Fixup smatch
warning for ambiguous return"), which moved the fattr allocation
above the check.

Free fattr directly. The local variable is assigned before every
jump to out, and kfree(NULL) is a no-op.

This leaves the return value on allocation failure unchanged.
Returning 0 there is intended, as the thread linked below explains.

Found with borrIR (https://github.com/fzakaria/borrir) and confirmed
by code inspection.

Fixes: c3ed222745d9 ("NFSv4: Fix free of uninitialized nfs4_label on referral lookup.")
Fixes: 37ffe06537af ("NFSv4: Fixup smatch warning for ambiguous return")
Link: https://lore.kernel.org/linux-nfs/4f6f3f08-3d46-42ae-ad8d-175e3ae4b4af@moroto.mountain/
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Built fs/nfs with LLVM=1 allmodconfig on v7.4-rc4. The borrIR
allocation leak diagnostic in nfs4_try_migration() disappears with
this change. Neither failure path has been reproduced at runtime.

Backports to trees without 37ffe06537af will need adjustment as
that commit introduced the local fattr variable.

Claude assisted with finding the issue and drafting the patch.
Codex assisted with review and the commit message.

 fs/nfs/nfs4state.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..cd9a3b8522ed 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -2157,8 +2157,7 @@ static int nfs4_try_migration(struct nfs_server *server, const struct cred *cred
 out:
 	if (page != NULL)
 		__free_page(page);
-	if (locations != NULL)
-		kfree(locations->fattr);
+	kfree(fattr);
 	kfree(locations);
 	if (result) {
 		pr_err("NFS: migration recovery failed (server %s)\n",
-- 
2.56.0

