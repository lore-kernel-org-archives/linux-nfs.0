Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122056;
	b=fGYix45NFOGA3Qfcn83CDHGky5am6cR8IMO3QGDrjlShMP0etszZgRIYuRRNcqhydleF
	 0VLLJZUWjNDSErmSR0+jNrPx/rucZewy+XGKYVQSdM2CCRmrQrBOQkXJ8tloqY26SFK9Q
	 wyV5Lg0PCtcjdc6rPM/vd0ocoRybXbFDG/kKDW8B1mHCfch4oF2TDV85VqCGifMmffJF0
	 dIgH75FOE835cdr3PdB+WBQDuZ5mXPh2/Yw2+ATck8aqlygW6rtWB79mEppcCgnmBhGqw
	 f+ZlbLa/gZEUdz57qgxeUKOmJrlBaEjuNADvc65RP6RvRmksbBB/iHEUmRwI39qGF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122056;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LuX8lWmEBSquOyU+RFk7NdkJu2akRrrpuuVF7AWhFuU=;
	b=Akyk4hYpfopMEmT9piQ5WSkiUET2iwjWtMzakVZjnETLGzg1IHa8Ta7cFXU/Dfn4WtkB
	 PPtK98lKNl7x3cA2jA3MGv1ZfT1E6pTOjhY6ByTtEJsiAnM8y5BN0Uq7U3OnwGl9bWK5h
	 Va+aZcvsaAcVs+rgo97Eg6cvDardxj4hd3+LEgx7Vlo20zmz+CJFq6i0fvJ10UpoaweGO
	 V7eX45cPeoZTczqUyuDfDxmyMjpzDbVF81Yg8ICK4hBhKoJzMAfOkmiwGWU6dSQoXHH33
	 eTMz2pXEK2MR0E8+BdNNrFnWkLRGkp5apO9Ove5T47/FxLdKnJ6LtaWgbhevp11bTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ip/iLqzg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152CA606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 14:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip/iLqzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBE81F000DA;
	Thu, 24 Dec 2026 14:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122055;
	bh=LuX8lWmEBSquOyU+RFk7NdkJu2akRrrpuuVF7AWhFuU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ip/iLqzgk0fGD8Q/1iiI7N2Q02bhpmFtwq4gCxD+Uh6DceM4ASX8poKFnQ71SKsvF
	 lOLWKchNTqPhgVLJ0NISNytwvHv0h7PTZ/gDvqjK35BMh8YoHNk6C48IFDhwtiVVua
	 ivfVDf5vkFHhv/vFpygTEetYzpbnox0sBQuOZISk0fp89HdUVVRQeUME+pC3Os/hr0
	 43BMWT7R6WfxHeASLbSczesd/96SOLXFHgXUgcuKCZv0KhjaOzZ9v0W3UXfMyaea9j
	 Iqw3YB4xRoXS3FmKC34uvkW/atHGs+Z48zvewHRWK55PQwJTxgreSIKj0YyaQGP/E8
	 vnd8nunk8mlmQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 93C30F40066;
	Thu, 24 Dec 2026 09:20:54 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 24 Dec 2026 09:20:54 -0500
X-ME-Sender: <xms:Riota7IWXtz50AybtxXvWqWnj7ZO8l0Pkstic1MfWrLa3acJKPqS5Q>
    <xme:Riota59pGoCgAD3lLcWe26BqwRUnVDJph_qqD8zkGXtJBYJP5HWC1JO8NL0R5oUDQ
    cPHvqDtxfqONG__jz6pww_vmX2ouJeRds-JXPgQQmOjBfOmabh5MBs>
X-ME-Proxy-Cause: dmFkZTGUran5PPrfbq4r7tawzrRmTObPx+5z/8aLrJ7RzudgWvVGiM0MriE4xDbMwkbpoh
    I83w1Xyf+bRbzlT8Id7NeSJeJ5zgKo+lvHcHYuJG1AzECtY7L66p55Injh5qbL9ilBlo9n
    W2NBB1d1IEVxzaw3N9JKWUy4DGQTkfvscyQO8R4jR8Rd/y7Yg059BcGOuCZeY1JF6mEaSU
    tnNeeO7VkDcHQm3x4QkDEnfAlsgAaw2sgZ2eg0lUlyOXDCBeDhwuHpCB4joETwM9dBV0ux
    ZVJkTvHPsE2fZzxfRZXPqe4ujFoI9w3yX2mtitWTeEjtwdyBSaXWCunUoTzC/GqOufhzme
    cp6rhVtwM7xCY254NZhdnqykQity+bRrfcIVOLFvH6cWogzc/Mn4bt/BHxTpsigJ2G/cax
    ofAt97qKO4gIK2NbUBqGZ0er+eNuOpOKchjnGnoRFv6a6IYMnFK88fmJXLKTzvQTou01sx
    d6NXj+wY1jOYVp6lemeJvcpP1k248EDMO9l7PwvYBH3xkVP5qZXYDDIpvhhjoAoR10yeyk
    R5p8OCjMYqOmRK0c23eGBmaAc+9Jc6/zd1jRtoUNyQAFkaWMS9nyGP8h5I91bPTv+KpQa5
    M/l/KJ3angGtlKAjtpepFLcTLyrcQuwbrcwmVqgpS9OGDz1LKlJz67Hl1UMg
X-ME-Proxy: <xmx:Riota1No0q9SLlgiX3F_4qesXINMGkWExOvkod0D-NIwZ22NMxvyDw>
    <xmx:Riota5cndpJcOe4y5cOMNCznoDBgojEdtj0oIko_h6gpJSQz7iU56Q>
    <xmx:Riota0VCKiprycoH95xVQ0w772g2emIf-XKwkf-0DjPL_zM9RsCb4w>
    <xmx:RiotaxiPIN1ETusKwvwnczD9W9490eEudXbH1v__hTsT8HlbtXihlw>
    <xmx:Riotaz_FxXfL3HvnTreCVO7d12Yuppq6FA1FB2WOdCsZcnu-wbvFlE_->
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 67E33780070; Thu, 24 Dec 2026 09:20:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AnEHeCRZdlT7
Date: Thu, 24 Dec 2026 09:20:34 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Zorro Lang" <zlang@kernel.org>, linux-nfs@vger.kernel.org
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
Message-Id: <3331ce4e-4f3f-4917-972a-2d46a6408429@app.fastmail.com>
In-Reply-To: <20261224134238.1266498-1-zlang@kernel.org>
References: <20261224134238.1266498-1-zlang@kernel.org>
Subject: Re: [PATCH 0/2] Fix NFSv4 single-slot eviction/OPEN deadlock
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 24, 2026, at 8:42 AM, Zorro Lang wrote:
> When the server's session slot shrinker cuts a session down to a single
> slot (max_slotid=0), the client's synchronous eviction-time DELEGRETURN
> and an OPEN that holds the last slot while blocked in
> __wait_on_freeing_inode() form an AB-BA deadlock and the whole mount
> freezes permanently.  The two patches have zero code dependency: 1/2 is
> the NFS client root-cause fix (fs/nfs/), 2/2 is the nfsd mitigation
> (fs/nfsd/); each can be reviewed and merged independently.
>
> Reproduction: generic/795's run_test (4 rm/cp workers, 6 cmp readers,
> sync && drop_caches roughly every 2 s, 3 fsstress) over a localhost
> NFSv4.2 mount, on mainline 7.4.0 (19a5241d15ae) with the Fedora
> 7.4.0-59 config.  First observed on 7.4.0-59.fc46 (an rm stuck for 46
> minutes in a localhost NFSv4.2 generic/795 run), then reproduced at will
> as frozen mkdir/open paths.  Control group: with drop_caches the freeze
> reproduces 7/7 within 2-4 minutes; without drop_caches the same
> workload ran ~50 minutes with 0 reproductions under strict liveness
> checks (voluntary_ctxt_switches advancing continuously and tk_pid/xid
> sets rotating).
>
> Mechanism: drop_caches drives both the NFSD session slot shrinker
> (single slot) and the client's VFS inode eviction.  The OPEN RPC claims
> its slot in kworker context, and by design (2e80dbe7ac51) the slot is
> kept on the opendata until the user thread finishes
> _nfs4_opendata_to_nfs4_state() -> nfs_fhget(), where it blocks in
> __wait_on_freeing_inode() on the very inode the reclaim pass is
> evicting; that eviction thread is synchronously waiting for a
> DELEGRETURN slot under I_FREEING.  Commit dfe1fe75e00e ("NFSv4: Fix
> deadlock between nfs4_evict_inode() and nfs4_opendata_get_inode()")
> (privileged DELEGRETURN preempting DRAINING) does not help: at freeze
> time DRAINING=0 -- the physically last slot is held by the OPEN, not by
> a drain.
>
> Core evidence from a live capture:
>
>   A (bash 1365, drop_caches):
>     nfs4_evict_inode -> nfs_inode_evict_delegation ->
>     nfs_do_return_delegation -> nfs4_proc_delegreturn ->
>     _nfs4_proc_delegreturn -> rpc_wait_bit_killable
>
>   B (cmp 819755, openat):
>     _nfs4_opendata_to_nfs4_state -> nfs_fhget -> iget5_locked ->
>     ilookup5 -> find_inode -> __wait_on_freeing_inode
>
>   Slot-0 ledger (bpftrace, frozen across three 10 s snapshots):
>     claim:   seq 1131063, kworker/u19:5, OPEN
>     done:    seq 1131063, error=0, highest=0, target=0
>     release: seq 1131062    (1131063 was never released; the kworker
>     claims the slot, the cmp user thread holds it across nfs_fhget())
>
>   An earlier independent freeze also showed the table state:
>   state=0 used0=1 highest=0 max=0 srv=0 tgt=1 gen=639 waitq qlen=14.
>
> Verification summary: 1/2 (client fix) alone against an unpatched nfsd
> whose shrinker still cuts the session to a single slot: 20+ minutes of
> the same stress, 0 freezes; 30,571 DELEGRETURNs with zero
> OLD_STATEID/BAD_STATEID; umount/remount cycles clean.  2/2 (nfsd
> mitigation) alone with an unpatched client: 23 minutes, 0 freezes.
> Both patches together: 20 minutes, 0 freezes.  Two localhost NFSv4.2
> fstests auto-group runs on the patched kernel showed no regressions
> compared to the unpatched baseline: 3 pre-existing teardown failures
> (generic/103, 811, 815) with localio enabled; with localio disabled,
> the same 3 plus 2 flaky teardown failures (generic/258, 634) and the
> storage-bound generic/155 (which also stalls unpatched).
>
> Questions for the maintainers:
>  - Client side: is relaxing the I_FREEING serialization acceptable,
>   e.g. against a misbehaving server that re-grants the same
>   delegation without bumping the seqid?  Should the
>   pnfs_return_layout() that follows nfs_inode_evict_delegation()
>   in nfs4_evict_inode() get the same treatment?
>  - Server side: is NFSD_SLOT_SHRINK_FLOOR = 2 the right floor, and is
>   the mitigation worth backporting to 6.14+ stable?

My nfsd-testing branch already contains patches that remove the
session slot table shrinker. Commit 9aeacf38e450 ("NFSD: Remove
the session slot shrinker") is Cc'd to stable.

A server-side check to ensure a new session has at least two slots
sounds useful, though.


-- 
Chuck Lever
