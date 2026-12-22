Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910092;
	b=DotZ7j4+dGtNjedEzXS0eF+qsJX1dXYw9U/6WQBROZQLhDjWmGjJAkXFkyvGJEx8WS6v
	 FRAUMzg0tcA2RaYAh7eDU5Kj/05EZaNTX+fy4wvCMHoW+phQ+tQTzWl5q66IpY2hSqxdo
	 mIti24b5brfBNbIq2jTu0gH+pvkQvMcULpO9mTCB4LhqrinrY6/chwoyhb6lfNkjBMDM7
	 kvDcsILLMyLrmsUxE+P8HKSqnnDhKQ+E3OagcGgYxFcIxuvTw/uFk+ewl/X8ZbmDhhSf8
	 t15qTmZY2a01PEx0OSfZQ5LMFZb3TVo2C/qRh5ZalW3nvWXkexo3d4VJB66t64NL93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eyJ/zPx/+sLy1v+TTvB2Htf0FsH3HUtMlOxsJs8YbW4=;
	b=LeHkCf8RjAEvbsbAD4/X61PUke2ktueEmH4mbo4pMbkmRsoeoDlZVVFx+ndLG4Ex3KEX
	 W3SuE7t+1BxuhOn9CaYbR35esaPKy8SiQ7ji8LJG8OLKr8MeS8l+qiZfKuLagfaLagpHu
	 wXaj6uFeJj3orm3EiKQLTexDGeRqxiKV5p014eymRRrp0RaGgDbV5fj6xtFkwuBckikLM
	 LVHLrMNWF8dr7/rhQ0k9nRBireGcxFinZtOV5gm1+oQLPB2eeWyGzZcfb+oox6XLs9Qnx
	 X8MPb6bhMQ5ANe3iG+udzokNdz2T7wg4/uss3/Ny0vjHKWzGOjBFW8A63ERJkI+9a3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGB+5SsL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E6D606A31A
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 03:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGB+5SsL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E381F000DA;
	Tue, 22 Dec 2026 03:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910092;
	bh=eyJ/zPx/+sLy1v+TTvB2Htf0FsH3HUtMlOxsJs8YbW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nGB+5SsLnnGONByPqUt9vQ4Txo712IHt49wnDwFqLI39Z/ALsBD8hIBxY6r30/ZfS
	 MpfHwFzepq+B2AqBBsFUozRazd7BNMtNVrXGPVFsZ2jdj5D2QmJWZBy8os4luMgpk7
	 MayUpEtNflYI0xp0UwS8+5cPyynJisuIN1+lzUMg+rusKhOU0fbk3BxNcO/xUqq207
	 yAnbCFCMiTbOF1a+6m0Y4TZ0HuDpmJzWm2YRrXYV1dQ6YjjphshWC88D/KIn6miRKY
	 bDw3swwLDtkQ1l0vq09Mzg/D9qpNUWnhRfRRq+sNduCHT/JzuXiNgHn6iUlJDumRiq
	 U4PpTYsBpZyOA==
Date: Tue, 22 Dec 2026 11:28:08 +0800
From: Zorro Lang <zlang@kernel.org>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSv4: stop proxying explicit utimensat times via
 TIME_DELEG
Message-ID: <aynswXc-LOWp6qDr@zlang-mailbox>
Mail-Followup-To: Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org
References: <20261220204443.1696189-1-zlang@kernel.org>
 <f2dcc87c1b34392a3a83e54930f53a2f09150009.camel@kernel.org>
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
In-Reply-To: <f2dcc87c1b34392a3a83e54930f53a2f09150009.camel@kernel.org>

On Mon, Dec 21, 2026 at 07:12:27AM -0500, Jeff Layton wrote:
> On Mon, 2026-12-21 at 04:44 +0800, Zorro Lang wrote:
> > When the server grants an OPEN_DELEGATE_WRITE_ATTRS_DELEG (RFC 9754)
> > delegation, the client is the authority for the file's times and
> > passes them back at delegation return in a SETATTR carrying the
> > fattr4_time_deleg_access/modify attributes.  Per RFC 9754, those
> > attributes only carry I/O-driven time progression: the server
> > ignores a presented time that predates the original time, and clamps
> > a future time to the current server time.
> > 
> > nfs_setattr() routed every mtime update into this channel while a
> > delegated-mtime delegation was held, including explicit-time
> > utimensat calls (ATTR_MTIME_SET/ATTR_ATIME_SET).  Such values are
> > arbitrary and frequently fall outside the RFC 9754 window, so they
> > were silently lost at delegation return (reproduced by xfstests
> > generic/258): with touch -t 196001010101 the server answered
> > NFS4_OK to the return flush yet never applied the time, and a
> > future time such as 2030 was clamped to the current time instead
> > of being stored.
> > 
> > Stop caching explicit time setattrs locally.  With an explicit time,
> > nfs_setattr() now leaves the attributes set and falls through to the
> > normal SETATTR path, bringing delegated-mtime in line with
> > delegated-atime.  When a delegated-mtime delegation is held,
> > _nfs4_do_setattr() returns it first so the return flush carries the
> > pre-setattr I/O-driven times and cannot re-send the explicit values
> > through the RFC 9754 window check, where a future time would be
> > clamped and overwrite the value just applied.  If the return fails,
> > the setattr aborts with that error instead of proceeding with the
> > delegation still attached.  Because this is gated on
> > nfs_have_delegated_mtime(), plain write delegations and other
> > setattrs are unaffected.
> > 
> > Plain touch (utimensat with NULL times) and writeback are unchanged:
> > they are still cached locally and flushed at delegation return as
> > designed.
> > 
> > Link: https://lore.kernel.org/linux-nfs/ax67vIXN5bMM6c6y@zlang-mailbox/
> > Fixes: aba41e90aade ("NFSv4.2: fix setattr caching of TIME_[MODIFY|ACCESS]_SET when timestamps are delegated")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Zorro Lang <zlang@kernel.org>
> > ---
> > 
> > Tested on v7.4-rc7, NFSv4.2 over XFS, fs.leases-enable=1:
> >  - Explicit times (1960, 2020, 2030): applied immediately on the
> >    server without unmount; future time (2030) is stored intact
> >    without clamping, and all values persist across cycle mount.
> >  - Plain touch (UTIME_NOW): still cached locally and flushed on
> >   delegation return.
> >  - atime-only (touch -a -t 1960) and mixed utimensat (explicit atime
> >    + mtime=UTIME_NOW): both reach the server as expected.
> >  - Writeback ordering (32K dirty write without fsync + touch -t
> >    1960): server observes both size=32768 and mtime=1960 with no
> >    delayed-writeback clobbering.
> >  - Wire capture: touch -t triggers DELEGRETURN (with TIME_DELEG_*
> >    flush) followed by a plain SETATTR (TIME_ACCESS_SET /
> >    TIME_MODIFY_SET); no TIME_DELEG_* flush occurs at unmount.
> >  - xfstests: generic/258 passes 6/6 runs (previously 3/6 and 8/9
> >    failures), and the nfs "-g quick" group passes with no
> >    regressions.
> > 
> > New xfstests coverage for the explicit past/future times,
> > atime-only, UTIME_NOW, and writeback-ordering cases above (both
> > generic and NFSv4.2 delegation-checked variants) is in progress.
> > 
> > Thanks,
> > Zorro
> > 
> >  fs/nfs/delegation.c | 23 +++++++++++++++++++----
> >  fs/nfs/delegation.h |  1 +
> >  fs/nfs/inode.c      | 42 ++++++++----------------------------------
> >  fs/nfs/nfs4proc.c   | 15 +++++++++++++++
> >  4 files changed, 43 insertions(+), 38 deletions(-)
> > 
> > diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
> > index ad774316f716..f6fe8ffbcd15 100644
> > --- a/fs/nfs/delegation.c
> > +++ b/fs/nfs/delegation.c
> > @@ -808,7 +808,7 @@ void nfs_inode_evict_delegation(struct inode *inode)
> >  }
> >  
> >  /**
> > - * nfs4_inode_return_delegation - synchronously return a delegation
> > + * __nfs4_inode_return_delegation - synchronously return a delegation
> >   * @inode: inode to process
> >   *
> >   * This routine will always flush any dirty data to disk on the
> > @@ -817,21 +817,36 @@ void nfs_inode_evict_delegation(struct inode *inode)
> >   *
> >   * Returns zero on success, or a negative errno value.
> >   */
> > -void nfs4_inode_return_delegation(struct inode *inode)
> > +int __nfs4_inode_return_delegation(struct inode *inode)
> >  {
> >  	struct nfs_inode *nfsi = NFS_I(inode);
> >  	struct nfs_delegation *delegation;
> > +	int err;
> >  
> >  	delegation = nfs_start_delegation_return(nfsi);
> >  	if (!delegation)
> > -		return;
> > +		return 0;
> >  
> >  	/* Synchronous recall of any application leases */
> >  	break_lease(inode, O_WRONLY | O_RDWR);
> >  	if (S_ISREG(inode->i_mode))
> >  		nfs_wb_all(inode);
> > -	nfs_end_delegation_return(inode, delegation, true);
> > +	err = nfs_end_delegation_return(inode, delegation, true);
> >  	nfs_put_delegation(delegation);
> > +	return err;
> > +}
> > +
> > +/**
> > + * nfs4_inode_return_delegation - synchronously return a delegation
> > + * @inode: inode to process
> > + *
> > + * Wrapper that discards the return status of
> > + * __nfs4_inode_return_delegation() for callers that do not care,
> > + * such as nfs_rpc_ops.return_delegation.
> > + */
> > +void nfs4_inode_return_delegation(struct inode *inode)
> > +{
> > +	__nfs4_inode_return_delegation(inode);
> >  }
> >  
> >  /**
> > diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
> > index cd6142939d34..3f763108cd56 100644
> > --- a/fs/nfs/delegation.h
> > +++ b/fs/nfs/delegation.h
> > @@ -46,6 +46,7 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
> >  void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
> >  				  fmode_t type, const nfs4_stateid *stateid,
> >  				  unsigned long pagemod_limit, u32 deleg_type);
> > +int __nfs4_inode_return_delegation(struct inode *inode);
> >  void nfs4_inode_return_delegation(struct inode *inode);
> >  void nfs4_inode_return_delegation_on_close(struct inode *inode);
> >  void nfs4_inode_set_return_delegation_on_close(struct inode *inode);
> > diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
> > index 5a682f74d7d1..4591ff434817 100644
> > --- a/fs/nfs/inode.c
> > +++ b/fs/nfs/inode.c
> > @@ -663,24 +663,6 @@ void nfs_delegated_ctime_raise(struct inode *inode,
> >  }
> >  EXPORT_SYMBOL_GPL(nfs_delegated_ctime_raise);
> >  
> > -static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *attr)
> > -{
> > -	unsigned int cache_flags = 0;
> > -
> > -	if (attr->ia_valid & ATTR_MTIME_SET) {
> > -		/* The stamp is always after the old ctime */
> > -		inode_set_ctime_to_ts(inode, nfs_delegated_stamp(inode));
> > -		inode_set_mtime_to_ts(inode, attr->ia_mtime);
> > -		inode_maybe_inc_iversion(inode, true);
> > -		cache_flags |= NFS_INO_INVALID_CTIME | NFS_INO_INVALID_MTIME;
> > -	}
> > -	if (attr->ia_valid & ATTR_ATIME) {
> > -		inode_set_atime_to_ts(inode, attr->ia_atime);
> > -		cache_flags |= NFS_INO_INVALID_ATIME;
> > -	}
> > -	NFS_I(inode)->cache_validity &= ~cache_flags;
> > -}
> > -
> >  static void nfs_update_atime(struct inode *inode)
> >  {
> >  	inode_update_time(inode, FS_UPD_ATIME, 0);
> > @@ -732,8 +714,6 @@ nfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
> >  	struct nfs_fattr *fattr;
> >  	loff_t oldsize;
> >  	int error = 0;
> > -	kuid_t task_uid = current_fsuid();
> > -	kuid_t owner_uid = inode->i_uid;
> >  
> >  	nfs_inc_stats(inode, NFSIOS_VFSSETATTR);
> >  
> > @@ -756,21 +736,15 @@ nfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
> >  			attr->ia_valid &= ~ATTR_SIZE;
> >  	}
> >  
> > -	if (nfs_have_delegated_mtime(inode) && attr->ia_valid & ATTR_MTIME) {
> > +	if (nfs_have_delegated_mtime(inode) &&
> > +	    (attr->ia_valid & ATTR_MTIME) &&
> > +	    !(attr->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET |
> > +				ATTR_TIMES_SET))) {
> >  		spin_lock(&inode->i_lock);
> > -		if (attr->ia_valid & ATTR_MTIME_SET) {
> > -			if (uid_eq(task_uid, owner_uid)) {
> > -				nfs_set_timestamps_to_ts(inode, attr);
> > -				attr->ia_valid &= ~(ATTR_MTIME|ATTR_MTIME_SET|
> > -						ATTR_ATIME|ATTR_ATIME_SET);
> > -			}
> > -		} else {
> > -			if (attr->ia_valid & ATTR_MTIME)
> > -				nfs_update_mtime(inode);
> > -			if (attr->ia_valid & ATTR_ATIME)
> > -				nfs_update_atime(inode);
> > -			attr->ia_valid &= ~(ATTR_MTIME|ATTR_ATIME);
> > -		}
> > +		nfs_update_mtime(inode);
> > +		if (attr->ia_valid & ATTR_ATIME)
> > +			nfs_update_atime(inode);
> > +		attr->ia_valid &= ~(ATTR_MTIME | ATTR_ATIME);
> >  		spin_unlock(&inode->i_lock);
> >  	} else if (nfs_have_delegated_atime(inode) &&
> >  		   attr->ia_valid & ATTR_ATIME &&
> > diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
> > index 6759fa61b9b4..76cbe9f89bdc 100644
> > --- a/fs/nfs/nfs4proc.c
> > +++ b/fs/nfs/nfs4proc.c
> > @@ -3347,6 +3347,21 @@ static int _nfs4_do_setattr(struct inode *inode,
> >  	/* Servers should only apply open mode checks for file size changes */
> >  	truncate = (arg->iap->ia_valid & ATTR_SIZE) ? true : false;
> >  	if (!truncate) {
> > +		/*
> > +		 * An explicit time setattr must reach the server as a
> > +		 * plain SETATTR.  If a delegated-timestamps delegation
> > +		 * (RFC 9754) is held, return it first so that the return
> > +		 * flush carries the pre-setattr I/O-driven times, instead
> > +		 * of re-sending the explicit values through the TIME_DELEG
> > +		 * window check, where a future time would be clamped and
> > +		 * overwrite the value just applied.
> > +		 */
> > +		if (nfs_have_delegated_mtime(inode) &&
> > +		    (arg->iap->ia_valid & (ATTR_MTIME_SET | ATTR_ATIME_SET))) {
> > +			status = __nfs4_inode_return_delegation(inode);
> > +			if (status)
> > +				return status;
> > +		}
> >  		nfs4_inode_make_writeable(inode);
> >  		goto zero_stateid;
> >  	}
> 
> I think this is probably the right thing to do. An explicit SETATTR
> needs to be applied on the server without the guardrails that delegated
> timestamps have.
> 
> In principle, we could probably cache times that the client realizes
> are inside the server's window, but it doesn't seem worthwhile to do
> so.
> 
> The big question is whether this has conflicts with the other delegated
> timestamp patches I have. One of us will probably have to respin.

Hi Jeff, thanks for your review. No worries, if your patchset is finalized,
send me a repo link and I can rebase onto your branch and resend v2.

Thanks,
Zorro

> 
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
