Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119764;
	b=Hg/3aGLSRLDpad3oJgy62jhH9rdLiVgEI1c+Sm5Tv2BVCx3wIIyMR1zmIRd26meadYjG
	 IIQpKBz26g8NeruD4kkEQosiVNWXaZcHhCcT/nxAQzvJOZ+OgP+cfig5iuJOA2Iez+VNT
	 mCweKq68diSqYTqQNukFq7s3STAynFfPPJ5jz9Xl0VapqWlE56WAGTW2R5bSN5FRQHtxo
	 ocQxtBpW8UR9q/jm4ZPLktHEQqo1pYondBrrxF3GOF4O8aOxhisgKREOjzlWw1saGNNR4
	 9n7E5QfO29G7N4yHrOjihi2Z3n1Kxn1M0LcCx6LUfCLv0kQ0Xt0xYqHYcIKV/iG+5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vg8KkpAlWJSR0O1ImK25ROC47+ApxyBQemYqUag9L48=;
	b=J6fRN7Q+Cb4wanPVkED8FgkbqV1bTLdhD0J+FJJQ/hyLWq7MHZqDS7EmeEzoiK/oJl5k
	 roiem/DYHxf77cft8S1Dtw8Rg19MuvGxGhAhdg2WkNiRWaN8mE70lvFy4xnQhBgNTRgtg
	 KSirFwW3ktSAP0frrBE/yX7hT1L163xjtFGQGMOzfQwpt3A1eKUeydl0EgelmhVbBilP5
	 01MiCpksh6RGeffEoCHDwQ9eeiCEWareMgPitbBXuHy+ISMyECRx4+ruF7PpW1m/pKqZb
	 0O4OnljZN3XfBnMYvPxHRTmvvYScpxgR+2SxbzvrSA94QUosTv+ihnZJ3LKlsB6C+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbPcvE41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABCA606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 13:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbPcvE41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20DF01F000D9;
	Thu, 24 Dec 2026 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119763;
	bh=Vg8KkpAlWJSR0O1ImK25ROC47+ApxyBQemYqUag9L48=;
	h=From:To:Cc:Subject:Date;
	b=JbPcvE41rXeQ8bJIFPOi1rCAUOkWygWznqRzH/ZhcBTZQrQ6hc4KDzswG22t+v+E2
	 5M7q7WuW7Z6p7FiZfTapUjIZT/4NeVteOBhMzsdCnNOCkvanbEEyOWqFFzrZrbWc6B
	 OfYFou/gSxuiirOf+Mew642GYg5/VrvXKDV0Pa8qL6mDbLtdqUzZIchwiqWQwQ8MnG
	 1Geqr+coVPAOSdW0rM8s4L5vhqvuHstUN2HvgFbN7p3VMYW3wcT/3uFHhwkJ24MM8H
	 upqGZDiFlvN+0hNnO+RFBLZI7S75ZsThyBwHcVkTtcP1i3QCR/cOhLM5fpYytUYTIN
	 ZG4e5+i5dStEg==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/2] Fix NFSv4 single-slot eviction/OPEN deadlock
Date: Thu, 24 Dec 2026 21:42:36 +0800
Message-ID: <20261224134238.1266498-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

When the server's session slot shrinker cuts a session down to a single
slot (max_slotid=0), the client's synchronous eviction-time DELEGRETURN
and an OPEN that holds the last slot while blocked in
__wait_on_freeing_inode() form an AB-BA deadlock and the whole mount
freezes permanently.  The two patches have zero code dependency: 1/2 is
the NFS client root-cause fix (fs/nfs/), 2/2 is the nfsd mitigation
(fs/nfsd/); each can be reviewed and merged independently.

Reproduction: generic/795's run_test (4 rm/cp workers, 6 cmp readers,
sync && drop_caches roughly every 2 s, 3 fsstress) over a localhost
NFSv4.2 mount, on mainline 7.4.0 (19a5241d15ae) with the Fedora
7.4.0-59 config.  First observed on 7.4.0-59.fc46 (an rm stuck for 46
minutes in a localhost NFSv4.2 generic/795 run), then reproduced at will
as frozen mkdir/open paths.  Control group: with drop_caches the freeze
reproduces 7/7 within 2-4 minutes; without drop_caches the same
workload ran ~50 minutes with 0 reproductions under strict liveness
checks (voluntary_ctxt_switches advancing continuously and tk_pid/xid
sets rotating).

Mechanism: drop_caches drives both the NFSD session slot shrinker
(single slot) and the client's VFS inode eviction.  The OPEN RPC claims
its slot in kworker context, and by design (2e80dbe7ac51) the slot is
kept on the opendata until the user thread finishes
_nfs4_opendata_to_nfs4_state() -> nfs_fhget(), where it blocks in
__wait_on_freeing_inode() on the very inode the reclaim pass is
evicting; that eviction thread is synchronously waiting for a
DELEGRETURN slot under I_FREEING.  Commit dfe1fe75e00e ("NFSv4: Fix
deadlock between nfs4_evict_inode() and nfs4_opendata_get_inode()")
(privileged DELEGRETURN preempting DRAINING) does not help: at freeze
time DRAINING=0 -- the physically last slot is held by the OPEN, not by
a drain.

Core evidence from a live capture:

  A (bash 1365, drop_caches):
    nfs4_evict_inode -> nfs_inode_evict_delegation ->
    nfs_do_return_delegation -> nfs4_proc_delegreturn ->
    _nfs4_proc_delegreturn -> rpc_wait_bit_killable

  B (cmp 819755, openat):
    _nfs4_opendata_to_nfs4_state -> nfs_fhget -> iget5_locked ->
    ilookup5 -> find_inode -> __wait_on_freeing_inode

  Slot-0 ledger (bpftrace, frozen across three 10 s snapshots):
    claim:   seq 1131063, kworker/u19:5, OPEN
    done:    seq 1131063, error=0, highest=0, target=0
    release: seq 1131062    (1131063 was never released; the kworker
    claims the slot, the cmp user thread holds it across nfs_fhget())

  An earlier independent freeze also showed the table state:
  state=0 used0=1 highest=0 max=0 srv=0 tgt=1 gen=639 waitq qlen=14.

Verification summary: 1/2 (client fix) alone against an unpatched nfsd
whose shrinker still cuts the session to a single slot: 20+ minutes of
the same stress, 0 freezes; 30,571 DELEGRETURNs with zero
OLD_STATEID/BAD_STATEID; umount/remount cycles clean.  2/2 (nfsd
mitigation) alone with an unpatched client: 23 minutes, 0 freezes.
Both patches together: 20 minutes, 0 freezes.  Two localhost NFSv4.2
fstests auto-group runs on the patched kernel showed no regressions
compared to the unpatched baseline: 3 pre-existing teardown failures
(generic/103, 811, 815) with localio enabled; with localio disabled,
the same 3 plus 2 flaky teardown failures (generic/258, 634) and the
storage-bound generic/155 (which also stalls unpatched).

Questions for the maintainers:
 - Client side: is relaxing the I_FREEING serialization acceptable,
  e.g. against a misbehaving server that re-grants the same
  delegation without bumping the seqid?  Should the
  pnfs_return_layout() that follows nfs_inode_evict_delegation()
  in nfs4_evict_inode() get the same treatment?
 - Server side: is NFSD_SLOT_SHRINK_FLOOR = 2 the right floor, and is
  the mitigation worth backporting to 6.14+ stable?

Assisted by an LLM for trace analysis.

Zorro Lang (2):
  NFSv4: return the eviction-time delegation asynchronously
  nfsd: keep a two-slot floor when the session slot shrinker runs

 fs/nfs/delegation.c |  9 ++++++++-
 fs/nfs/nfs4proc.c   | 26 +++++++++++++++++++++++++-
 fs/nfsd/nfs4state.c | 25 +++++++++++++++++++------
 3 files changed, 52 insertions(+), 8 deletions(-)

-- 
2.52.1
