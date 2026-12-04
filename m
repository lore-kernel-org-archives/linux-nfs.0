Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405262;
	b=tKRASJ0fvHGMdJjDVEsLK/MhyPGN9hyMRNEG2ek/2D3Loaz9XrfcFudpi1nZ3jqLZHwM
	 +a1dOdNtzh3/NzyVznQTZ/srDXDaBzRNYcu3rJxVZS2Z6O0yXmmJGmSi0SK4Bu/I5nAwH
	 kn/blN1CRiRXIbgJ9+V4r3BqOhnSEAKIocrLHan+H5P254r1u+5U/5iD+mYBrg6d8MWAV
	 NkW1h5m3DPaYaj3vKV8DqOuc37IMlNPPxh2+vGVMLD4tMafr2KEM9aRYz7YjQQty/j8mV
	 F1dJ6iFqCT0zH5FCR6/RFlxqI/74xAQW/1+Y3reUxlD6HPZGCSd/nY9dcrnth0vcQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405262;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cYdsKcEC5SRSj3JdhWZqiFfT/0pE5cUB0b97ldhxj6Q=;
	b=GSlXyNkrxKq1q0ZO7QJE1FYf6FNsSJXABfvSI9XMIezXYdGl2Qfeb1PA23E57J7h3Dmm
	 GB0mWpUeUD5S1RGyzR3Na5MZw74+kcOaoRqr1ZqgHQGWlhzkdx9AJ9/RQyqerBN4h79kN
	 jKpdBu3HxZgEPCAYGCxKDhMwcj9I4Ej9uKIrjdR8PuEqTtUW0Kreg7aDwcI6WQ2XmJwSf
	 vyuO38OX/RmSaLt3oPc1K83zZOt7aFevreBOY2CK1wl1POwzgdSDpG9U6ImhkKZS/IpNh
	 bEeU5qJPH8VLJw2ZClBOcV7wdT7EyiuoQPqxlcwLyhhzJF4nMivvYoI2VMzU47bcYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuRK5mbl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D64606A32F;
	Fri,  4 Dec 2026 17:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuRK5mbl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6121F00936;
	Fri,  4 Dec 2026 17:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405262;
	bh=cYdsKcEC5SRSj3JdhWZqiFfT/0pE5cUB0b97ldhxj6Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LuRK5mblOfftU9BCoYxIpVAcPUzfxM4T23N1OP/cBrHkAmx+j++1CkSAcSSHKuYA/
	 fs3IlwcbokKWPeQO4gMpaePzkXk3JjFOys14yNlta7TpkwFkkBFPyWOHTBIXpzdBHm
	 +CWhaHrh4UyiOejFLhHopX3K92BLZEioScRxqUpaLf6IUw22qPxxeEMAQO7CiJhBaI
	 THbzBUQGYAM6lnDHlNRGYbhtlQUic5XkmQTLejpbN/KH2vN/yYQd3P9lBlNhJhJxfg
	 Qipby1fMtXYemge7ATQGgi3y/lAhhI6XSxR2ZKNmPZ2L7CzZEMjUPW/btEtquH5WyC
	 zXJbjeDjXnhAw==
Message-ID: <aabae9978bbd9b4784173e9cda6b008da99c7d86.camel@kernel.org>
Subject: Re: [PATCH 6/6] NFS: add nfs_flush_nowait()
From: Jeff Layton <jlayton@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, linux-nfs@vger.kernel.org, 
	linux-doc@vger.kernel.org
Date: Fri, 04 Dec 2026 12:27:39 -0500
In-Reply-To: <20261204-nfs-write-congestion-v1-6-f06cdcd58192@kernel.org>
References: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
	 <20261204-nfs-write-congestion-v1-6-f06cdcd58192@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 08:14 -0500, Jeff Layton wrote:
> close() under a write delegation should start writeback without
> waiting on congestion from other files on the server. filemap_flush()
> now throttles too, and keying "don't wait" off the wbc would also hit
> flusher passes, which must never give up (commit 2f1f31042ef0 ("nfs:
> Block on write congestion")). Add an NFS-local entry point:
>=20
> - __nfs_writepages(mapping, wbc, mode, how). nfs_writepages() passes
>   NFS_CONGESTION_WAIT (unchanged behaviour).
> - NFS_CONGESTION_STOP (WB_SYNC_NONE only): on a WRITE to a congested
>   client, zero nr_to_write so writeback_iter() exits normally. Queued
>   requests are sent; the rest stays dirty.
> - nfs_flush_nowait(mapping): whole-file WB_SYNC_NONE flush in stop
>   mode, inside wbc_attach_fdatawrite_inode()/wbc_detach_inode().
> - On an early stop, queue the rest to nfs_flush_async(), a
>   system_dfl_wq work item doing a normal throttled flush. The flusher
>   alone can take up to dirty_expire_centisecs (1GB close on a
>   congested server: ~31s, vs ~1.2s with filemap_flush()).
>   NFS_INO_FLUSH_ASYNC and _AGAIN allow one work item per inode without
>   losing requests. It holds an inode and an active superblock
>   reference, and is allocated GFP_NOWAIT; on failure the flusher
>   writes the data later.
> - Pass FLUSH_COND_STABLE, as wb_priority() does for
>   filemap_fdatawrite(): a file that fits in one WRITE goes FILE_SYNC
>   with no COMMIT (~10% in a small-file create/write/close benchmark).
>   nfs_generic_pgio() drops the flag after a pg_moreio WRITE, so larger
>   files and data after a stop stay UNSTABLE + COMMIT. The async work
>   item doesn't use the flag.
> - Tracepoints nfs_write_congestion_stop, nfs_flush_async_queue and
>   nfs_flush_async_done.
>=20
> Use it on close() under a write delegation whose space_limit allows
> caching. Since commit 5445b1fbd123 ("NFSv4: Respect the server imposed
> limit on how many changes we may cache") that path uses
> filemap_fdatawrite() to avoid waiting on writeback, but as WB_SYNC_ALL
> it now waits on congestion in the writepages loop.
>=20
> Signed-off-by: Jeff Layton <jlayton@kernel.org>
> ---
>  Documentation/admin-guide/nfs/nfs-client.rst |   6 +-
>  fs/nfs/internal.h                            |   8 ++
>  fs/nfs/nfs4file.c                            |   5 +-
>  fs/nfs/nfstrace.h                            |  60 +++++++-
>  fs/nfs/write.c                               | 201 +++++++++++++++++++++=
+++++-
>  include/linux/nfs_fs.h                       |   2 +
>  6 files changed, 274 insertions(+), 8 deletions(-)
>=20
> diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation=
/admin-guide/nfs/nfs-client.rst
> index 15dada7c454c..b94173b4a386 100644
> --- a/Documentation/admin-guide/nfs/nfs-client.rst
> +++ b/Documentation/admin-guide/nfs/nfs-client.rst
> @@ -74,7 +74,11 @@ completed. Once that count exceeds the limit, the clie=
nt instance is
>  marked congested, and a process writing back dirty data to it waits
>  after its next WRITE until the count falls to three quarters of the
>  limit. This applies to writeback by the flusher threads as well as to
> -fsync(), close() and sync(). Writes queued in the client but not yet
> +fsync(), close() and sync(). The exception is close() of a file under an
> +NFSv4 write delegation whose space_limit lets the client keep the data
> +cached: it starts writeback without waiting, and once the server is
> +congested it hands the remaining dirty data to a background work item,
> +which is throttled as usual. Writes queued in the client but not yet
>  sent are not counted, and O_DIRECT writes are neither counted nor
>  throttled. A value of 0 makes each writer wait after every WRITE until
>  all WRITEs in flight to that server have completed.
> diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
> index c93ab19b6b4a..b6ca0f03d518 100644
> --- a/fs/nfs/internal.h
> +++ b/fs/nfs/internal.h
> @@ -627,6 +627,14 @@ int  nfs_reconfigure(struct fs_context *);
>  /* write.c */
>  void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
>  void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
> +/* What nfs_writepages() does when a WRITE goes to a congested client */
> +enum nfs_congestion_mode {
> +	NFS_CONGESTION_WAIT,	/* wait for the congestion to clear */
> +	NFS_CONGESTION_STOP,	/* stop; leave the rest to async writeback */
> +};
> +
> +int nfs_flush_nowait(struct address_space *mapping);
> +void nfs_flush_async(struct inode *inode, enum nfs_congestion_mode mode)=
;
>  extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
>  			struct inode *inode, int ioflags, bool force_mds,
>  			const struct nfs_pgio_completion_ops *compl_ops);
> diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
> index 24f6be064c34..f0926b94e1c8 100644
> --- a/fs/nfs/nfs4file.c
> +++ b/fs/nfs/nfs4file.c
> @@ -123,10 +123,11 @@ nfs4_file_flush(struct file *file, fl_owner_t id)
> =20
>  	/*
>  	 * If we're holding a write delegation, then check if we're required
> -	 * to flush the i/o on close. If not, then just start the i/o now.
> +	 * to flush the i/o on close. If not, then just start the i/o now,
> +	 * without waiting for congestion caused by other files.
>  	 */
>  	if (!nfs4_delegation_flush_on_close(inode))
> -		return filemap_fdatawrite(file->f_mapping);
> +		return nfs_flush_nowait(file->f_mapping);
> =20
>  	/* Flush writes to the server and return any errors */
>  	since =3D filemap_sample_wb_err(file->f_mapping);
> diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
> index 066c7edec7bc..0855dc9a8029 100644
> --- a/fs/nfs/nfstrace.h
> +++ b/fs/nfs/nfstrace.h
> @@ -44,7 +44,9 @@
>  			{ BIT(NFS_INO_LAYOUTCOMMIT), "NEED_LAYOUTCOMMIT" }, \
>  			{ BIT(NFS_INO_LAYOUTCOMMITTING), "LAYOUTCOMMIT" }, \
>  			{ BIT(NFS_INO_LAYOUTSTATS), "LAYOUTSTATS" }, \
> -			{ BIT(NFS_INO_ODIRECT), "ODIRECT" })
> +			{ BIT(NFS_INO_ODIRECT), "ODIRECT" }, \
> +			{ BIT(NFS_INO_FLUSH_ASYNC), "FLUSH_ASYNC" }, \
> +			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" })
> =20
>  #define nfs_show_wb_flags(v) \
>  	__print_flags(v, "|", \
> @@ -1129,6 +1131,62 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
>  DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_on);
>  DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_off);
>  DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_wait);
> +DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_stop);
> +
> +TRACE_DEFINE_ENUM(NFS_CONGESTION_WAIT);
> +TRACE_DEFINE_ENUM(NFS_CONGESTION_STOP);
> +
> +#define show_nfs_congestion_mode(mode) \
> +	__print_symbolic(mode, \
> +		{ NFS_CONGESTION_WAIT, "WAIT" }, \
> +		{ NFS_CONGESTION_STOP, "STOP" })
> +
> +DECLARE_EVENT_CLASS(nfs_flush_async_event,
> +		TP_PROTO(
> +			const struct inode *inode,
> +			enum nfs_congestion_mode mode,
> +			int error
> +		),
> +
> +		TP_ARGS(inode, mode, error),
> +
> +		TP_STRUCT__entry(
> +			__field(dev_t, dev)
> +			__field(u32, fhandle)
> +			__field(u64, fileid)
> +			__field(unsigned int, mode)
> +			__field(int, error)
> +		),
> +
> +		TP_fast_assign(
> +			__entry->dev =3D inode->i_sb->s_dev;
> +			__entry->fileid =3D inode->i_ino;
> +			__entry->fhandle =3D nfs_fhandle_hash(NFS_FH(inode));
> +			__entry->mode =3D mode;
> +			__entry->error =3D error < 0 ? error : 0;
> +		),
> +
> +		TP_printk(
> +			"fileid=3D%02x:%02x:%llu fhandle=3D0x%08x mode=3D%s error=3D%d",
> +			MAJOR(__entry->dev), MINOR(__entry->dev),
> +			(unsigned long long)__entry->fileid,
> +			__entry->fhandle,
> +			show_nfs_congestion_mode(__entry->mode),
> +			__entry->error
> +		)
> +);
> +
> +#define DEFINE_NFS_FLUSH_ASYNC_EVENT(name) \
> +	DEFINE_EVENT(nfs_flush_async_event, name, \
> +			TP_PROTO( \
> +				const struct inode *inode, \
> +				enum nfs_congestion_mode mode, \
> +				int error \
> +			), \
> +			TP_ARGS(inode, mode, error))
> +
> +DEFINE_NFS_FLUSH_ASYNC_EVENT(nfs_flush_async_queue);
> +DEFINE_NFS_FLUSH_ASYNC_EVENT(nfs_flush_async_done);
> =20
>  DECLARE_EVENT_CLASS(nfs_kiocb_event,
>  		TP_PROTO(
> diff --git a/fs/nfs/write.c b/fs/nfs/write.c
> index 62b5ab371894..187470c6713f 100644
> --- a/fs/nfs/write.c
> +++ b/fs/nfs/write.c
> @@ -764,13 +764,31 @@ static void nfs_io_completion_commit(void *inode)
>  	nfs_commit_inode(inode, 0);
>  }
> =20
> -int nfs_writepages(struct address_space *mapping, struct writeback_contr=
ol *wbc)
> +static void nfs_writepages_stop(struct nfs_pageio_descriptor *pgio,
> +				struct writeback_control *wbc)
> +{
> +	struct nfs_client *clp =3D pgio->pg_congested_clp;
> +
> +	trace_nfs_write_congestion_stop(clp, nfs_write_inflight(clp),
> +					nfs_congestion_on_thresh());
> +	nfs_pageio_clear_congested(pgio);
> +	wbc->nr_to_write =3D 0;
> +}
> +
> +/*
> + * @how is added to the stability flags derived from @wbc, for the cases
> + * where nfs_writepages() would ask for them (no "write=3Deager", or a
> + * flusher pass).
> + */
> +static int __nfs_writepages(struct address_space *mapping,
> +			    struct writeback_control *wbc,
> +			    enum nfs_congestion_mode mode, int how)
>  {
>  	struct inode *inode =3D mapping->host;
>  	struct nfs_pageio_descriptor pgio;
>  	struct nfs_io_completion *ioc =3D NULL;
>  	unsigned int mntflags =3D NFS_SERVER(inode)->flags;
> -	bool killed =3D false;
> +	bool killed =3D false, stopped =3D false;
>  	int priority =3D 0;
>  	int err;
> =20
> @@ -784,7 +802,7 @@ int nfs_writepages(struct address_space *mapping, str=
uct writeback_control *wbc)
>  		if (ioc)
>  			nfs_io_completion_init(ioc, nfs_io_completion_commit,
>  					       inode);
> -		priority =3D wb_priority(wbc);
> +		priority =3D wb_priority(wbc) | how;
>  	}
> =20
>  	do {
> @@ -799,6 +817,17 @@ int nfs_writepages(struct address_space *mapping, st=
ruct writeback_control *wbc)
>  			folio_unlock(folio);
>  			if (!pgio.pg_congested_clp)
>  				continue;
> +			/*
> +			 * Stop instead of waiting: with nr_to_write at zero,
> +			 * writeback_iter() releases its batch and returns
> +			 * NULL. Folios not reached stay dirty.
> +			 */
> +			if (mode =3D=3D NFS_CONGESTION_STOP &&
> +			    wbc->sync_mode =3D=3D WB_SYNC_NONE) {
> +				nfs_writepages_stop(&pgio, wbc);
> +				stopped =3D true;
> +				continue;
> +			}
>  			/*
>  			 * Throttle before sending more. On a fatal signal,
>  			 * stop waiting and let writeback_iter() see the
> @@ -818,7 +847,7 @@ int nfs_writepages(struct address_space *mapping, str=
uct writeback_control *wbc)
>  		nfs_pageio_clear_congested(&pgio);
>  		if (err =3D=3D -EAGAIN && mntflags & NFS_MOUNT_SOFTERR)
>  			break;
> -	} while (err < 0 && !nfs_error_is_fatal(err));
> +	} while (err < 0 && !nfs_error_is_fatal(err) && !stopped);
>  	nfs_io_completion_put(ioc);
> =20
>  	if (err > 0)
> @@ -827,6 +856,170 @@ int nfs_writepages(struct address_space *mapping, s=
truct writeback_control *wbc)
>  	return err;
>  }
> =20
> +int nfs_writepages(struct address_space *mapping, struct writeback_contr=
ol *wbc)
> +{
> +	return __nfs_writepages(mapping, wbc, NFS_CONGESTION_WAIT, 0);
> +}
> +
> +/*
> + * WB_SYNC_NONE writeback of the whole of @mapping. If @stopped is not
> + * NULL, report whether the stop path ended it early; that is the only w=
ay
> + * nr_to_write, which starts at LONG_MAX, can drop to zero.
> + */
> +static int nfs_flush_mapping(struct address_space *mapping,
> +			     enum nfs_congestion_mode mode, int how,
> +			     bool *stopped)
> +{
> +	struct writeback_control wbc =3D {
> +		.sync_mode	=3D WB_SYNC_NONE,
> +		.nr_to_write	=3D LONG_MAX,
> +		.range_start	=3D 0,
> +		.range_end	=3D LLONG_MAX,
> +	};
> +	int ret;
> +
> +	if (!mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +		return 0;
> +
> +	wbc_attach_fdatawrite_inode(&wbc, mapping->host);
> +	ret =3D __nfs_writepages(mapping, &wbc, mode, how);
> +	wbc_detach_inode(&wbc);
> +	if (stopped)
> +		*stopped =3D wbc.nr_to_write <=3D 0;
> +	return ret;
> +}
> +
> +struct nfs_flush_async {
> +	struct work_struct		work;
> +	struct inode			*inode;
> +	enum nfs_congestion_mode	mode;
> +};
> +
> +static void nfs_flush_async_bits(enum nfs_congestion_mode mode,
> +				 int *active, int *again)
> +{
> +	*active =3D NFS_INO_FLUSH_ASYNC;
> +	*again =3D NFS_INO_FLUSH_ASYNC_AGAIN;
> +}
> +
> +static void nfs_flush_async_work(struct work_struct *work)
> +{
> +	struct nfs_flush_async *fa =3D
> +		container_of(work, struct nfs_flush_async, work);
> +	struct inode *inode =3D fa->inode;
> +	struct super_block *sb =3D inode->i_sb;
> +	unsigned long *flags =3D &NFS_I(inode)->flags;
> +	int active, again, ret;
> +
> +	nfs_flush_async_bits(fa->mode, &active, &again);
> +	for (;;) {
> +		clear_bit(again, flags);
> +		/*
> +		 * Clear @again before looking for dirty folios, so that a
> +		 * request for data dirtied after this pass started its
> +		 * lookup is seen by the check below.
> +		 */
> +		smp_mb__after_atomic();
> +		ret =3D nfs_flush_mapping(inode->i_mapping, fa->mode, 0, NULL);
> +		trace_nfs_flush_async_done(inode, fa->mode, ret);
> +		if (test_bit(again, flags))
> +			continue;
> +		/*
> +		 * Give up ownership, then look again: a request that set
> +		 * @again before we cleared @active found it set and relies
> +		 * on us. If someone else has already taken @active, they
> +		 * will do it.
> +		 */
> +		clear_bit(active, flags);
> +		/* Pairs with set_bit() + test_and_set_bit() in nfs_flush_async() */
> +		smp_mb__after_atomic();
> +		if (!test_bit(again, flags) || test_and_set_bit(active, flags))
> +			break;
> +	}
> +	iput(inode);
> +	nfs_sb_deactive(sb);
> +	kfree(fa);
> +}
> +
> +/**
> + * nfs_flush_async - start writeback of an inode from a work item
> + * @inode: inode to write back
> + * @mode: how the writeback treats write congestion
> + *
> + * Queue WB_SYNC_NONE writeback of the whole file on a work item, withou=
t
> + * waiting for it. Each inode has at most one such work item per mode; a
> + * request made while one is queued or running makes it go round again
> + * instead of queueing another.
> + *
> + * Best effort: if the work item can't be set up, the flusher still writ=
es
> + * the data back eventually. The caller must hold a reference to @inode.
> + */
> +void nfs_flush_async(struct inode *inode, enum nfs_congestion_mode mode)
> +{
> +	unsigned long *flags =3D &NFS_I(inode)->flags;
> +	struct nfs_flush_async *fa;
> +	int active, again;
> +
> +	if (!S_ISREG(inode->i_mode) ||
> +	    !mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
> +		return;
> +
> +	nfs_flush_async_bits(mode, &active, &again);
> +	set_bit(again, flags);
> +	if (test_and_set_bit(active, flags))
> +		return;
> +
> +	fa =3D kmalloc_obj(*fa, GFP_NOWAIT);
> +	if (!fa)
> +		goto out_clear;
> +	/* The caller holds a reference, so an iput() here can't be the last */
> +	fa->inode =3D igrab(inode);
> +	if (!fa->inode)
> +		goto out_free;
> +	/* Keep the superblock alive too: an inode reference doesn't */
> +	if (!nfs_sb_active(inode->i_sb))
> +		goto out_iput;
> +	fa->mode =3D mode;
> +	INIT_WORK(&fa->work, nfs_flush_async_work);
> +	trace_nfs_flush_async_queue(inode, mode, 0);
> +	queue_work(system_dfl_wq, &fa->work);

Self-review here:

This is going to be problematic. We need our own workqueue here at
least so we don't tie up all of the system_dfl_wq slots. I have a
respin in the works to fix that and some other things that agentic
review turned up. I'll send a v2 in a few days.

Let me know if you have issues with the general approach, however.

> +	return;
> +
> +out_iput:
> +	iput(fa->inode);
> +out_free:
> +	kfree(fa);
> +out_clear:
> +	clear_bit(active, flags);
> +}
> +
> +/**
> + * nfs_flush_nowait - start writeback without waiting on congestion
> + * @mapping: address space to flush
> + *
> + * Start writeback of all dirty data in @mapping, like filemap_flush(),
> + * but never wait for write congestion to clear. Once a WRITE goes to a
> + * congested client, stop, and hand the folios not yet reached to a work
> + * item that writes them back with the usual throttling.
> + *
> + * A file that fits in one WRITE is sent FILE_SYNC, as WB_SYNC_ALL
> + * writeback would, so that it needs no COMMIT.
> + *
> + * Return: 0, or a negative errno if starting writeback failed.
> + */
> +int nfs_flush_nowait(struct address_space *mapping)
> +{
> +	bool stopped =3D false;
> +	int ret;
> +
> +	ret =3D nfs_flush_mapping(mapping, NFS_CONGESTION_STOP,
> +				FLUSH_COND_STABLE, &stopped);
> +	if (stopped)
> +		nfs_flush_async(mapping->host, NFS_CONGESTION_WAIT);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nfs_flush_nowait);
> +
>  /*
>   * Insert a write request into an inode
>   */
> diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
> index 29f59796ed57..4e1a6d8acc10 100644
> --- a/include/linux/nfs_fs.h
> +++ b/include/linux/nfs_fs.h
> @@ -347,6 +347,8 @@ struct nfs4_copy_state {
>  #define NFS_INO_LAYOUTSTATS	(11)		/* layoutstats inflight */
>  #define NFS_INO_ODIRECT		(12)		/* I/O setting is O_DIRECT */
>  #define NFS_INO_REQ_DIR_DELEG	(13)		/* Request a directory delegation */
> +#define NFS_INO_FLUSH_ASYNC	(14)		/* async flush queued or running */
> +#define NFS_INO_FLUSH_ASYNC_AGAIN (15)		/* async flush requested again *=
/
> =20
>  static inline struct nfs_inode *NFS_I(const struct inode *inode)
>  {

--=20
Jeff Layton <jlayton@kernel.org>
