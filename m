Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852454;
	b=DIMuT89ugOgtZYOzRdP6KlWfqA8Opq3gxiU2h/pN+amYl6sREqek8g1kZhmdxb/S/V7i
	 0szz3vDCroZqGsSIc2x2y3pHtCibZXDvGgomux9dbXNZGCX4PX3UENPP3YpNOi9IELzST
	 jrEUwKkcjvr6mNkWT8JUDNA3Dfk+sxIgFEYyowG68OCjAy+r6cPnzjzjzxval1NJ1JTuF
	 9d/RmgZgcWUvMdDYBFBZiwkLAL4MIMVtoj2Tc6qbfN6bDfvMqOu0kUigl+C2wAt9RAteO
	 TNyIda2zTZj1LyJRKKQ0BSZKk5vdubhGQ5+XgK5wMZly8Heep8DZiY6PvPMVYovMcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852454;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xDwWe46BS8OroRD6bViLqiJ4VhdC1Mw9QshElllzN2s=;
	b=0b/I9ini3ucJzmuP3KIkmfPed+D8me//U7rBfLaq51zA2bec9CQXeKQsjwlUc2JI+q4M
	 szMg9chKzZZduhXUPslDQ43ZeRdhWFAOWU4zQ3cEn6tneP6W5XbJosAiZKulmQQD+wF6E
	 v+GAgrdzoolUwe+6ZO7kUMgSC5VlscBXVieofwmZodLHIHpVSnwvlpjZFfw8FNp8NBXea
	 5kJEXZPFQgBJQ+jzT63b3cRHIqsL3KvlsIXLlFgbXPcr8MTVVnl8i3Papxw8vEcqrc0nz
	 73n9FxTIbgZBrzICO6tNN1+MN7iHV3sUgLavFnCU/j0UtB7jhyPmfcTWFS/9+WF6azg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=jezP904g;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9477C606A332;
	Mon, 21 Dec 2026 11:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9477C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=jezP904g
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id BC60DC9344; Mon, 21 Dec 2026 20:27:32 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797852452;
	bh=Wtf0Gwen/SNYBi4HNcmqoaJj6em0QtyAFCe60HpylGU=;
	h=From:To:Cc:Subject:Date:From;
	b=jezP904gb/8G6b0o/QpZ9tVzrDoBDDaOO/A1mz5mmeP1ER5AedLxtLpxQ1YRa9Jp/
	 1s5GYKpzSsxA9ocImCNRT/ZgpRBQ3cPi1OdigFal+/tvYjlGwYGrsrIB5m6g08S0AF
	 A0W99KcXfLkectFBLTdF46O7z5EUyMfYcSfkDoMuNqA/M0d793xqlEfb3iJ/jpYPrh
	 HHMIurxWTM2AYPTcW+5hDGy5makSshT2HnziT4mjQKUhTcSbwkpxJ+JD4lktdeKHGe
	 JccOHn4CwywSFXpl1zad7InRaeiQgey40LMeOk1lM4AR4c4YerQIW/zuV94tYvQ73v
	 5piISXAfRHBNQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: linux-nfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	zakinko@snowrabbit.org,
	cel@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	trondmy@kernel.org,
	anna@kernel.org,
	agruenba@redhat.com,
	bfields@fieldses.org,
	hch@lst.de,
	snitzer@kernel.org
Subject: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Date: Mon, 21 Dec 2026 20:27:29 +0900
Message-ID: <20261221112732.23296-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

This version fixes what sashiko found in v1. The question Chuck raised
is still open: Mike Snitzer's series did something similar in February,
and Christoph NAK'd it. I replied on the v1 thread with how this series
differs, and I would still be glad to hear whether it is the wrong
direction. I am sending the fixes now so that the code under discussion
is not the version with known bugs in it.

To Jeff's question about the use case: the case I measured is a
re-exported NFSv4.2 mount, where both ends speak NFSv4 ACLs and the ACL
attribute comes back as unsupported. Mike Owen wrote on the v1 thread
that he would like to see that work. A filesystem holding NFSv4 ACLs,
such as ZFS, would use the same operations.

NFSv4 ACLs already exist in the kernel: an NFSv4 client mount has them,
and nfsd speaks them on the wire. nfsd only knows POSIX ACLs, so it
translates every NFSv4 ACL it receives into one and back again, and a
filesystem that holds NFSv4 ACLs has no route to nfsd at all. Patch 1
adds ->get_nfs4_acl and ->set_nfs4_acl, in the shape ->get_acl and
->set_acl took for POSIX ACLs. Patch 2 implements them in the NFS
client. Patch 3 has nfsd pass the ACL through where the filesystem has
these operations, report ACL_MODEL_NFS4, and serve the NFSv4.1 dacl and
sacl attributes. There is no new permission check and no on-disk format.

Changes in v2, from sashiko's review:

- The NFS client no longer puts an ACL that nfsd read into the
  per-inode cache, where getxattr(2) would hand it to any local user.
- nfsd4_decode_acl() limits the ACE count so that the decoded ACL
  cannot exceed what kmalloc can give; a client could trigger the
  WARN in v1.
- ->set_nfs4_acl encodes names itself, so NFS4ERR_BADOWNER under
  AUTH_SYS takes the retry that turns the idmapper back on, unless the
  ACL carries a name kept as a string.
- A re-exported inode without the operations returns -EOPNOTSUPP rather
  than -ENODATA.
- kvmalloc/kvfree for the ACL; bad inodes get -EIO; ids that do not map
  into the filesystem's user namespace are refused;
  vfs_set_nfs4_acl_locked() breaks delegations; trailing or truncated
  XDR is refused; the build with CONFIG_NFS_V4=n is fixed.
- VERIFY and NVERIFY accept acl with dacl or sacl; aclsupport,
  supported_attrs and acl_trueform follow the superblock, and a symlink
  no longer gets an ACL made from its mode.

The series applies to nfsd-testing 9eeac3cd2d0f, which now carries the
umask patches. With it, the re-export cases read and set ACLs, pynfs
fails only LOCK24, as it did without the series on the previous base,
and three new tests for the cache, the ACE count and the BADOWNER retry
fail on v1 and pass here.

v1: <20261217113808.16536-1-zakinko@snowrabbit.org>


Showta Ishizaki (3):
  fs: add inode operations for NFSv4 ACLs
  NFSv4: implement the NFSv4 ACL inode operations
  nfsd: pass NFSv4 ACLs through on filesystems that have them

 Documentation/filesystems/locking.rst |   2 +
 Documentation/filesystems/vfs.rst     |  17 ++
 fs/nfs/nfs4proc.c                     | 273 +++++++++++++++++++++++++-
 fs/nfs/super.c                        |   7 +
 fs/nfsd/acl.h                         |  32 ++-
 fs/nfsd/attr4.h                       |   5 +-
 fs/nfsd/nfs4acl.c                     |  66 ++++++-
 fs/nfsd/nfs4proc.c                    |  47 ++++-
 fs/nfsd/nfs4xdr.c                     | 163 +++++++++++++--
 fs/nfsd/vfs.c                         |  16 ++
 fs/nfsd/vfs.h                         |   8 +-
 fs/nfsd/xdr4.h                        |   6 +
 fs/xattr.c                            | 125 ++++++++++++
 include/linux/fs.h                    |  17 ++
 include/linux/fs/super_types.h        |   2 +
 include/linux/nfs4.h                  |  24 +--
 include/linux/nfs4_acl.h              |  53 +++++
 include/linux/nfs_xdr.h               |   7 -
 include/linux/xattr.h                 |  14 ++
 19 files changed, 815 insertions(+), 69 deletions(-)
 create mode 100644 include/linux/nfs4_acl.h


base-commit: 9eeac3cd2d0fb992dad333f5d4d1fc683c807ef1
-- 
2.54.0 (Apple Git-157)

