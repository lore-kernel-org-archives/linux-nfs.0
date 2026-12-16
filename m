Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433663;
	b=UkmbAJs3k1Iw+eRcWZ51EyyFbrhltAGkZtxAzl5sVTz2k9+9XZqA2CKEQMEgOjxDrQLk
	 Nsqjt0D/xjl0N4gMk4jMHxCnYDFi7mFs8HligVASh8zqA7eiDZ4k2fFiLp4H82chBM/pz
	 jBKWDaOrOazzcEMP63Fk860KfHwbB3Me7l3bw3Sxfr0i0B4c+qxQ34j3cjhTonzDTU0g9
	 +vOA8weg+RhlRnZLA032sMEnDcwZoC01rhmmCV63m8im9J9CNRS5gI37C5asvm1yhBOM4
	 6mntt9T4+r9+gvogAKQNxF+lyPVuth/5lk1Cy2fouL0PG3zUUWO+P14ZtiGuI7/PZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tH5AVIazaoYTqt7McwusB5X1aBkVBu7Uz1Hd5zza8Ak=;
	b=da/9GXWJXZf3FMMtgMY/1SHnxosy4VlwDINPvvYYUEX5tYK1r9P7SCL30MaBnL20F4bh
	 +zFavhgVgP/p36KrmUwKJ/8riGECPa4/UZ0lKK9cS6mFl67m42X88BA5YjijNdKJwsUL0
	 9JxpO0kPNz7YFjgcW/7zl3H80hfZT4ygfTrg8k2jujNAfa2paJY69e9IjnwQSmaE1dYPW
	 WWtkixNlVCD9ROGiujWPW7GDFpHwNbYdTKmbvggwhUwJlEyJwzup5x+21BTzKsN6JO34g
	 8skcUhiDOiWnpoocXT0MlALUCpsSBGs/zwjfdw5kBkjgl0VAOXvsspDts6+slDDgLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IO5yCh/s";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF79F606A320
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF79F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO5yCh/s
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1384567eec.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433661; x=1798038461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tH5AVIazaoYTqt7McwusB5X1aBkVBu7Uz1Hd5zza8Ak=;
        b=IO5yCh/sZ63cCo4KBGkUcWm7eErHQMu0vZaYKHdxNev22PHmL55gU4LaetP1JNg410
         JqfBGgKhck/grArgbjjcsZ4S2TFQRYFohzBbR53fjfx4ut8U/KYVaEG0DIfmAJ/U5RWr
         v7OxR0dkdxnoDBesjAWasElUfKS1PiZh/ehs2q+HLSjntR9bAsDcr0hr/X4rb+JSLLUV
         uqZmnLVJx/40eGraekAQyfVsqAnPnfacGEfhU/0Mm4IRx2xiA37ViFGoj2Er13Z8poe8
         +VPtrtgGcjdLxD0kk5Dlur23dAu5z6OWzcsma+lBl2ms13/jcmrukzXyjgy5AelT1ROc
         1ewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433661; x=1798038461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tH5AVIazaoYTqt7McwusB5X1aBkVBu7Uz1Hd5zza8Ak=;
        b=QGQ2gmuaNSu3uMLtvKdyS+5MLNCaDYWi0p3EgZoeJmUgU0fx9yy0qVC9a3P7j6ABF5
         b+FhzEugBH5wZcVG9T+wDKngnZtsHLIoQBBKvBvRVnsorEbBc6AmLRmENaAX+LZW3XeE
         5g48rO5qhTisYtPuEQ1yj27MIgM+rQRa4BvJqOfgK/BmyweruyRWl/nybNfNZFAnltGe
         9ZPEyPI3k9ysZsw9LQdG+B+Jx3JeZHjbHAw0USGapBqZzSBD3ibSrrMzNm5zVpeRYptQ
         sq1q1wcNA2ugR8dS4cWpN8FroU8X11N4okjMaKk7egNwV8hxYRuvj9804JUqS7fBL/rS
         Hv8g==
X-Forwarded-Encrypted: i=1; AL+hErHPz1zg91LwZH5rYNUjfAsQxfE7FFxOz+NEkQwujGFgEJlrU2oLJ3+2R0XM/rNV/8nKJNnH9vU2K78=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XotzT5zPAtLGDo3FYydh86JXk6cj+UteHTtjyBZjO+B4itgI
	e0Kl/yvdgER48dDE/EYr8pHalV3RJ6rrdgTcbDJRgnoWhur2dGO+SwPM
X-Gm-Gg: AZFdTZdYPVQMoBnOsaEl12l7maZYK3WdI/T7He5nJikjaxdPDC6SMmSqQQy9n0jSb0b
	Lk/+0Ip8sDuF8um3EIxaqQxHc7uaGRT1WJUWnVyYiLc6tgcHZXnYoHTtVU4YPjrg4pywErXJZ2B
	vp1rvz9dO4pQNT9yGA6wrVK/KMQg9NEWsHZmYZatsbKSSb/kzf2p2zn9e3VZX0g57A1JeCa1bAB
	6BkuLRwGhgtzg4rfo42PLMrRUyx6RAIj/dWSC7eM+8xihyqvl2HRuoYCpcZTdbo//XN16VXsrcs
	cjmrd6utPm7Y5R1tTkd0N+B3Cg2q2HXJv6J+QajyyJaDegA+TAG5JjFAwZ890Co8V6nyEFZshiH
	C/v+Yg7lsDBOcjLr7vAazebUzwv4XVoqAfqP3uY8gLFgmCt6O2TWW62Y3mD6os3L/nriS1wus4j
	RfC2GDADzkQljvmSDjn+XagldpmpYzT4n9GrykIOFooxzpLAcRf/9O7gt1Qp/rcBu9Jgd4EKMIJ
	0RC2nFHZU2qknmTGSlNlFxHDBoxX0ggkX9+EQ2qBnimqfrdS1F/Bbzb4hZHRF0AH7buB1rbLQip
	nl7PCgMTaeX6PfgWgDF+AYUlq/ftxwxD/lX+6iYkWNmf2oeDiJzhn6JqIGzkyhxZROHQSoxfEIn
	CVs+alpJs+CnV/JWk+wGTsmKRjwrHyilbDcaWsCbDjAasuHAp7vDhR3UlcoM=
X-Received: by 2002:a05:7300:430d:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a57696ad2mr3412880eec.17.1797433660857;
        Wed, 16 Dec 2026 07:07:40 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:40 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 00/10] filelock: share nfsd's delegation recall filter
Date: Wed, 16 Dec 2026 15:07:20 +0000
Message-ID: <20261216150730.96063-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it. nfsd already keeps
recently recalled delegations in a bloom filter, but that filter is
private to nfsd.

Move nfsd's filter to fs/locks.c and use it for both nfsd and
F_SETDELEG, with one pair of filters per superblock. When a delegation
being broken is removed, record its key; refuse a new delegation while
its key is in the filter. Refuse changes to an existing delegation once
an unlock is pending. The record and lookup for the local lease path
are serialized by the inode's flc_lock.

Changes in v6:
- key the filters on a hash of the filehandle that exportfs_encode_fid()
  returns, and of the inode number and i_generation only if it returns
  none, so files in btrfs snapshots no longer share a key (Tianyi, Jeff)
- compute the key only where sleeping is allowed and keep the hash in
  nfs4_file and in a new file_lease field, fl_deleg_hash (Jeff)
- FILE_LOCKING selects EXPORTFS
- keep the filters per superblock, so that filling them on one
  filesystem no longer refuses delegations on the others (Jeff)
- inode_set_generation() also gives the delegations on the inode the new
  key, and carries a blocked key over when the inode has no lock context
- check the filter after leases_enable, so F_SETDELEG still fails with
  -EINVAL when leases are disabled
- say in patch 3 that F_SETDELEG now fails with -EAGAIN for 30 to 60
  seconds after a recall
- delegation_blocked() takes the key along with the inode
- Link to v5: https://lore.kernel.org/r/20261215081231.96219-1-dennylin0707@gmail.com

Changes in v5:
- move nfsd's bloom filter into fs/locks.c and share it with
  F_SETDELEG (Jeff)
- drop the lease manager of its own for F_SETDELEG and check the
  filter in generic_add_lease() for every delegation (Jeff)
- use an inode-based key for both callers and carry a blocked key across
  ext2/ext4 SETVERSION changes
- age the filters by elapsed time
- refuse changes to a delegation pending unlock
- move the refusal trace into the shared lookup so nfsd refusals are
  counted too
- make the shared filters 1024 bits; nfsd's were 256
- no Cc: stable any more, see below
- new subject, was "filelock: don't hand out a delegation that was just
  recalled"
- Link to v4: https://lore.kernel.org/r/20261210234108.29596-1-dennylin0707@gmail.com

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

nfsd's key changes from a hash of its knfsd_fh to a hash of the
filehandle that exportfs_encode_fid() returns for the inode. That one
depends neither on the export nor on the parent directory, so nfsd and
F_SETDELEG get the same key for an inode, and the knfsd filehandles of
one inode share it. Like the knfsd_fh, it tells files in btrfs snapshots
apart. Encoding may sleep, so nfsd computes the key before taking
inode->i_lock and generic_add_lease() before taking flc_lock.

The key is only as precise as the filesystem's filehandle. Filesystems
without export operations, such as cifs and exfat, and handles larger
than MAX_HANDLE_SZ get the inode number and i_generation, as in v5. A
filesystem that fails to encode a handle only some of the time, as
overlayfs can when an allocation fails, gives that inode two keys, and
a request under the other key is not refused, as before this series.

The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
on ext4 without metadata_csum, and the filehandle contains it. The
SETVERSION paths go through inode_set_generation(), which gives the
delegations on the inode the new key and records the new key if the old
one is blocked. A real generation change starts the 30 to 60 seconds
again; setting the same value does not.

A recall that nfsd starts on its own, without a VFS break, records the
key kept in nfs4_file, which is still the one from before a generation
change, so a request under the new generation can miss it. The previous
knfsd_fh key contained i_generation as well and had the same boundary.
When a delegation is removed after a VFS break, lease_modify() records
the key kept in its file_lease, which follows the generation.

Patch 9 enlarges each filter from 256 to 1024 bits to reduce false
positives with both callers adding entries. Patch 10 gives each
superblock its own filters; they are allocated the first time a
delegation is requested on the superblock or nfsd hashes an nfs4_file
for one of its files, and nfsd holds a reference to them for its recall
callback. The filters remain approximate, and the users of one
filesystem can still fill its filters with repeated recalls.

Nothing is marked for stable: the fix needs patch 1, which is larger
than the stable rules allow. A backport would need patches 1 to 4 and
6 to 8.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file and retries F_SETDELEG for a while when
it gets EAGAIN, since an unrelated inode can now hit the filter too.

The series is based on nfsd-testing, because "NFSD: Report
WND4_CONTENTION for a recently recalled file" changes the line that
patches 1 and 5 touch in __alloc_init_deleg(). On mainline, only that
line of context differs.

Hungyu Lin (10):
  filelock: move nfsd's delegation bloom filters into file locking
  filelock: age delegation bloom filters by elapsed time
  filelock: block new delegations after a recalled one is removed
  filelock: reject changes to delegations pending unlock
  filelock: trace delegation grants blocked by the bloom filter
  filelock: add inode_set_generation() helper
  ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
  ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
  filelock: enlarge the shared delegation bloom filters
  filelock: keep the delegation bloom filters per superblock

 fs/Kconfig                      |   1 +
 fs/ext2/ioctl.c                 |   3 +-
 fs/ext4/ioctl.c                 |   3 +-
 fs/locks.c                      | 267 ++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c             |  98 ++----------
 fs/nfsd/state.h                 |   2 +
 fs/super.c                      |   2 +
 include/linux/filelock.h        |  41 +++++
 include/linux/fs/super_types.h  |   4 +
 include/trace/events/filelock.h |  20 +++
 10 files changed, 357 insertions(+), 84 deletions(-)


base-commit: b333863075709f5f14764c4cbd580a6873f74619
-- 
2.43.0

