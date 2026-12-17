Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513411;
	b=BN5o1+Eu0p64z9cyRPyrKvTYrqDJuDmlrs4GTfsn3FgQol/3ymqQhUurNQsUbCn95qq6
	 gTPNRi8npuV1HjSOeQC0LuCrwSQLk8g8PeJlE7Zq/9IuWn73Ltc9sr7SLYEKL8TUHL4Gj
	 4wPN0On2rIycs3dcDp044fnYuKImsz1Bfazc05VgfSpXZQ5HKD/cymrd4zxR7iH4mGLdF
	 oQau8jb9igS8D0g7tgP5ULAAB2ehloyASKZz3dNObeFTAEQJ6LN3FxWzafMG97JHDCv1/
	 0y7BPrRGprPEouMwtoQMSVvh8c75DnQBad4AX86YJY5RZoUNawIhrSuRN1ibZ3g15BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513411;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=mtOUAiVIw48OkaLhrUS0W4jZqEz3r9bBM+edpY1GagI=;
	b=NjEiJsGrZXZSJvZdhGjUp5uWtCpJXvzX12uj92LyIgf9nM51Hgrbb/FWk6ETYk55Rtgy
	 I5UGklx9Nd06stwRyPUXvDbCJY7SPaEjWexmkkpi5BTy8p5Mf5ZdrqdBRHX5lfDTaQd/h
	 7JFJeiz9k68dH34dqJAW6WMUNZYMH9ZsPaOuRUVDwR904EOzHgbNBdhqS/PMuVC/uhnO3
	 lFGPcpGzy0aLIxcnJ464zaSM+c18TwXrBfaay63XX4tKVCGD43X7irlGKK/8mDaepiUfJ
	 oBkGlmjsTnQeD3Mpz2xj4eIBDGXGI1GUnPnlpAmHKPexuZyPEo02izmebV8xUWgaAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7fYPUCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C663606A31D;
	Thu, 17 Dec 2026 13:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7fYPUCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038141F00936;
	Thu, 17 Dec 2026 13:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513411;
	bh=mtOUAiVIw48OkaLhrUS0W4jZqEz3r9bBM+edpY1GagI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q7fYPUCQuIv/nz6+sRHhax/mBkTnohKKJnThBsB/gkXPe2t4OXuN3AtKIs8coW12X
	 SGWoVih4si/YRJ9nfeRCdEpVA9kofwBAqBPMmgFTugi6tLWeJK0nftQhZRvoAOCn3m
	 vktbxOuyExcFZ+aExF6QJq5s/nQk+gh/8ifjMN8t8TTTt7NkcpBG7aTVsdjCAHwaoS
	 qRCr4WlBUR4g4FBYFEvd2dAraFSZ0odEen8Wb86IlbXkzsrUPlxftrr0eyiEYU4obi
	 fI5m4ICZi/Iqj0ZdngXvNesRtGvkxN4PAGW/UdWQCpVgsyGQufWyCYAL9EyNEjhWIl
	 QVOWZzZ/bNkZg==
Message-ID: <d21f71de462bacb5eb69c45ee1a0de4a43b3a12e.camel@kernel.org>
Subject: Re: [PATCH v6 00/10] filelock: share nfsd's delegation recall filter
From: Jeff Layton <jlayton@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, neil@brown.name, okorniev@redhat.com,
 dai.ngo@oracle.com, 	tom@talpey.com, rostedt@goodmis.org,
 mhiramat@kernel.org, 	mathieu.desnoyers@efficios.com, mjguzik@gmail.com,
 zhaogongyi@bytedance.com, 	hi@tychen.cc, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, 	linux-ext4@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 08:16:43 -0500
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

On Wed, 2026-12-16 at 15:07 +0000, Hungyu Lin wrote:
> With F_SETDELEG the owner of a file can make unlink(), rename(),
> chmod() and chown() of it hang: remove the delegation when it is
> recalled and set it again right away. The new delegation was never
> broken, so __break_lease() keeps waiting for it. nfsd already keeps
> recently recalled delegations in a bloom filter, but that filter is
> private to nfsd.
>=20
> Move nfsd's filter to fs/locks.c and use it for both nfsd and
> F_SETDELEG, with one pair of filters per superblock. When a delegation
> being broken is removed, record its key; refuse a new delegation while
> its key is in the filter. Refuse changes to an existing delegation once
> an unlock is pending. The record and lookup for the local lease path
> are serialized by the inode's flc_lock.
>=20
> Changes in v6:
> - key the filters on a hash of the filehandle that exportfs_encode_fid()
>   returns, and of the inode number and i_generation only if it returns
>   none, so files in btrfs snapshots no longer share a key (Tianyi, Jeff)
> - compute the key only where sleeping is allowed and keep the hash in
>   nfs4_file and in a new file_lease field, fl_deleg_hash (Jeff)
> - FILE_LOCKING selects EXPORTFS
> - keep the filters per superblock, so that filling them on one
>   filesystem no longer refuses delegations on the others (Jeff)
> - inode_set_generation() also gives the delegations on the inode the new
>   key, and carries a blocked key over when the inode has no lock context
> - check the filter after leases_enable, so F_SETDELEG still fails with
>   -EINVAL when leases are disabled
> - say in patch 3 that F_SETDELEG now fails with -EAGAIN for 30 to 60
>   seconds after a recall
> - delegation_blocked() takes the key along with the inode
> - Link to v5: https://lore.kernel.org/r/20261215081231.96219-1-dennylin07=
07@gmail.com
>=20
> Changes in v5:
> - move nfsd's bloom filter into fs/locks.c and share it with
>   F_SETDELEG (Jeff)
> - drop the lease manager of its own for F_SETDELEG and check the
>   filter in generic_add_lease() for every delegation (Jeff)
> - use an inode-based key for both callers and carry a blocked key across
>   ext2/ext4 SETVERSION changes
> - age the filters by elapsed time
> - refuse changes to a delegation pending unlock
> - move the refusal trace into the shared lookup so nfsd refusals are
>   counted too
> - make the shared filters 1024 bits; nfsd's were 256
> - no Cc: stable any more, see below
> - new subject, was "filelock: don't hand out a delegation that was just
>   recalled"
> - Link to v4: https://lore.kernel.org/r/20261210234108.29596-1-dennylin07=
07@gmail.com
>=20
> Changes in v4:
> - note the inode again when a recalled delegation is given up or times
>   out, and block for two to four lease break times, as the breaker can
>   still be waiting after one to two
> - keep the time the filters were last swapped, like nfsd, instead of
>   dividing the time by lease-break-time, so that a change of
>   lease-break-time only changes how long they are kept
> - don't take the lock when the filters are empty, like nfsd
> - hash s_dev instead of the super_block pointer
> - Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin07=
07@gmail.com
>=20
> Changes in v3:
> - block new delegations after a recall in a lease manager of their own
>   for F_SETDELEG, like nfsd, instead of in __break_lease() and
>   generic_add_lease() (Jeff)
> - block for one to two lease break times (Jeff)
> - add a tracepoint for refused delegations (Jeff)
> - __break_lease(), try_break_deleg(), struct delegated_inode,
>   struct file_lock_context and the trace flags are not changed any more
> - new subject, was "filelock: don't hand out a delegation that is being
>   recalled"
> - Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin07=
07@gmail.com
>=20
> Changes in v2:
> - don't lift the block early, set it only once a breaker waits again
> - break the leases that are set while __break_lease() is waiting
> - Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin07=
07@gmail.com
>=20
> nfsd's key changes from a hash of its knfsd_fh to a hash of the
> filehandle that exportfs_encode_fid() returns for the inode. That one
> depends neither on the export nor on the parent directory, so nfsd and
> F_SETDELEG get the same key for an inode, and the knfsd filehandles of
> one inode share it. Like the knfsd_fh, it tells files in btrfs snapshots
> apart. Encoding may sleep, so nfsd computes the key before taking
> inode->i_lock and generic_add_lease() before taking flc_lock.
>=20
> The key is only as precise as the filesystem's filehandle. Filesystems
> without export operations, such as cifs and exfat, and handles larger
> than MAX_HANDLE_SZ get the inode number and i_generation, as in v5. A
> filesystem that fails to encode a handle only some of the time, as
> overlayfs can when an allocation fails, gives that inode two keys, and
> a request under the other key is not refused, as before this series.
>=20
> The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
> on ext4 without metadata_csum, and the filehandle contains it. The
> SETVERSION paths go through inode_set_generation(), which gives the
> delegations on the inode the new key and records the new key if the old
> one is blocked. A real generation change starts the 30 to 60 seconds
> again; setting the same value does not.
>=20
> A recall that nfsd starts on its own, without a VFS break, records the
> key kept in nfs4_file, which is still the one from before a generation
> change, so a request under the new generation can miss it. The previous
> knfsd_fh key contained i_generation as well and had the same boundary.
> When a delegation is removed after a VFS break, lease_modify() records
> the key kept in its file_lease, which follows the generation.
>=20
> Patch 9 enlarges each filter from 256 to 1024 bits to reduce false
> positives with both callers adding entries. Patch 10 gives each
> superblock its own filters; they are allocated the first time a
> delegation is requested on the superblock or nfsd hashes an nfs4_file
> for one of its files, and nfsd holds a reference to them for its recall
> callback. The filters remain approximate, and the users of one
> filesystem can still fill its filters with repeated recalls.
>=20
> Nothing is marked for stable: the fix needs patch 1, which is larger
> than the stable rules allow. A backport would need patches 1 to 4 and
> 6 to 8.
>=20
> The delegation tests in xfstests (src/locktest.c, generic/786 and
> generic/787) set a delegation again on the same inode right after a
> recall and fail with this. I will send a change for locktest that gives
> each of those tests a new file and retries F_SETDELEG for a while when
> it gets EAGAIN, since an unrelated inode can now hit the filter too.
>=20
> The series is based on nfsd-testing, because "NFSD: Report
> WND4_CONTENTION for a recently recalled file" changes the line that
> patches 1 and 5 touch in __alloc_init_deleg(). On mainline, only that
> line of context differs.
>=20
> Hungyu Lin (10):
>   filelock: move nfsd's delegation bloom filters into file locking
>   filelock: age delegation bloom filters by elapsed time
>   filelock: block new delegations after a recalled one is removed
>   filelock: reject changes to delegations pending unlock
>   filelock: trace delegation grants blocked by the bloom filter
>   filelock: add inode_set_generation() helper
>   ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
>   ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
>   filelock: enlarge the shared delegation bloom filters
>   filelock: keep the delegation bloom filters per superblock
>=20
>  fs/Kconfig                      |   1 +
>  fs/ext2/ioctl.c                 |   3 +-
>  fs/ext4/ioctl.c                 |   3 +-
>  fs/locks.c                      | 267 ++++++++++++++++++++++++++++++++
>  fs/nfsd/nfs4state.c             |  98 ++----------
>  fs/nfsd/state.h                 |   2 +
>  fs/super.c                      |   2 +
>  include/linux/filelock.h        |  41 +++++
>  include/linux/fs/super_types.h  |   4 +
>  include/trace/events/filelock.h |  20 +++
>  10 files changed, 357 insertions(+), 84 deletions(-)
>=20
>=20
> base-commit: b333863075709f5f14764c4cbd580a6873f74619

Thanks for doing this. The basic approach looks good to me. Sashiko
pointed out a few problems that you should look at. Here is the
evaluation from my clanker:

-------------------------8<--------------------------

I went through the Sashiko reviews of v6 against the series. Most of
the findings don't hold up, but a few are worth acting on in v7.

Patches 1 and 10, OPEN path cost: nfsd4_process_open2() calls
nfsd4_file_hash_insert() without a lookup first. Every OPEN now runs
exportfs_encode_fid() and jhash2(), even when the nfs4_file already
exists. After patch 10, every OPEN also takes and drops a reference
on the per-superblock filters, and parallel OPENs of unrelated files
on one superblock bounce the cacheline holding that refcount. The
same work happens on filesystems without ->setlease, such as CephFS,
where NFSD can never grant a delegation.

I'd prefer that NFSD compute fi_deleg_hash and take the filter
reference the first time it tries to grant a delegation on the file.
The grant path can sleep. nfsd4_cb_recall_prepare() only runs once a
delegation exists, so the key is always set by the time the callback
needs it.

Patch 1, uninitialized fh[] in delegation_hash(): for CephFS .snap
directories, ceph_encode_snapfh() copies sfh->ino into
sfh->parent_ino before it assigns sfh->ino. CephFS does not support
leases, so the unstable key does no harm. GET_DIR_DELEGATION still
reaches the encoder before vfs_setlease() fails, though, and KMSAN
will flag the read. Please zero-initialize fh[], as
do_sys_name_to_handle() and NFSD's fh_init() already do for their
buffers. A separate CephFS patch that assigns sfh->ino first would
also be welcome.

Patches 6-8, filling the filter through SETVERSION: once an inode's
key is blocked, each FS_IOC_SETVERSION with a new generation adds the
next key to the filter. A file owner on ext2, or on ext4 without
metadata_csum, can fill the superblock's filter with on the order of
a thousand ioctls on one file. The cover letter already accepts that
users of a filesystem can fill its filters with recalls. SETVERSION
is a cheaper way to reach the same state. Please at least describe
the SETVERSION case in the cover letter. If you see a simple way to
bound the carry-over, even better.

Patch 10 nit: struct blocked_delegations *bd breaks reverse Christmas
tree order in nfsd4_file_hash_insert().

The remaining findings can be dropped:

- Moving delegation_hash() ahead of inode_trylock() in
  generic_add_lease(). Please don't. Holding i_rwsem from the hash
  computation through the insertion keeps inode_set_generation() from
  leaving a new lease with the old key.

- Renaming the tracepoint to filelock_deleg_blocked. No event in
  include/trace/events/filelock.h carries a filelock_ prefix.

- The data race on i_generation. fh_compose() and name_to_handle_at()
  already read i_generation through the same encoders without
  i_rwsem.

- swap_inode_boot_loader(). EXT4_IOC_SWAP_BOOT requires
  CAP_SYS_ADMIN and picks a random generation, so the ioctl is not a
  way around the filter.

- Downgrade followed by re-upgrade. do_dentry_open() raises
  i_readcount before it calls break_lease(), so lm_open_conflict()
  refuses the upgrade while a local reader waits. Only NFSD's
  non-blocking break is exposed, and a lease holder can already make
  an NFS client retry on NFS4ERR_DELAY indefinitely without this
  series.

- Stale fi_deleg_hash after a direct recall. Your cover letter
  already describes the stale key, and a direct recall has no VFS
  waiter to hang.

- block_delegations() running twice for an NFSD recall. Setting the
  same bits again changes nothing, and the cost is one extra spinlock
  per recall.

- F_SETDELEG filling the filters. Patch 3 and the cover letter
  already document it.

Thanks,
--=20
Jeff Layton <jlayton@kernel.org>
