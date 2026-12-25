Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212107;
	b=ScLW9QbsCmPQUOZm5pu1Ix1b3fjSAy14zWXKBYrQLkDpZq1I5oJ2ScO5dbhGaRYPahKX
	 iiSsB1YlO74QwiWVfRGYQAjgfUpdDuKRGWRffc+98e8hngc4yfrvHRRXedaXj9t43cZC3
	 QN8D2lh5a88u67LYQR+RAHoMwsFBWiSJBkCEPSuFszhJOYU1eZEx4/LM+d23X73x/FOYV
	 RQ819geElrLFvwyevZIZqBmbEdlWpdY01mT8SlJl7D/fzo21I+i+stKxkXT5017ZSLsk1
	 Lj7NkIbrTzKravUKSSaVBHwCg9IDuC34jweHqBnIhRYEI/DLfT+vwdrIeHu0vg/BhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uDazse/iudfBHK0xidlowoNvZW/jm0i6cLHXkXRWEPs=;
	b=FyZQQbEvRDp8RAmScs60gM0Gb0M7wFXMEw7tUBtUe4iNgrQ2BgpqKYKLKn20ntX9fqc2
	 cKvZsRkl8x8Hurno6zLl1ll6c+8Ar1Pvye1Hnnahsc5Dqdqz+VoqIJCO7qQE9i8dtf0zC
	 Tnbmgpve05eg6g1uH34GQKi9PG1zuFR5aT2VhheECq9/+jvCsRMgXDfIEjFLLlnZmgWy1
	 MLTffPOk1cU2FgXDsZN9kvUfDgXspnC55AXGxgu+kPx3mRrCtfhldnjkY4UJcNv8d9+Do
	 mnXredPxSF/5t6MF5n4k7Ine5WODtqfHz0Sz5obyFOly5otrlLm5BAl1CVZAQWZc4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvdpLaXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79538606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 15:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvdpLaXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E6F1F000D9;
	Fri, 25 Dec 2026 15:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212107;
	bh=uDazse/iudfBHK0xidlowoNvZW/jm0i6cLHXkXRWEPs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lvdpLaXLoxOOY+nDbs2Y6sajMHG4B4cvwDrhMLGE3zACKftYfQt4Dzr1AypA3EHdk
	 m5tjI2Z7ZSGZGUJJXAaHU5+DFvWuyG/UyVqYezMaugVnmNi5o4vi05RsBdPiWINOWO
	 HX1eE30Cwg+w61OaS/RLrD4kVck5lb1Z47l0f48clDS8oZBeA1DkVnECMxs90Rxkyh
	 ily6zXFwvPWMj0hQevQVcs1SWkT6Y4L2oaOwr9sFETuPuvUg41gTJX0svAaLMTXQU9
	 8arPxaq/39Vr13Danaj4mlmBWZkRbaEIoZRZLRuxCkcwXnioyCYrRPffVnCDrLfOPT
	 9Q4SBjNuoQMPg==
Date: Fri, 25 Dec 2026 23:21:39 +0800
From: Zorro Lang <zlang@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH 0/2] Fix NFSv4 single-slot eviction/OPEN deadlock
Message-ID: <ay5-pnYz8mcdcIu0@zlang-mailbox>
Mail-Followup-To: Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>
References: <20261224134238.1266498-1-zlang@kernel.org>
 <3331ce4e-4f3f-4917-972a-2d46a6408429@app.fastmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3331ce4e-4f3f-4917-972a-2d46a6408429@app.fastmail.com>

On Thu, Dec 24, 2026 at 09:20:34AM -0500, Chuck Lever wrote:
> 
> 
> On Thu, Dec 24, 2026, at 8:42 AM, Zorro Lang wrote:
> > When the server's session slot shrinker cuts a session down to a single
> > slot (max_slotid=0), the client's synchronous eviction-time DELEGRETURN
> > and an OPEN that holds the last slot while blocked in
> > __wait_on_freeing_inode() form an AB-BA deadlock and the whole mount
> > freezes permanently.  The two patches have zero code dependency: 1/2 is
> > the NFS client root-cause fix (fs/nfs/), 2/2 is the nfsd mitigation
> > (fs/nfsd/); each can be reviewed and merged independently.
> >
> > Reproduction: generic/795's run_test (4 rm/cp workers, 6 cmp readers,
> > sync && drop_caches roughly every 2 s, 3 fsstress) over a localhost
> > NFSv4.2 mount, on mainline 7.4.0 (19a5241d15ae) with the Fedora
> > 7.4.0-59 config.  First observed on 7.4.0-59.fc46 (an rm stuck for 46
> > minutes in a localhost NFSv4.2 generic/795 run), then reproduced at will
> > as frozen mkdir/open paths.  Control group: with drop_caches the freeze
> > reproduces 7/7 within 2-4 minutes; without drop_caches the same
> > workload ran ~50 minutes with 0 reproductions under strict liveness
> > checks (voluntary_ctxt_switches advancing continuously and tk_pid/xid
> > sets rotating).
> >
> > Mechanism: drop_caches drives both the NFSD session slot shrinker
> > (single slot) and the client's VFS inode eviction.  The OPEN RPC claims
> > its slot in kworker context, and by design (2e80dbe7ac51) the slot is
> > kept on the opendata until the user thread finishes
> > _nfs4_opendata_to_nfs4_state() -> nfs_fhget(), where it blocks in
> > __wait_on_freeing_inode() on the very inode the reclaim pass is
> > evicting; that eviction thread is synchronously waiting for a
> > DELEGRETURN slot under I_FREEING.  Commit dfe1fe75e00e ("NFSv4: Fix
> > deadlock between nfs4_evict_inode() and nfs4_opendata_get_inode()")
> > (privileged DELEGRETURN preempting DRAINING) does not help: at freeze
> > time DRAINING=0 -- the physically last slot is held by the OPEN, not by
> > a drain.
> >
> > Core evidence from a live capture:
> >
> >   A (bash 1365, drop_caches):
> >     nfs4_evict_inode -> nfs_inode_evict_delegation ->
> >     nfs_do_return_delegation -> nfs4_proc_delegreturn ->
> >     _nfs4_proc_delegreturn -> rpc_wait_bit_killable
> >
> >   B (cmp 819755, openat):
> >     _nfs4_opendata_to_nfs4_state -> nfs_fhget -> iget5_locked ->
> >     ilookup5 -> find_inode -> __wait_on_freeing_inode
> >
> >   Slot-0 ledger (bpftrace, frozen across three 10 s snapshots):
> >     claim:   seq 1131063, kworker/u19:5, OPEN
> >     done:    seq 1131063, error=0, highest=0, target=0
> >     release: seq 1131062    (1131063 was never released; the kworker
> >     claims the slot, the cmp user thread holds it across nfs_fhget())
> >
> >   An earlier independent freeze also showed the table state:
> >   state=0 used0=1 highest=0 max=0 srv=0 tgt=1 gen=639 waitq qlen=14.
> >
> > Verification summary: 1/2 (client fix) alone against an unpatched nfsd
> > whose shrinker still cuts the session to a single slot: 20+ minutes of
> > the same stress, 0 freezes; 30,571 DELEGRETURNs with zero
> > OLD_STATEID/BAD_STATEID; umount/remount cycles clean.  2/2 (nfsd
> > mitigation) alone with an unpatched client: 23 minutes, 0 freezes.
> > Both patches together: 20 minutes, 0 freezes.  Two localhost NFSv4.2
> > fstests auto-group runs on the patched kernel showed no regressions
> > compared to the unpatched baseline: 3 pre-existing teardown failures
> > (generic/103, 811, 815) with localio enabled; with localio disabled,
> > the same 3 plus 2 flaky teardown failures (generic/258, 634) and the
> > storage-bound generic/155 (which also stalls unpatched).
> >
> > Questions for the maintainers:
> >  - Client side: is relaxing the I_FREEING serialization acceptable,
> >   e.g. against a misbehaving server that re-grants the same
> >   delegation without bumping the seqid?  Should the
> >   pnfs_return_layout() that follows nfs_inode_evict_delegation()
> >   in nfs4_evict_inode() get the same treatment?
> >  - Server side: is NFSD_SLOT_SHRINK_FLOOR = 2 the right floor, and is
> >   the mitigation worth backporting to 6.14+ stable?
> 
> My nfsd-testing branch already contains patches that remove the
> session slot table shrinker. Commit 9aeacf38e450 ("NFSD: Remove
> the session slot shrinker") is Cc'd to stable.

Hi Chunk,

Thanks for the update! Glad to hear the shrinker is already removed.
So I can drop my 2/2 then.

About the patch 1/2 (for nfs client), I'd still like to keep it open
for client maintainers to review, since the single-slot deadlock in
nfs4_evict_inode() can still happen against older unpatched servers
or non-Linux implementations that run with only one slot.

> 
> A server-side check to ensure a new session has at least two slots
> sounds useful, though.

Good point about checking that a new session has at least two slots.
I can look into sending a separate patch against nfsd-testing if you'd
like.

Regarding the new-session >= 2 slots check in check_forechannel_attrs(),
I'd be happy to look into sending a patch on top of nfsd-testing if
you'd like.  Two cases come to mind: capping the thread ceiling at
least to 2 when svc_serv_maxthreads() is 1, and what to do if a client
itself only requests ca->maxreqs == 1 (reject with NFS4ERR_TOOSMALL, or
allow it?).

Thanks,
Zorro

> 
> 
> -- 
> Chuck Lever
