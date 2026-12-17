Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507491;
	b=mD8ik60DIAVk9NDmENn+jIscSE/xyroWTp1vxUs8M4yI55bacWNePQ55OUmtuIZCkmJs
	 e7mW966GcCyZ0zx5WV6VABUjUL9vcMYxp3uJwbNO3IZhDXN63GXd0I8rds9UCaetYwZ32
	 wR0SmLk+++f6Zpz95kZtG79BDgVVjmp5No1pRMbPBfXJrhTV0G8p6BERtAvIrVNY7dOHI
	 KxVyYCVR6uORidesrI+FK2TltHNEKUUXQILsfIF8z1JO7XxPQxRUoG1BOkYzFw5tSZy0O
	 xeGfh5TyiRoZkzNzFPc5XJpd0s5SVvKzOXpqtxzbO9PD/mwxvSTg2T45TNXLP9MlD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507491;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/hsMq/TuYxC8tFK1Blg320jZKbwC65TSYZglukh5Lw=;
	b=r+WDxRbdhJcC3DwNJoxqgEzj5ym0mNnYDjIa2SSTHAVSVcD2CfFT1p++XG/q3wlWEKnq
	 TUYZ9N6XHWcQvuOrfERb0zqXkwIr/qmo9hVgj+KDIReKDGOzGNXVPO4SKaWbXuO2uv+Lu
	 zt+wWhBbmYqRdrR7j/qJauQVCKYL/v36Ye2hKhNL70uVVCdwDvkakzqKco+OFfphuNjJH
	 mw1YyOr1Ut7R+UHiy6ak0zQQy41jGXYY+2AjuuBsZXcSbWRYTBbSw0C7G+aM5dduwJdUA
	 FkghnfzhrComaxELHc4o6sQKXn3oTCaLTyxnR5ESSdR9XE9/kMQ75iyr3XEBfLf6neQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7A33606A31D;
	Thu, 17 Dec 2026 11:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C9533C9357; Thu, 17 Dec 2026 20:38:08 +0900 (JST)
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
	bfields@fieldses.org
Subject: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
Date: Thu, 17 Dec 2026 20:38:05 +0900
Message-ID: <20261217113808.16536-1-zakinko@snowrabbit.org>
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

This is not a new ACL model. NFSv4 ACLs already exist in the kernel: an
NFSv4 client mount has them, and nfsd speaks them on the wire. What is
missing is a way for the two to meet. nfsd only knows POSIX ACLs, so it
translates every NFSv4 ACL it receives into one and back again, and a
filesystem that holds NFSv4 ACLs has no route to nfsd at all. The only
interface is the system.nfs4_acl xattr, whose value is protocol XDR.

The obvious comparison is Andreas Gruenbacher's richacl series, last
posted as v28 in February 2017. It added a new ACL model to the VFS,
with its own permission check, stored by local filesystems. Christoph
Hellwig questioned having that model at all, with both ALLOW and DENY
entries, and asked that the filesystem interface follow ->get_acl and
->set_acl rather than have filesystems parse the xattr format. This
series adds no permission check and no on-disk format. It only gives
ACLs that already exist in NFSv4 form a way from the filesystem that
holds them to nfsd, and the operations follow ->get_acl and ->set_acl.

draft-ietf-nfsv4-posix-acls already lets a server say which form an ACL
truly has, ACL_MODEL_POSIX_DRAFT or ACL_MODEL_NFS4. nfsd can only ever
answer the first.

The case that shows it today is a re-exported NFSv4.2 mount. Both ends
speak NFSv4 ACLs, yet the ACL attribute comes back as unsupported.
Before 5aa8fd9cea2e it came back as an ACL made from the mode, without
the entries set on the server underneath.

Patch 1 adds ->get_nfs4_acl and ->set_nfs4_acl, in the shape ->get_acl
and ->set_acl took for POSIX ACLs, with struct nfs4_acl in a header of
its own. On an idmapped mount the ids in the ACL are mapped the way
->get_acl and ->set_acl map them, so an ACE naming a uid shows the same
id that stat shows for a file owned by it. Patch 2 implements them in
the NFS client. Patch 3 has nfsd pass the ACL through where the
filesystem has these operations, report ACL_MODEL_NFS4, and serve the
NFSv4.1 dacl and sacl attributes.

I measured a table of v3, v4.0, v4.1 and v4.2, direct and re-exported,
over tmpfs with POSIX ACLs and over overlayfs. Without the series, an
ACL can be neither read nor set when an NFSv4.1 or NFSv4.2 mount is
re-exported over NFSv4.2, even when the filesystem underneath has POSIX
ACLs. With it, both work, and every other cell is the same as before.
pynfs gave the same results with and without the series.

Two further steps are kept apart so that this one can be judged on its
own: presenting system.nfs4_acl from these operations, so that
nfs4-acl-tools works on a local filesystem, and letting ACE4_WRITE_ACL
and ACE4_WRITE_OWNER grant chmod and chown. I have also been trying
ksmbd on top of the operations, to store a Windows DACL without going
through POSIX ACLs; that is at an early stage.

The series applies to nfsd-testing 959f772d0364 on top of the three umask
patches sent separately.

Showta Ishizaki (3):
  fs: add inode operations for NFSv4 ACLs
  NFSv4: implement the NFSv4 ACL inode operations
  nfsd: pass NFSv4 ACLs through on filesystems that have them

 Documentation/filesystems/locking.rst |   2 +
 Documentation/filesystems/vfs.rst     |  17 +++
 fs/nfs/nfs4proc.c                     | 212 +++++++++++++++++++++++++-
 fs/nfs/super.c                        |   5 +
 fs/nfsd/acl.h                         |  12 +-
 fs/nfsd/attr4.h                       |   5 +-
 fs/nfsd/nfs4acl.c                     |  62 +++++++-
 fs/nfsd/nfs4proc.c                    |  47 +++++-
 fs/nfsd/nfs4xdr.c                     | 156 +++++++++++++++++--
 fs/nfsd/vfs.c                         |  12 ++
 fs/nfsd/vfs.h                         |   8 +-
 fs/nfsd/xdr4.h                        |   6 +
 fs/xattr.c                            | 119 +++++++++++++++
 include/linux/fs.h                    |  17 +++
 include/linux/fs/super_types.h        |   2 +
 include/linux/nfs4.h                  |  24 +--
 include/linux/nfs4_acl.h              |  55 +++++++
 include/linux/nfs_xdr.h               |   7 -
 include/linux/xattr.h                 |  13 ++
 19 files changed, 719 insertions(+), 62 deletions(-)
 create mode 100644 include/linux/nfs4_acl.h


base-commit: 959f772d0364d4890e5b435e904774e0c7b743ed
prerequisite-patch-id: 8006dbedbea7f91836a18d2d1b5936d2b60ec69d
prerequisite-patch-id: 6183b23030391252b01f420dae690a83dcfa1684
prerequisite-patch-id: c1e4eacc7d244411d1ea89894dfdfc8b3363623a
-- 
2.54.0 (Apple Git-157)

