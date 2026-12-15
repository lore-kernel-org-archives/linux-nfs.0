Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322366;
	b=Uv7D7Jd4zm2okyE+z6g4ZZDgauRXXaLEhUTZMgw5dbscrYUJXFkogUWH/5fNb1F0fpNi
	 7Vs5YbDLc6rtI0qbQpSwkWztm3PToKGI7DVtaJ4tTSvpnxx1hTLJV27gp/KAD/ncipOV/
	 jwsAHw2eFHZrqf7oslH8wNQuyhVUfF1w/Fu5JR16VjqeqBMuokcLaH/gKfnJEe//UYgmk
	 w1AXOEUOxPNGYou2MwXuU91D3u9K3R5sOw7HD83bLLSpv/7GT6rEJDd0arwGoPGPy5Pe6
	 ISapxRzmPuL9Lr1E9wOmR9VUrQfCa0n85FPWQCx86NHJ1U8pwfBVpy5OP8bo7mvwpgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
	b=w69OKlQZTZUa86uqNkY/XrZE5FBQJWWDoi36HIyn/R//KRZq9ly3y2hS+uYXp8ytWL2g
	 AmIeQGoUmDfFNq5CRw6BxSLdmzQx8aHva+u8sJudyH3eOxSvV3ToNHeKACPdXDkU+R8Mk
	 Y0KF1DHymAnyhLHtw93w8j0oOr76lzjolaXYs9+7xnhB4oMCN7hmQxNFJqNFw55e+1fqR
	 yz25R08fAQS+Ld88vg8qGCrmWakAJNcSSr3EAvHwTRR+ZCiSLUqZx2Ay+hvJp/00kebLU
	 ahtp+7avWuJtZIfrBI4VyD9yYXi+8iDZ98LdcfHmYOTqtzEmnQbGYKUn9xoVvNSrjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoOo3z2g;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293C8606A33E
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293C8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoOo3z2g
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso503367eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322365; x=1797927165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
        b=AoOo3z2g8k6K9XMrieidZQE88vEp6vulWjbDAaw2f0CNQafBO7cjQLsajpXVaZQx/E
         YWqEaHL6Y1MzE1UxHoLIpT7thjgFY1VJkGA2ZdAcodGZ7L8Dp25MsZGsBPSCf4T9wYvA
         0qu3HJcFeCmaIJniL6arbm/LkDVaIbGnl5R11V79UYgVEv5O/kBp6T3EGSPyJGqWDIC1
         Wn+4feRBfex6QYN2yn0RyNni9quf/7g4w7i55vKfKMJW4ynoHlJuXGgWVmDxMEN3ergb
         NtVBz/Y+U7NVckALIVvkLZ/H11VCgMMcQefQ2zKPG3EYxYulmKS6F7dnHOw+b87TNojA
         UEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322365; x=1797927165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
        b=q9d1J6iwOODkc6LNCiXznRCmLV3xfjtETur9yhimSWZ0TQF1X4PwExQ+NImgeH751C
         Mxwnh3XSLFo9gomdj3XNRjeljHHLZRP626+jkAQ4uIWIPtZwrl0XpZnH5nx0Qako8wPX
         j6xwbRO4ZpeNFJbn7uAwUKM1iC6Gj3UxLoUEgoNR2IMhk+tKlngbDUcP33l/SMjijStQ
         GedImsOYWJXwxeGxZSDlJgxBgA+ESNGqC3quFQ6gy7mc89WE/UHqx+rEQm9dlL9iR7n8
         q8khskSlrSkPA0dQVixXbaoT0HjvwbWWQD9z4rE8Ykr9g+P/IKfDjf/YTQPnRbOfM9f2
         lvyQ==
X-Forwarded-Encrypted: i=1; AL+hErHXfZM8kq1jqKurqowAkHGLZ+w6n02ir5Ox3XZwFZXUACDyMrdyXNeZeO6RVuXgkTN9tDXz3x4FhRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqP6vYS0m5E8M8pbxLM6F1ObYc/YS1dCCGKZ7A7rEULiJ5gVxZ
	9Ya1Pd0UwnV6B2Mvf2pM24ujaFPje6dxb3s7y9DQ9Uv6Fk+FtcMIffBN
X-Gm-Gg: AZFdTZdGK7G0bCOo34hh5kLcMeM5GNu1W24OCFO/exVI3GVZilECfjiHCKlORMmMcYL
	zA63wUGO1lXRSv2fmpiuRDZYRO++N9zRqotvRBxwFGuMgZoSUeiUFj6kN5Vgy+ukGIaCUUxf3q3
	+pmF8vEotID8iJ9JTJFTMQa43nK4rnRn+QAesYxQpc4JDOsiYTsYGMNO0jnQ+9UdBjaUj9ofo9d
	0c/M4MmQLht4P1nDpglP1FYTHEWPCqZ2SRkMFTLHO9yeOVg4kFUbyunmG8mT78sxvUiFVN0LNAc
	n9eFb/MdIVvGY7a0QuqhpimbZ0bQ9QMTPcb+SdxhrvxljlE3uUxV1eCOI0YVx9rF1wSGdnke7wQ
	25F11TmNV2BaY7Fq4ETJZE1fRCHQiB4WSZfYlB2LuBxRrrYD797ED+V7MvEf2qR2JspqUjdw8Bz
	6fsjulPg5xZhimAszFSqvbd9WbE5pja+g4hHJrWJxERcIkG90p8xyRcDNjLuFneOG8uL7xKxxdb
	y8NyC5lAznorK+xzFOO/o8EN2wOS/L659UOW2O/IG7bG6CqyPHSF+ayItqVva9n27bhE1THSlB/
	xARKoZdLyTJ7PJHw2FjGfSMWWNXlX+qlzjJN4ZRgnEhhEfA/MdJQ+2fIJASw3cGtTU6VfFnhDEV
	/KbUuEz7tObxKmbmLfB6fgHdjpL2tePFLDnajk/Ypq7mNVpEWdJ1vwJGXnJo=
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389fc93c403mr12354899eec.16.1797322365104;
        Tue, 15 Dec 2026 00:12:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:44 -0800 (PST)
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
Subject: [PATCH v5 0/9] filelock: share nfsd's delegation recall filter
Date: Tue, 15 Dec 2026 08:12:22 +0000
Message-ID: <20261215081231.96219-1-dennylin0707@gmail.com>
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
F_SETDELEG. When a delegation being broken is removed, record its key;
refuse a new delegation while the inode is in the filter. Refuse changes
to an existing delegation once an unlock is pending. The record and
lookup for the local lease path are serialized by the inode's flc_lock.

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

This changes nfsd's key from its filehandle to a hash of s_dev, the full
inode number and i_generation. Jeff suggested filehandles for a shared
filter, and in v4 I said I would use them, but filesystem encode_fh
methods may sleep. The filelock call sites hold flc_lock, and
nfsd4_file_hash_insert() holds inode->i_lock, so this version uses the
inode key available there.

The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
on ext4 without metadata_csum. If the old key is blocked, the SETVERSION
paths record the new key under flc_lock. A real generation change
starts the 30 to 60 seconds again; setting the same value does not.

A recall that nfsd starts on its own, without a VFS break, records
only the hash cached in nfs4_file, so after a generation change a
request under the new generation can miss it. On ext2 and ext4 the
previous filehandle key also contained i_generation and had the same
boundary. A VFS break sets FL_UNLOCK_PENDING, so the live key is
recorded when the delegation is removed.

The last patch enlarges each filter from 256 to 1024 bits to reduce
false positives with both callers adding entries. The filter remains
approximate and can still be filled by repeated recalls.

Nothing is marked for stable: the fix needs patch 1, which is larger
than the stable rules allow. A backport would need patches 1 to 4 and
6 to 8.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file and retries F_SETDELEG for a while when
it gets EAGAIN, since an unrelated inode can now hit the filter too.

The series is based on nfsd-testing, because "NFSD: Report
WND4_CONTENTION for a recently recalled file" changes the line patch 1
touches in __alloc_init_deleg(). On mainline, only that line of context
differs.

Hungyu Lin (9):
  filelock: move nfsd's delegation bloom filters into file locking
  filelock: age delegation bloom filters by elapsed time
  filelock: block new delegations after a recalled one is removed
  filelock: reject changes to delegations pending unlock
  filelock: trace delegation grants blocked by the bloom filter
  filelock: add inode_set_generation() helper
  ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
  ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
  filelock: enlarge the shared delegation bloom filters

 fs/ext2/ioctl.c                 |   3 +-
 fs/ext4/ioctl.c                 |   3 +-
 fs/locks.c                      | 167 ++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c             |  83 +---------------
 fs/nfsd/state.h                 |   1 +
 include/linux/filelock.h        |  23 +++++
 include/trace/events/filelock.h |  20 ++++
 7 files changed, 218 insertions(+), 82 deletions(-)


base-commit: b333863075709f5f14764c4cbd580a6873f74619
-- 
2.43.0

