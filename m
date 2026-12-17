Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518814;
	b=qHkfJduFlNdYzQSvk6iuP33Fo0Ma1SMvPYp6WB1l5yNml1mY0YNJwf8UfrzwmimNXwM5
	 DQKMGlZpfHwkLDpRou5x/gbJKhent7fOWIXjYkPIassgnv19/Hak9VdqpTQQZtczwkT4P
	 G95xBHB23zvgSP+vMGkpwVQ8xL96CdTrID6iAZaxJekUcXNpVaNwZkcpJ8TzdtzPunPlT
	 RH5TJimNh5qnJr4adoz0pr3DFaeMDA6IpF1fpBxVoZoBwURmWjRqZvUYJtbvR7vnLU4Lq
	 VO5uWyUZGWHJEFHuik31QzA1cf1y7VokPHfuk1YpbJmnlCizt86uj4jgiANex/CkYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518814;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=AmyGrPD06kfksoNSGQvJSis4DwYl9XtTxQVrwAyGK7c=;
	b=e3IP2U89/bvTS7wSafDxn6SoLHiOkpxIsfr44VAu9vxsfU9UXjuiFu7RazNgLi5GclWp
	 kKD+CovF38qZzYFsH9xgiToDilXlCxiB9p73fAG9DFem+r5GOYPDGVjXM1w9FgyiIs5Or
	 PZiieVmiFsIBXbbnj4JPRZJHa4jbSED6C6JagPhpE9wciyTznWA9igELElAoQbI8f//xd
	 0SLkWoXIcCA7W4OlPQDtBB4UzRhkgW7BghtoHtvmnBoKvitM7kuucJWZA6visFQ6EjbfC
	 NThupI3VqAG7OMpFzMqmeLlxqPhmT+LM7LgZ5RyajPcrSBoL+1ZCxheLR5KQ2pLcs6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGcEtOQ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4F4606A31D;
	Thu, 17 Dec 2026 14:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGcEtOQ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07841F00936;
	Thu, 17 Dec 2026 14:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518814;
	bh=AmyGrPD06kfksoNSGQvJSis4DwYl9XtTxQVrwAyGK7c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oGcEtOQ8SZvDfKDRCm+ORSgctkrFXRhKrcNPu50hSCH+EAaHcf6hwdoVvFH7jPbaK
	 J6QbLmeNl1qDU0Kq3eVpnQ86BjSl0Q0n2a6WPeKYAaBnlWBnMiXXI+Le7okcmaXHj0
	 61jgP7288OVqZDR1+UsQlLvepIdQXILYidM7xLgDAtHeyvLbAGNTgqethjiyYHOaHz
	 dTCKpLncapdUBvdGEQ5LRGsioRxVQPja7Jqt1bfmY2Q/V1UbGluFKPSF+UKjuB0NU4
	 wmNgMbzb5qKvCAhzVff9ZA8R70+ShSguny5wkvYzIx1ioWBHBE5GRzBlQPkNqyr4NF
	 mwvdQMxSnJtwA==
Message-ID: <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
From: Jeff Layton <jlayton@kernel.org>
To: Showta Ishizaki <zakinko@snowrabbit.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, cel@kernel.org, neil@brown.name, 
	okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com,
 brauner@kernel.org, 	viro@zeniv.linux.org.uk, jack@suse.cz,
 trondmy@kernel.org, anna@kernel.org, 	agruenba@redhat.com,
 bfields@fieldses.org
Date: Thu, 17 Dec 2026 09:46:47 -0500
In-Reply-To: <20261217113808.16536-1-zakinko@snowrabbit.org>
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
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

On Thu, 2026-12-17 at 20:38 +0900, Showta Ishizaki wrote:
> This is not a new ACL model. NFSv4 ACLs already exist in the kernel: an
> NFSv4 client mount has them, and nfsd speaks them on the wire. What is
> missing is a way for the two to meet. nfsd only knows POSIX ACLs, so it
> translates every NFSv4 ACL it receives into one and back again, and a
> filesystem that holds NFSv4 ACLs has no route to nfsd at all. The only
> interface is the system.nfs4_acl xattr, whose value is protocol XDR.
>=20
> The obvious comparison is Andreas Gruenbacher's richacl series, last
> posted as v28 in February 2017. It added a new ACL model to the VFS,
> with its own permission check, stored by local filesystems. Christoph
> Hellwig questioned having that model at all, with both ALLOW and DENY
> entries, and asked that the filesystem interface follow ->get_acl and
> ->set_acl rather than have filesystems parse the xattr format. This
> series adds no permission check and no on-disk format. It only gives
> ACLs that already exist in NFSv4 form a way from the filesystem that
> holds them to nfsd, and the operations follow ->get_acl and ->set_acl.
>=20
> draft-ietf-nfsv4-posix-acls already lets a server say which form an ACL
> truly has, ACL_MODEL_POSIX_DRAFT or ACL_MODEL_NFS4. nfsd can only ever
> answer the first.
>=20
> The case that shows it today is a re-exported NFSv4.2 mount. Both ends
> speak NFSv4 ACLs, yet the ACL attribute comes back as unsupported.
> Before 5aa8fd9cea2e it came back as an ACL made from the mode, without
> the entries set on the server underneath.
>=20
> Patch 1 adds ->get_nfs4_acl and ->set_nfs4_acl, in the shape ->get_acl
> and ->set_acl took for POSIX ACLs, with struct nfs4_acl in a header of
> its own. On an idmapped mount the ids in the ACL are mapped the way
> ->get_acl and ->set_acl map them, so an ACE naming a uid shows the same
> id that stat shows for a file owned by it. Patch 2 implements them in
> the NFS client. Patch 3 has nfsd pass the ACL through where the
> filesystem has these operations, report ACL_MODEL_NFS4, and serve the
> NFSv4.1 dacl and sacl attributes.
>
> I measured a table of v3, v4.0, v4.1 and v4.2, direct and re-exported,
> over tmpfs with POSIX ACLs and over overlayfs. Without the series, an
> ACL can be neither read nor set when an NFSv4.1 or NFSv4.2 mount is
> re-exported over NFSv4.2, even when the filesystem underneath has POSIX
> ACLs. With it, both work, and every other cell is the same as before.
> pynfs gave the same results with and without the series.
>=20
> Two further steps are kept apart so that this one can be judged on its
> own: presenting system.nfs4_acl from these operations, so that
> nfs4-acl-tools works on a local filesystem, and letting ACE4_WRITE_ACL
> and ACE4_WRITE_OWNER grant chmod and chown. I have also been trying
> ksmbd on top of the operations, to store a Windows DACL without going
> through POSIX ACLs; that is at an early stage.
>
> The series applies to nfsd-testing 959f772d0364 on top of the three umask
> patches sent separately.
>=20

It might be more palatable to do this with export_operations instead of
inode_operations. This mainly be of interest to nfsd anyway.


>
> Showta Ishizaki (3):
>   fs: add inode operations for NFSv4 ACLs
>   NFSv4: implement the NFSv4 ACL inode operations
>   nfsd: pass NFSv4 ACLs through on filesystems that have them
>=20
>  Documentation/filesystems/locking.rst |   2 +
>  Documentation/filesystems/vfs.rst     |  17 +++
>  fs/nfs/nfs4proc.c                     | 212 +++++++++++++++++++++++++-
>  fs/nfs/super.c                        |   5 +
>  fs/nfsd/acl.h                         |  12 +-
>  fs/nfsd/attr4.h                       |   5 +-
>  fs/nfsd/nfs4acl.c                     |  62 +++++++-
>  fs/nfsd/nfs4proc.c                    |  47 +++++-
>  fs/nfsd/nfs4xdr.c                     | 156 +++++++++++++++++--
>  fs/nfsd/vfs.c                         |  12 ++
>  fs/nfsd/vfs.h                         |   8 +-
>  fs/nfsd/xdr4.h                        |   6 +
>  fs/xattr.c                            | 119 +++++++++++++++
>  include/linux/fs.h                    |  17 +++
>  include/linux/fs/super_types.h        |   2 +
>  include/linux/nfs4.h                  |  24 +--
>  include/linux/nfs4_acl.h              |  55 +++++++
>  include/linux/nfs_xdr.h               |   7 -
>  include/linux/xattr.h                 |  13 ++
>  19 files changed, 719 insertions(+), 62 deletions(-)
>  create mode 100644 include/linux/nfs4_acl.h
>=20
>=20
> base-commit: 959f772d0364d4890e5b435e904774e0c7b743ed
> prerequisite-patch-id: 8006dbedbea7f91836a18d2d1b5936d2b60ec69d
> prerequisite-patch-id: 6183b23030391252b01f420dae690a83dcfa1684
> prerequisite-patch-id: c1e4eacc7d244411d1ea89894dfdfc8b3363623a

Quite a few sashiko comments on this, fwiw. You should probably have a
look.

The main question I have is what your use case is.=C2=A0What are you
planning to do with this?

Are you reexporting NFS from a 3rd party server with nfsd and want to
pass through native v4 ACLs? Or are you doing this to get access to
native v4 acls with an out-of-tree filesystem like ZFS?

--=20
Jeff Layton <jlayton@kernel.org>
