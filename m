Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132232;
	b=xg3yXLrspnqOAljpm6KyaB3i/hyzPzawMi0UHhRF6YQpE7Oz29dXixZIdIcnOGIRV4rf
	 rIzquVFBRxPzIYTnogJjowRr1Mz4PlVvNbY1lVJiX7KGdyxNmvMSallmWlukf3Df/2xlP
	 KojZf+DwSE/Nneb0N3N3C4qK3aQTtvcMEtY+YHWzNcsoxI4GYpnNLFbFfS5YPT7w2zPAA
	 9dJM2gIx8Xr1igKWp02w9+jPIjuRPkTVD40CaWf1rOn/+/ZLZ8i8t7nCOzSz6aj9zbQDo
	 JE3hmNEVRzu4thLkiosAmtMkjPJZSNufz5Zn4fS42hLMMmw1JAa4UtSBP4E/bTlFsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132232;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=q6LGrUvAa/FsReME6NMDowdCddb1huhg5t3PoUB5BBw=;
	b=nqtwJoIfJtSSG/7/FgCOPOvTyXDe4aVV6QRXPr4QVFv3s6ylwlNkMRrd6ScOYUE2c227
	 lcO8pm8HuhkdoJnKdEX/L17x04GRyHu6kFrplX0KpvWo3mglmwfxOtukNwIt0JOmUfM15
	 RK+wfCo5c9Y+2lM50kspMlZGxUpr24YR/hpZSwW7VsdbymmhioZv8CZ/Tv8dgmkFkhEXc
	 H4GTrusosHYAa8tvyaTT/GHtU3gcvSNdVx2ug0qM1cabsg06rLyPQUQQpSzjdnSudazJR
	 X3vkHAw6s2taXPxq5dCwOZPyC7UV+ZeZOUTmiPoXdc5vJLgS5Yb7Ff6iPAGu9cMeVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlrOw+7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A0A606A31A;
	Thu, 24 Dec 2026 17:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlrOw+7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3ECE1F000DA;
	Thu, 24 Dec 2026 17:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132232;
	bh=q6LGrUvAa/FsReME6NMDowdCddb1huhg5t3PoUB5BBw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZlrOw+7oJm2CxY0oZUzE7fvkznR7Kn1iuX22/8sK3myG2uOK93v6dMoq3hgWQ6KHo
	 FhAgWkr0RXE/99S2+oaZfPvR4FFbm6NkxQJS+nOFRUa/UK7v1oGXf24+stIfEJM8BB
	 sA+CdgUOh+h7ERI2OHDLnkdvOCxTTkmCk5luFs2yHDZ8AyDTbeyDiEAYzoA6NpR+m8
	 x1OZP8mgZJnXmeR1K9/F9Ur0UvL+kHTpqXml0VbRmFhEJrzfrsNSkdkEWqQlNUcapa
	 Z365Rg69/vw0da9gOa1yR6BmtRcBX/wgFZqJEWI5y8ScTIHmwBy4vDRwTaAXSEY+eQ
	 lo9YX/G0izOkQ==
Message-ID: <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
From: Trond Myklebust <trondmy@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, Anna Schumaker
	 <anna@kernel.org>, Chuck Lever <cel@kernel.org>, Tim Menninger
	 <tmenninger@everpuredata.com>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Date: Thu, 24 Dec 2026 12:10:30 -0500
In-Reply-To: <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org>
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
	 <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
	 <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 14:48 -0800, Linus Torvalds wrote:
>=20
>=20
> On Wed, 23 Dec 2026 at 12:38, Linus Torvalds
> <torvalds@linux-foundation.org> wrote:
> >=20
> > And my trusty little helper noticed something I never would have
> > [..]
>=20
> So while testing this (which I *also* would never have done without
> the
> ability to just say "test this" to an LLM) Opus found a livelock that
> was unrelated.=20
>=20
> And I asked for a root cause.=C2=A0 This is it.=20
>=20
> NOTE NOTE NOTE! I have signed off on this, because it looks
> believable.=20
> But I don't know pNFS from a hole in the ground.=C2=A0 Somebody who
> actually
> knows this code needs to look at it.=C2=A0 Unlike the merge resolution
> with
> the obvious locking issue, this is way above my pay grade.
>=20
> So I'm not committing this, I'm just sending it on as a "this looks
> real, but I don't know the code".
>=20
> You can go "I'm already on the Christmas vacation you told me to
> take"
> and ignore it - or just tell me to commit it and take the blame and
> stop
> bothering you.=20
>=20
> Or go "yeah, that looks real" and take it into one of your trees.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Linus
>=20
> ---
>=20
> Subject: [PATCH] pNFS: Don't queue lsegs from an old layout stateid
> for return
>=20
> An lseg with I/O in flight stays on plh_segs when its layout stateid
> is
> invalidated, and can still be there when a LAYOUTGET has installed a
> new
> one.=C2=A0 If it is then marked NFS_LSEG_LAYOUTRETURN, the final put move=
s
> it
> to plh_return_segs, to be returned with a stateid it was never part
> of.
>=20
> pls_seq only means something together with the stateid it came from.=C2=
=A0
> The
> old lseg typically has a higher pls_seq than the new stateid's seqid,
> so
> when the LAYOUTRETURN completes, pnfs_free_returned_lsegs() skips it
> as
> "newer", and pnfs_reset_return_info() requests another return.=C2=A0 The
> server has nothing left to return, so the seqid never advances.=C2=A0 And
> nobody gets to send a LAYOUTGET, because everybody in
> pnfs_update_layout() is waiting for the return to finish.
>=20
> The result is a livelock: thousands of successful LAYOUTRETURNs a
> second,
> and all I/O to the file stuck behind them.=C2=A0 Seen with flexfiles over
> loopback, with the DS failing some of the I/O with EACCES.
>=20
> Remember the whole stateid in the lseg, and only queue the lseg if it
> belongs to the current one.=C2=A0 Otherwise just free it, as we already d=
o
> when the layout is invalid.=C2=A0 The flexfiles DS errors are not lost,
> they
> are on the layout header, not on the lseg.
>=20
> Before the commit below, the stale lseg was queued too, but nothing
> requested another return for it.
>=20
> Fixes: 6d6d7f91cc8c ("NFSv4/pnfs: Reset the layout state after a
> layoutreturn")
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> ---
> =C2=A0fs/nfs/nfs4trace.h |=C2=A0=C2=A0=C2=A0 9 ++++++---
> =C2=A0fs/nfs/pnfs.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 13 ++++++=
+++----
> =C2=A0fs/nfs/pnfs.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 2 +=
-
> =C2=A03 files changed, 16 insertions(+), 8 deletions(-)
>=20
> diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
> index 6b8b920bb4f7..945417fdc3a3 100644
> --- a/fs/nfs/nfs4trace.h
> +++ b/fs/nfs/nfs4trace.h
> @@ -1724,7 +1724,8 @@ DECLARE_EVENT_CLASS(nfs4_read_event,
> =C2=A0=09=09=09=09be32_to_cpu(state->stateid.seqid);
> =C2=A0=09=09=09__entry->stateid_hash =3D
> =C2=A0=09=09=09=09nfs_stateid_hash(&state->stateid);
> -=09=09=09__entry->layoutstateid_seq =3D lseg ? lseg-
> >pls_seq : 0;
> +=09=09=09__entry->layoutstateid_seq =3D lseg ?
> +=09=09=09=09be32_to_cpu(lseg->pls_stateid.seqid)
> : 0;
> =C2=A0=09=09=09__entry->layoutstateid_hash =3D
> =C2=A0=09=09=09=09NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
> =C2=A0=09=09),
> @@ -1796,7 +1797,8 @@ DECLARE_EVENT_CLASS(nfs4_write_event,
> =C2=A0=09=09=09=09be32_to_cpu(state->stateid.seqid);
> =C2=A0=09=09=09__entry->stateid_hash =3D
> =C2=A0=09=09=09=09nfs_stateid_hash(&state->stateid);
> -=09=09=09__entry->layoutstateid_seq =3D lseg ? lseg-
> >pls_seq : 0;
> +=09=09=09__entry->layoutstateid_seq =3D lseg ?
> +=09=09=09=09be32_to_cpu(lseg->pls_stateid.seqid)
> : 0;
> =C2=A0=09=09=09__entry->layoutstateid_hash =3D
> =C2=A0=09=09=09=09NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
> =C2=A0=09=09),
> @@ -1859,7 +1861,8 @@ DECLARE_EVENT_CLASS(nfs4_commit_event,
> =C2=A0=09=09=09__entry->offset =3D data->args.offset;
> =C2=A0=09=09=09__entry->count =3D data->args.count;
> =C2=A0=09=09=09__entry->error =3D error < 0 ? -error : 0;
> -=09=09=09__entry->layoutstateid_seq =3D lseg ? lseg-
> >pls_seq : 0;
> +=09=09=09__entry->layoutstateid_seq =3D lseg ?
> +=09=09=09=09be32_to_cpu(lseg->pls_stateid.seqid)
> : 0;
> =C2=A0=09=09=09__entry->layoutstateid_hash =3D
> =C2=A0=09=09=09=09NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
> =C2=A0=09=09),
> diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
> index 2d155ed75772..2fcdb653a1b8 100644
> --- a/fs/nfs/pnfs.c
> +++ b/fs/nfs/pnfs.c
> @@ -598,7 +598,7 @@ pnfs_init_lseg(struct pnfs_layout_hdr *lo, struct
> pnfs_layout_segment *lseg,
> =C2=A0=09set_bit(NFS_LSEG_VALID, &lseg->pls_flags);
> =C2=A0=09lseg->pls_layout =3D lo;
> =C2=A0=09lseg->pls_range =3D *range;
> -=09lseg->pls_seq =3D be32_to_cpu(stateid->seqid);
> +=09nfs4_stateid_copy(&lseg->pls_stateid, stateid);
> =C2=A0}
> =C2=A0
> =C2=A0static void pnfs_free_lseg(struct pnfs_layout_segment *lseg)
> @@ -632,8 +632,13 @@ static bool
> =C2=A0pnfs_cache_lseg_for_layoutreturn(struct pnfs_layout_hdr *lo,
> =C2=A0=09=09struct pnfs_layout_segment *lseg)
> =C2=A0{
> +=09/*
> +=09 * An lseg from an earlier layout stateid can't be returned
> with this
> +=09 * one: its seqid never matches, and we'd retry the return
> forever.
> +=09 */
> =C2=A0=09if (test_and_clear_bit(NFS_LSEG_LAYOUTRETURN, &lseg-
> >pls_flags) &&
> -=09=C2=A0=C2=A0=C2=A0 pnfs_layout_is_valid(lo)) {
> +=09=C2=A0=C2=A0=C2=A0 pnfs_layout_is_valid(lo) &&
> +=09=C2=A0=C2=A0=C2=A0 nfs4_stateid_match_other(&lseg->pls_stateid, &lo-
> >plh_stateid)) {
> =C2=A0=09=09pnfs_set_plh_return_info(lo, lseg->pls_range.iomode,
> 0);
> =C2=A0=09=09list_move_tail(&lseg->pls_list, &lo-
> >plh_return_segs);
> =C2=A0=09=09return true;
> @@ -731,7 +736,7 @@ pnfs_match_lseg_recall(const struct
> pnfs_layout_segment *lseg,
> =C2=A0=09=09const struct pnfs_layout_range *recall_range,
> =C2=A0=09=09u32 seq)
> =C2=A0{
> -=09if (seq !=3D 0 && pnfs_seqid_is_newer(lseg->pls_seq, seq))
> +=09if (seq !=3D 0 && pnfs_seqid_is_newer(be32_to_cpu(lseg-
> >pls_stateid.seqid), seq))
> =C2=A0=09=09return false;
> =C2=A0=09if (recall_range =3D=3D NULL)
> =C2=A0=09=09return true;
> @@ -771,7 +776,7 @@ pnfs_mark_matching_lsegs_invalid(struct
> pnfs_layout_hdr *lo,
> =C2=A0=09=09if (pnfs_match_lseg_recall(lseg, recall_range, seq))
> {
> =C2=A0=09=09=09dprintk("%s: freeing lseg %p iomode %d seq
> %u "
> =C2=A0=09=09=09=09"offset %llu length %llu\n",
> __func__,
> -=09=09=09=09lseg, lseg->pls_range.iomode, lseg-
> >pls_seq,
> +=09=09=09=09lseg, lseg->pls_range.iomode,
> be32_to_cpu(lseg->pls_stateid.seqid),
> =C2=A0=09=09=09=09lseg->pls_range.offset, lseg-
> >pls_range.length);
> =C2=A0=09=09=09if (mark_lseg_invalid(lseg, tmp_list))
> =C2=A0=09=09=09=09continue;
> diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
> index bbe56b682dc0..8a720fd6c842 100644
> --- a/fs/nfs/pnfs.h
> +++ b/fs/nfs/pnfs.h
> @@ -77,7 +77,7 @@ struct pnfs_layout_segment {
> =C2=A0=09struct list_head pls_commits;
> =C2=A0=09struct pnfs_layout_range pls_range;
> =C2=A0=09refcount_t pls_refcount;
> -=09u32 pls_seq;
> +=09nfs4_stateid pls_stateid;=09/* from the LAYOUTGET reply
> */
> =C2=A0=09unsigned long pls_flags;
> =C2=A0=09struct pnfs_layout_hdr *pls_layout;
> =C2=A0};

So... That bug looks like it could indeed happen, and the fix looks
correct. However my own little helper points out that there is a second
possible loop that would require an extra change to
pnfs_clear_layoutreturn_info(). The scenario is as follows:

1. The old lseg is still on plh_segs with NFS_LSEG_LAYOUTRETURN set,
which flexfiles does on every I/O completion.
2. pnfs_layout_need_return() skips it because its seqid looks newer, so
we don't get -EBUSY and a LAYOUTRETURN goes out.
3. pnfs_prepare_layoutreturn() calls pnfs_clear_layoutreturn_info(),
which sees the old lseg and requests another return.

This keeps happening until the old I/O drains.

The suggestion is to add an extra check

-               if (!test_bit(NFS_LSEG_LAYOUTRETURN, &lseg->pls_flags))
+               if (!test_bit(NFS_LSEG_LAYOUTRETURN, &lseg->pls_flags) ||
+                   !nfs4_stateid_match_other(&lseg->pls_stateid,
+                                             &lo->plh_stateid))
                        continue;

It also came up with a tracepoint nit: NFS4_LSEG_LAYOUT_STATEID_HASH
still hashes plh_stateid, so an old lseg shows its own seqid with the
new stateid's hash. It should use pls_stateid.

Thanks
  Trond
--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
