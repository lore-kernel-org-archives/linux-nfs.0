Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289271;
	b=qrNkJFuLaEI/fKjePaReVv7yMSkwRnDfkNcHObYrjex/ntO/7crNxomlJPTqh8NV5TUY
	 Q5UiOJEsih4YqQ3fjjsWRg4NVwhcEZ0Z0jvNvsgVQgL/RNow0kdSRWix/iPNIgGGt6DLM
	 l51yVJeLMnhiCVqEhcX/YzpnvguO5WluOxj8bxBrpTtr3L9xtky4gZwdsMEHqJkK0RPVD
	 bOJkf062CXRFngMW3x8Ecgzz9rF8YgEcE+kb/zgurfDVUBn90Pmj1pXUPCPHsFYopnLzE
	 iLa9uWGqXAl9sx9Z6v3uPgX/Lh8oDoSnayRZwfn0HEkLDCAt7TI31CuB3BSrjkG9PGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6xoqLK2ywt+TuZtppcom6AKmxnIrvcqUFJa5kcczHr8=;
	b=ow4oe0vXd0wYwkf2OBoc+aIqmiTkZ2TrU/GlOzmRXa9HBW0nDR3pTuMNnelQiPtFzA/x
	 ppfHQuQr0RctwetGkdPLImMZTfVW0moWsur5lK0rOeiuNJNkpfu37L1Xukt6Z5v53H3zi
	 9Y0nhkZiZLHigxhYNeZYrKp2/5sOJlQDBL9fVJisOl9DT9TZiJPn5YeaJadUPlJodTII9
	 Pg/hjzMo+jJaBuaexvQex7z4egOw/dKsaDSTAhRz5j/2M/2pLgQTYBJWGkCDu+MXW8rAK
	 ogK5I1LoBfnCkRdbxGw+5FXD6kCBz6IhH+OHwvy2aJOotfNrvn6zQtkNcKKVFlwAEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=in9ZiDjm;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB8C606A33B
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 23:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB8C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=in9ZiDjm
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d556c05dso6346946d6.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289268; x=1797894068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xoqLK2ywt+TuZtppcom6AKmxnIrvcqUFJa5kcczHr8=;
        b=in9ZiDjmu3sG2kBECfKCIk0scHRE7GDSr03qgOt/SnxDwE7QffxcD3xJcMbry0H0Hy
         ObQicVKdC8i6HYV4RCqdPfDQC6QAmYECqFVFwovHlCCLTXY2D5Yb1ODkUvVUz/k1FuK1
         Zy7nHecMa6CSm3hLVifbGu7AOWGVwHUoH16LOmJwv7wYRNnCM1UHKp8d6VXDaZOzg0aO
         6LmrujxWuIru3W01563TYrJfqF/egnodOW+WiU8V8yyuOKtDaa0ggSoOs8OxDCRFGJts
         fZCieq2wc7J3i5Hpa1p9HgtZfe96qRU1qzsnBIDbn6XOJoXrq5S5ttBgt/7ZamWt5X/y
         J4lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289268; x=1797894068;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xoqLK2ywt+TuZtppcom6AKmxnIrvcqUFJa5kcczHr8=;
        b=0qJ1hR8kuNxzQFm50GkfA1p89Bu3YiGr0G+u3f2kzT+OWD8OIwOXOjuk2TAPEBwMe3
         /w8pgt6g4jszKlC3WErwXHEkqzJSy7fy3UeLbIlroIwjn99mhHkBo6lfSJOG/bHbpEa6
         t/rHeexzj4YhkDpS1ME+fdWP+TbieHx/92+wr+XUkNM93YdRBlLaHZ/bzxHlYMKLiKu4
         KgT/5PThLVT6XuWT5Lv8S2H19gxj9xPHNYoPMR56M0QIgNxFBiHs/1XfPsQg+8To8fAC
         r+Eqhkk49a+n3PoeLDWKNotpnQPgnW5K9hOoFMbNGU+tPraC9uBFhTJad3CrMhGJsCAU
         F9DA==
X-Forwarded-Encrypted: i=1; AL+hErEGcHuM/abOrNt8tA8e6ET+ZOUzK3idF1NSaJQUjaSO1BZ5kOqTuyogT6j9F9N+Ml4e3fFEzGOpM34=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcYLBCqKm711Sj26/bfYXC85/rDZev5YQgKJ32eblfdoqsCEqg
	vBTvgOMzckED0tASy0/vQ9+jhN4c0MfG47C/44q0AkGh/uf1xzKGur/c
X-Gm-Gg: AZFdTZfdSp/k4Vkt1Z/0KNXGnZGWlEIajWYze/deMNhqn9u5SCoBXKrsphlkzlCEVo3
	vmxF6A9n74+7qY3PwxKAX/3efuXmoPK+Ijum1ayAB3Clm8JI/phxMtZRcJBlBiF+T5ToZGHiqmc
	uAP8OPRIB9bMtHUN3HiPFsuqzllCgJvgVWnL+T5njdsjqR8xddCob0UIoywRkhfZK32DmAig5j5
	RVHT8kHtjEPiLbL3ZeSjAP7sjy1ZFG5+t65wbbMUotMc10xlwqiLmGktPRDcYmhUf2xLDP5oExD
	JXO3nrnuPc1OJ7Y+9RVOwoSV0bXz45BDFXI8bQCTLBCLhQPCiFeYENb7NOuKwk5RWzx80UG7y8t
	GFWjaHOFm58R6tm4qzoNX6+yzfEkrOswn6kpyG9wJrKNvOPD4NbjWkZLOtWW9vzCgh7trmnGCsU
	SZVQ9i/lvNEgtRfiQVcFlc37U9TqX/2m/XClslUlzEbn1CKTxmTYs9cC6hJs0V0e8YlSvSQYq5w
	4yIfoO0VvMNPvljtodqvZlNW1G0GXLrxvIjxd+APTOvnvnQsDHA30mm6oawMe6rYtYAdBSjlJT8
	BEm3vdRVlNGcA0Xq43c1Ok70HbSW3WEs4aQCj7sbb1OHYbC7tKyC2sXMnNJXBVpVdQJiE4QiNei
	ck2e03BD9g/326I7oGh6tu/dPE8mIFJoCGF01
X-Received: by 2002:a05:6214:4306:b0:921:3439:58d4 with SMTP id 6a1803df08f44-9242313eac2mr7915976d6.36.1797289268002;
        Mon, 14 Dec 2026 15:01:08 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d0f4dsm2884266d6.8.2026.12.14.15.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:01:07 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 0/2] NFSv4.1: Serialize CLOSE and OPEN_DOWNGRADE per nfs4_state
Date: Mon, 14 Dec 2026 18:00:27 -0500
Message-ID: <20261214230029.17198-1-achillesgaikwad@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In NFSv4.1+, __nfs4_close() does not serialize CLOSE and OPEN_DOWNGRADE
on so_seqid. The NFS_O_*_STATE bits remain set in nfs4_state->flags
until the RPC completes, allowing concurrent CLOSE or OPEN_DOWNGRADE
calls for the same nfs4_state with the same stateid. The server closes
the state on the first CLOSE and replies NFS4ERR_BAD_STATEID to the
other call. On OPEN_DOWNGRADE, nfs4_close_done() passes
NFS4ERR_BAD_STATEID to nfs4_async_handle_exception(), scheduling state
recovery.

1. Patch 1 fixes the 15 existing entries in show_nfs4_state_flags() to
   pass BIT(...) masks instead of raw bit indices to __print_flags().
2. Patch 2 adds NFS_STATE_CLOSE_CLAIMED to nfs4_state->flags and
   so_close_wq to struct nfs4_state_owner so at most one CLOSE or
   OPEN_DOWNGRADE runs per nfs4_state in NFSv4.1+, leaving NFSv4.0
   so_seqid serialization unchanged.

Based on trondmy/linux-nfs testing (089be476fb95). Tested against knfsd
on XFS with KASAN and lockdep enabled:

- Concurrent open/close stress (two clients, NFSv4.1):
  NFS4ERR_BAD_STATEID dropped from 32,259 to 0.
- Overlapping O_RDONLY + O_RDWR close stress (OPEN_DOWNGRADE vs. CLOSE,
  NFSv4.1 and NFSv4.2): 0 NFS4ERR_BAD_STATEID and 0 recovery events.
- Forced teardown (20 cycles of SIGKILL + umount -f): 0 stuck waiters.
- Regression suites: nfstest (1,387/1,387), NFSv4.2 xfstests -g quick
  (no regressions vs. baseline), and pNFS LAYOUT_SCSI all passed with no
  kernel warnings.

Achilles Gaikwad (2):
  NFSv4: Fix flag masks in show_nfs4_state_flags()
  NFSv4.1: Serialize CLOSE and OPEN_DOWNGRADE per nfs4_state

 fs/nfs/nfs4_fs.h   |  2 ++
 fs/nfs/nfs4proc.c  | 45 ++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfs/nfs4state.c |  2 ++
 fs/nfs/nfs4trace.h | 32 +++++++++++++++++---------------
 4 files changed, 65 insertions(+), 16 deletions(-)

-- 
2.56.1

