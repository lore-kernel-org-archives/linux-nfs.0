Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855150;
	b=Oi8obsRZ+bvbClqhiVsYilpGdPIAGFb0Eq/jhYLDNhclZZb2WSrq3hiIVIEzT8kGFCug
	 yWDi3NzxTS+3qVEyPnn4uVwMpCays8l8X6zoFXH3w4AYRt0ZMEPXYL3Zjq1oi/6b6gQAE
	 uuhG1HFCHtCiGnWWLSN5/TrNHbTXiHoFpLsbgpcovPRutxW7XpMeSd4iANcqtS6E6Hnk6
	 O6qy4+s2JcSdOgYjpX+JH0/c1Eb3L9Fdx8D2fgzKG3dYwYGM6k9hcar6h7qVZJFQFOnuQ
	 prrKzI+UCXck4NBa7qkbzg0O0crGpXVWiQnSLefxzZYKYZsZVS5EngLC3CFi4t1D8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855150;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=QwKoIztiv9miEQv1M76SjfTm3bDzShxrWLDqfTw4jJc=;
	b=4ogyCu3hzTgncE5ChCKtgYqoLjmBzSNzPb9vmiOk2y3DXua6RczL+k7+NYjYiga6W/xl
	 MifIOBCLe86iSM9hiNrbo5QEjHuVQazTAxeTg6BfJTDta+eduAboRBMNtY0K7EMzlhe4B
	 MbM/t+kdT3R+LY0saA1j9Q6A1HWiZV5RVTQa97mkJMPZHClEXKu87PF7HL/c7zgy0TesO
	 m2sGwZYbMOCx7FJHmz/YQBgSMy2rMBTHwKohtqBuzpA8sIh/eYX45xL83VoTEWOQGxmsy
	 r812BKF8ClKFrPSkz+bjlzIRJgD2K7PlXO6gTapVCGvlT3D37Iy4XzGV5KPM8aWsEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPUXuDMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B282F606A33D
	for <linux-nfs@vger.kernel.org>; Mon, 21 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPUXuDMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151081F000DE;
	Mon, 21 Dec 2026 12:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855150;
	bh=QwKoIztiv9miEQv1M76SjfTm3bDzShxrWLDqfTw4jJc=;
	h=Subject:From:To:Date:In-Reply-To:References;
	b=JPUXuDMn7xsth89viFvOA2O6Z2VgkmYE12xMDe+z8kH6aJ9VcQ3x9+u41JseJEXoZ
	 J1Ll+PHk2nMYhu/eAd0Dx7zEqvaALkY84v+r9FK96MQEGANVQeiq8ztskUASf0RWhV
	 vtmTRplwonJp9IzQDm98a/wtLbbHcyJl1lHifsibwDJ6ayg/q7j0ZPYDb3YmYQ0E68
	 /r5a6mkhT0Cn7t5vAkVdv5zz3lzRgGAL8mYBVaRKVcXpRilNjxQjVIZl7lWhpSzB+X
	 J9qC+sdRDV1YrG+BW7DwudO/YAnFFizCD5ctlFCZ8QQRV9GEVrM+Z0w2r/d9cZbLCO
	 krAmQOkiHSM1A==
Message-ID: <f2dcc87c1b34392a3a83e54930f53a2f09150009.camel@kernel.org>
Subject: Re: [PATCH] NFSv4: stop proxying explicit utimensat times via
 TIME_DELEG
From: Jeff Layton <jlayton@kernel.org>
To: Zorro Lang <zlang@kernel.org>, linux-nfs@vger.kernel.org
Date: Mon, 21 Dec 2026 07:12:27 -0500
In-Reply-To: <20261220204443.1696189-1-zlang@kernel.org>
References: <20261220204443.1696189-1-zlang@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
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

On Mon, 2026-12-21 at 04:44 +0800, Zorro Lang wrote:
> When the server grants an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754)
> delegation, the client is the authority for the file's times and
> passes them back at delegation return in a SETATTR carrying the
> fattr4_time_deleg_access/modify attributes.  Per RFC 9754, those
> attributes only carry I/O-driven time progression: the server
> ignores a presented time that predates the original time, and clamps
> a future time to the current server time.
>=20
> nfs_setattr() routed every mtime update into this channel while a
> delegated-mtime delegation was held, including explicit-time
> utimensat calls (ATTR_MTIME_SET/ATTR_ATIME_SET).  Such values are
> arbitrary and frequently fall outside the RFC 9754 window, so they
> were silently lost at delegation return (reproduced by xfstests
> generic/258): with touch -t 196001010101 the server answered
> NFS4_OK to the return flush yet never applied the time, and a
> future time such as 2030 was clamped to the current time instead
> of being stored.
>=20
> Stop caching explicit time setattrs locally.  With an explicit time,
> nfs_setattr() now leaves the attributes set and falls through to the
> normal SETATTR path, bringing delegated-mtime in line with
> delegated-atime.  When a delegated-mtime delegation is held,
> _nfs4_do_setattr() returns it first so the return flush carries the
> pre-setattr I/O-driven times and cannot re-send the explicit values
> through the RFC 9754 window check, where a future time would be
> clamped and overwrite the value just applied.  If the return fails,
> the setattr aborts with that error instead of proceeding with the
> delegation still attached.  Because this is gated on
> nfs_have_delegated_mtime(), plain write delegations and other
> setattrs are unaffected.
>=20
> Plain touch (utimensat with NULL times) and writeback are unchanged:
> they are still cached locally and flushed at delegation return as
> designed.
>=20
> Link: https://lore.kernel.org/linux-nfs/ax67vIXN5bMM6c6y@zlang-mailbox/
> Fixes: aba41e90aade ("NFSv4.2: fix setattr caching of TIME_[MODIFY|ACCESS=
]_SET when timestamps are delegated")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zorro Lang <zlang@kernel.org>
> ---
>=20
> Tested on v7.4-rc7, NFSv4.2 over XFS, fs.leases-enable=3D1:
>  - Explicit times (1960, 2020, 2030): applied immediately on the
>    server without unmount; future time (2030) is stored intact
>    without clamping, and all values persist across cycle mount.
>  - Plain touch (UTIME_NOW): still cached locally and flushed on
>   delegation return.
>  - atime-only (touch -a -t 1960) and mixed utimensat (explicit atime
>    + mtime=3DUTIME_NOW): both reach the server as expected.
>  - Writeback ordering (32K dirty write without fsync + touch -t
>    1960): server observes both size=3D32768 and mtime=3D1960 with no
>    delayed-writeback clobbering.
>  - Wire capture: touch -t triggers DELEGRETURN (with TIME_DELEG_*
>    flush) followed by a plain SETATTR (TIME_ACCESS_SET /
>    TIME_MODIFY_SET); no TIME_DELEG_* flush occurs at unmount.
>  - xfstests: generic/258 passes 6/6 runs (previously 3/6 and 8/9
>    failures), and the nfs "-g quick" group passes with no
>    regressions.
>=20
> New xfstests coverage for the explicit past/future times,
> atime-only, UTIME_NOW, and writeback-ordering cases above (both
> generic and NFSv4.2 delegation-checked variants) is in progress.
>=20
> Thanks,
> Zorro
>=20
>  fs/nfs/delegation.c | 23 +++++++++++++++++++----
>  fs/nfs/delegation.h |  1 +
>  fs/nfs/inode.c      | 42 ++++++++----------------------------------
>  fs/nfs/nfs4proc.c   | 15 +++++++++++++++
>  4 files changed, 43 insertions(+), 38 deletions(-)
>=20
> diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
> index ad774316f716..f6fe8ffbcd15 100644
> --- a/fs/nfs/delegation.c
> +++ b/fs/nfs/delegation.c
> @@ -808,7 +808,7 @@ void nfs_inode_evict_delegation(struct inode *inode)
>  }
> =20
>  /**
> - * nfs4_inode_return_delegation - synchronously return a delegation
> + * __nfs4_inode_return_delegation - synchronously return a delegation
>   * @inode: inode to process
>   *
>   * This routine will always flush any dirty data to disk on the
> @@ -817,21 +817,36 @@ void nfs_inode_evict_delegation(struct inode *inode=
)
>   *
>   * Returns zero on success, or a negative errno value.
>   */
> -void nfs4_inode_return_delegation(struct inode *inode)
> +int __nfs4_inode_return_delegation(struct inode *inode)
>  {
>  =09struct nfs_inode *nfsi =3D NFS_I(inode);
>  =09struct nfs_delegation *delegation;
> +=09int err;
> =20
>  =09delegation =3D nfs_start_delegation_return(nfsi);
>  =09if (!delegation)
> -=09=09return;
> +=09=09return 0;
> =20
>  =09/* Synchronous recall of any application leases */
>  =09break_lease(inode, O_WRONLY | O_RDWR);
>  =09if (S_ISREG(inode->i_mode))
>  =09=09nfs_wb_all(inode);
> -=09nfs_end_delegation_return(inode, delegation, true);
> +=09err =3D nfs_end_delegation_return(inode, delegation, true);
>  =09nfs_put_delegation(delegation);
> +=09return err;
> +}
> +
> +/**
> + * nfs4_inode_return_delegation - synchronously return a delegation
> + * @inode: inode to process
> + *
> + * Wrapper that discards the return status of
> + * __nfs4_inode_return_delegation() for callers that do not care,
> + * such as nfs_rpc_ops.return_delegation.
> + */
> +void nfs4_inode_return_delegation(struct inode *inode)
> +{
> +=09__nfs4_inode_return_delegation(inode);
>  }
> =20
>  /**
> diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
> index cd6142939d34..3f763108cd56 100644
> --- a/fs/nfs/delegation.h
> +++ b/fs/nfs/delegation.h
> @@ -46,6 +46,7 @@ int nfs_inode_set_delegation(struct inode *inode, const=
 struct cred *cred,
>  void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred=
 *cred,
>  =09=09=09=09  fmode_t type, const nfs4_stateid *stateid,
>  =09=09=09=09  unsigned long pagemod_limit, u32 deleg_type);
> +int __nfs4_inode_return_delegation(struct inode *inode);
>  void nfs4_inode_return_delegation(struct inode *inode);
>  void nfs4_inode_return_delegation_on_close(struct inode *inode);
>  void nfs4_inode_set_return_delegation_on_close(struct inode *inode);
> diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
> index 5a682f74d7d1..4591ff434817 100644
> --- a/fs/nfs/inode.c
> +++ b/fs/nfs/inode.c
> @@ -663,24 +663,6 @@ void nfs_delegated_ctime_raise(struct inode *inode,
>  }
>  EXPORT_SYMBOL_GPL(nfs_delegated_ctime_raise);
> =20
> -static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *=
attr)
> -{
> -=09unsigned int cache_flags =3D 0;
> -
> -=09if (attr->ia_valid & ATTR_MTIME_SET) {
> -=09=09/* The stamp is always after the old ctime */
> -=09=09inode_set_ctime_to_ts(inode, nfs_delegated_stamp(inode));
> -=09=09inode_set_mtime_to_ts(inode, attr->ia_mtime);
> -=09=09inode_maybe_inc_iversion(inode, true);
> -=09=09cache_flags |=3D NFS_INO_INVALID_CTIME | NFS_INO_INVALID_MTIME;
> -=09}
> -=09if (attr->ia_valid & ATTR_ATIME) {
> -=09=09inode_set_atime_to_ts(inode, attr->ia_atime);
> -=09=09cache_flags |=3D NFS_INO_INVALID_ATIME;
> -=09}
> -=09NFS_I(inode)->cache_validity &=3D ~cache_flags;
> -}
> -
>  static void nfs_update_atime(struct inode *inode)
>  {
>  =09inode_update_time(inode, FS_UPD_ATIME, 0);
> @@ -732,8 +714,6 @@ nfs_setattr(const struct mnt_idmap *idmap, struct den=
try *dentry,
>  =09struct nfs_fattr *fattr;
>  =09loff_t oldsize;
>  =09int error =3D 0;
> -=09kuid_t task_uid =3D current_fsuid();
> -=09kuid_t owner_uid =3D inode->i_uid;
> =20
>  =09nfs_inc_stats(inode, NFSIOS_VFSSETATTR);
> =20
> @@ -756,21 +736,15 @@ nfs_setattr(const struct mnt_idmap *idmap, struct d=
entry *dentry,
>  =09=09=09attr->ia_valid &=3D ~ATTR_SIZE;
>  =09}
> =20
> -=09if (nfs_have_delegated_mtime(inode) && attr->ia_valid & ATTR_MTIME) {
> +=09if (nfs_have_delegated_mtime(inode) &&
> +=09    (attr->ia_valid & ATTR_MTIME) &&
> +=09    !(attr->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET |
> +=09=09=09=09ATTR_TIMES_SET))) {
>  =09=09spin_lock(&inode->i_lock);
> -=09=09if (attr->ia_valid & ATTR_MTIME_SET) {
> -=09=09=09if (uid_eq(task_uid, owner_uid)) {
> -=09=09=09=09nfs_set_timestamps_to_ts(inode, attr);
> -=09=09=09=09attr->ia_valid &=3D ~(ATTR_MTIME|ATTR_MTIME_SET|
> -=09=09=09=09=09=09ATTR_ATIME|ATTR_ATIME_SET);
> -=09=09=09}
> -=09=09} else {
> -=09=09=09if (attr->ia_valid & ATTR_MTIME)
> -=09=09=09=09nfs_update_mtime(inode);
> -=09=09=09if (attr->ia_valid & ATTR_ATIME)
> -=09=09=09=09nfs_update_atime(inode);
> -=09=09=09attr->ia_valid &=3D ~(ATTR_MTIME|ATTR_ATIME);
> -=09=09}
> +=09=09nfs_update_mtime(inode);
> +=09=09if (attr->ia_valid & ATTR_ATIME)
> +=09=09=09nfs_update_atime(inode);
> +=09=09attr->ia_valid &=3D ~(ATTR_MTIME | ATTR_ATIME);
>  =09=09spin_unlock(&inode->i_lock);
>  =09} else if (nfs_have_delegated_atime(inode) &&
>  =09=09   attr->ia_valid & ATTR_ATIME &&
> diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
> index 6759fa61b9b4..76cbe9f89bdc 100644
> --- a/fs/nfs/nfs4proc.c
> +++ b/fs/nfs/nfs4proc.c
> @@ -3347,6 +3347,21 @@ static int _nfs4_do_setattr(struct inode *inode,
>  =09/* Servers should only apply open mode checks for file size changes *=
/
>  =09truncate =3D (arg->iap->ia_valid & ATTR_SIZE) ? true : false;
>  =09if (!truncate) {
> +=09=09/*
> +=09=09 * An explicit time setattr must reach the server as a
> +=09=09 * plain SETATTR.  If a delegated-timestamps delegation
> +=09=09 * (RFC 9754) is held, return it first so that the return
> +=09=09 * flush carries the pre-setattr I/O-driven times, instead
> +=09=09 * of re-sending the explicit values through the TIME_DELEG
> +=09=09 * window check, where a future time would be clamped and
> +=09=09 * overwrite the value just applied.
> +=09=09 */
> +=09=09if (nfs_have_delegated_mtime(inode) &&
> +=09=09    (arg->iap->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET))) {
> +=09=09=09status =3D __nfs4_inode_return_delegation(inode);
> +=09=09=09if (status)
> +=09=09=09=09return status;
> +=09=09}
>  =09=09nfs4_inode_make_writeable(inode);
>  =09=09goto zero_stateid;
>  =09}

I think this is probably the right thing to do. An explicit SETATTR
needs to be applied on the server without the guardrails that delegated
timestamps have.

In principle, we could probably cache times that the client realizes
are inside the server's window, but it doesn't seem worthwhile to do
so.

The big question is whether this has conflicts with the other delegated
timestamp patches I have. One of us will probably have to respin.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
