Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064241;
	b=V/qDB+x1jArWHStRX+XJdC5YS4nQY+7rItPo3Ygv6J2qb+jSTG9zWTlHfH2jUjPE3TRB
	 VTI3IrXvbuBLtWpDysTnNLk9xTzpgz++l+ZC6opiRBNL8VcSckbxa2IB+y2yGvjPsNUSm
	 +LVj9WgFfaKwE+VLGqJcVCkcbMdFstk3MtUqT1zuHm1ycSIjstqST5H7KP/ufmuz0+0tO
	 05+SvujWEixX73VJjLbhGRiD1XycoeSi9m34+mKuwTLQVxhoqhxI8rp3WJxNuhs5XHwMF
	 LOTmZLK8IJ2U6xI5otiPdkrQ5liIh6JKjepzh9x98WeVX8oGzXMnZrNt6hXP52a4hqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=qvbtBV35HWQm2hd7I01hwbUdUMt81RNttscVV6vzlL4=;
	b=clsFqnZKUgSwf81rdpymy5LFs/sllZ5EF8Ypttf5dvqk7beccZqFsq5rlm8MDz0BrPnJ
	 rxystyaoPy8bfQYj5X5s2xFwEw+ubDTYCZ4JGtn68/5+X1RPzTlBw/PR/i21ScfSwMRUl
	 o+yYK5cVDu1cA7sQYVqYumdcePPC1qqhelcREMnWMK5m2bi/pf5N+oyyxuSYVc3M4KRq4
	 vC1ykjPxoLWkxpY7XnzxIjR5xsTjHcplW5FKkAlraSFEQeHT8A8X05Tz6VGX5TSzEzCL1
	 ky4gyMuzSWfhzMGnP00L7u+i0VLeztPxgqKx9uLUji1nqRms3tjLYKfOJsy4ncdooWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV343aQj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE56606A329
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 18:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV343aQj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so111919645e9.3
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 10:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064239; x=1796669039; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qvbtBV35HWQm2hd7I01hwbUdUMt81RNttscVV6vzlL4=;
        b=mV343aQjFUX+OKuwVe1M8M0OORDNyzyEIWm9P8HYFdIMvmAhCJi6VPmFbcmBFbKrPk
         4v0Thwm8iESyJ+LmxLtoPpgzdpf3BFZFyycnYKdkbFZ0DFLs6GaaLBwVZ43/4izi4/pw
         5VBljsERlddAL+N0ZbhWIKRfNr0dGkZ7SNgnqWdxO+kh7X2jTuyYEwTisEZhZSiVM/gQ
         KuFrCsRxfY2j1D3T9MeH9q3J8fxcnFZs8MJsEgbWD+x+jeXwMmWP3J+GPoHY1gqyf1Tz
         JJt+csY+qbQ6ofS6TTak/TUFB7CjPzrIgbF+in/qF/Clp0pc2mvrOUFjdsIWvypDi4rW
         DUXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064239; x=1796669039;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qvbtBV35HWQm2hd7I01hwbUdUMt81RNttscVV6vzlL4=;
        b=dlkDh3HFt13uu2TGMCT1+oHxP0HSByOd5PoHPI910c1AWevUYbfBvF+vnFy39VdYyK
         vqyt0sg9FOGQcPRna6RzzWoACl9qfA3MGFeTLwQx81vKuBqqeEaZiOD4ZxG1dHDrI5WU
         qWrkzyuWfirVFhG/eC4X2bQLfPEYJakbYs25IvvUJ3q8thYe5OfGfIfM3GaC/yuGC1RP
         AiX7top2zXlBtef9oC+C5S/WsddEc2oRkZDknXTxOKXNdDCVGzXvw0fGsFZ4azWC2Xdh
         +3wIed5VWVIvr1J/W6SOdIGxnN4CNfy/rloGp87sq1yljCEtT2dkkFzn3WXqQneWU1yM
         TNyQ==
X-Forwarded-Encrypted: i=1; AL+hErHp7/e44t0nSKboL1zk9F1IbeEdl1sT9tQPqSezpp0/PbsrxMT4So+OP8auHYTUqc++ZldLUF7aubs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/15GntnG7Hz68P16YqEk3kyMPpJRVivt9ZqvdxA40E5YCrdg1R
	3LgLFnV+EQk9cTx8w/UsDJt+fGe0VL2T58gv15piYrAHn9A/j18B2Bng
X-Gm-Gg: AZFdTZfeu4Vz/uorBJwKTyBmemo0N4q8hDmNQqOVbIXLRSj6r6ARvvhBwS78+QQN747
	zy58EoAextweV0JxIzdHdo2IMT5/FORz76HK+xkgkLbzwAj4HGS8POrxaGvfNVFBHZVF0Z0pCFS
	f1om7YqZcjGWt4NcBYF36JClP+drzvWxtscz/zVwtNzmh3mOMAiEcoqTFnxvvZYk0HXI6rxc2Oe
	HzKSFAfm6TD0LWlIcVir5ICxLQ8aqv0vdMUWYOlcOtymTrBsUfpP1QO3529lVpViIWV01NKVto5
	tBvNSanLYyWSnjVqTg3ZLFqSkFnYN77DQFVedSSeI9447SCEPARKxNkSazzUMLUASOlAYiEeYd0
	ZMdSrT05cFgDcq+cHvIyfV/vTnAN+AfbvQrqJOjPzzfMlm+8Ubug1/Kha2/OuoEOXI6CxhYGc/Z
	duZ1m2l9ABTiUNvGX0Fc81MF9VxdwvrVsPF2jcDqUPQp/ERs8D116u5mTOM0Bf7W00bLpPqgfTj
	j3Ye57dDkU0in0UfJ/E7xvMtlU3DLcg/L5mp1NXpIcEPBpuGqJOunDdZFyUCPl3SHI50hLbJvoH
	GoYWAseLApkN+AuHIZ5UHcP/gg==
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr749210255e9.20.1796064239290;
        Mon, 30 Nov 2026 10:43:59 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm942731355e9.10.2026.11.30.10.43.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:43:58 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=a9523d465d7ea64351e8a32f07497c28f3038ae69c08a6b11f05ac1ff95d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 19:43:54 +0100
Message-Id: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-3-koray.fra@gmail.com>
 <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>

--a9523d465d7ea64351e8a32f07497c28f3038ae69c08a6b11f05ac1ff95d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 2:10 PM CET, Lauri Gates wrote:
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
>> +	if (fa->flags_valid) {
>> +		/*
>> +		 * Assume that if the filesystem supports masks it supports its
>> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
>> +		 */
>> +		changed =3D fa->flags ^ old_ma->flags;
>> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
>> +			return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>  	if (fa->flags_valid) {
> -		/*
> -		 * Assume that if the filesystem supports masks it supports its
> -		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> -		 */
> -		changed =3D fa->flags ^ old_ma->flags;
> -		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> -			return -EOPNOTSUPP;
> -
> -		changed =3D flags_to_xflags(changed);
> +		changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>  	} else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -	if (old_ma->has_masks)
> +	/*
> +	 * A masked request names only flags with an FS_XFLAG_* counterpart.
> +	 * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) gets
> +	 * the full request below, which the filesystem handled before masks.
> +	 */
> +	if (old_ma->has_masks &&
> +	    !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +				  ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))))
>  		return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

Hi, can you try with this diff and setting both get_only_masks and
has_masks to true in ocfs2's code?

(to set only get_only_masks and leave has_masks as false, we'd need to
also add || fa->get_only_masks in the clamping of vfs_fileattr_get and
mask population in fileattr_to_file_attr, which I think wouldn't be as
clean)

Thanks,
koraynilay

(WIP, it will be cleaned up for v4)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 2b3fe36bbab9..a6f6d59eb649 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,7 +185,7 @@ static int file_attr_to_fileattr(const struct file_attr=
 *fattr,
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
=20
-	if (fa->has_masks) {
+	if (fa->use_masks && fa->has_masks) {
 		u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
=20
 		if (rw_user_mask & ~FS_FILE_ATTR_XFLAGS_MASK)
@@ -301,6 +301,7 @@ static int fileattr_set_rmw_to_mask(struct file_kattr *=
fa,
 	fa->fsx_xflags =3D new_xflags;
 	fa->fsx_xflags_rw_mask =3D new_rw_mask;
 	fa->has_masks =3D true;
+	fa->use_masks =3D true;
=20
 	fa->fsx_valid =3D true;
 	fa->flags_valid =3D false;
@@ -374,6 +375,7 @@ static int fileattr_set_mask_to_rmw(struct file_kattr *=
fa,
 	fa->fsx_xflags =3D new_xflags;
 	fa->fsx_xflags_rw_mask =3D 0;
 	fa->has_masks =3D false;
+	fa->use_masks =3D false;
=20
 	fa->fsx_valid =3D true;
 	fa->flags_valid =3D false;
@@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_kattr=
 *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
+	bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_masks;
+
 	if (fa->has_masks) {
-		if (!old_ma->has_masks)
+		if (!fs_has_masks)
 			return fileattr_set_mask_to_rmw(fa, old_ma);
=20
 		/* Both have masks, pass the request through. */
 		return 0;
 	}
=20
-	if (old_ma->has_masks)
+	if (fs_has_masks)
 		return fileattr_set_rmw_to_mask(fa, old_ma);
=20
 	fa->fsx_xflags_rw_mask =3D 0;
@@ -543,6 +547,16 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
=20
+	if (fa->use_masks && !fa->has_masks)
+		return -EINVAL;
+
+	/* This comes from an older call or caller wanted VER0 RMW semantics */
+	if (!fa->use_masks)
+		fa->has_masks =3D false;
+
+	// also try this, it should be the same as above but less readable
+	//fa->has_masks =3D fa->use_masks;
+
 	if (fa->has_masks && !fa->fsx_xflags_rw_mask)
 		return -EINVAL;
=20
@@ -754,8 +768,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __u=
ser *, filename,
 			return error;
 	}
=20
-	if (at_flags & AT_FILEATTR_MASKS)
+	if (at_flags & AT_FILEATTR_MASKS) {
 		fa.has_masks =3D true;
+		fa.use_masks =3D true;
+	}
=20
 	error =3D file_attr_to_fileattr(&fattr, &fa);
 	if (error)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index ad77febe8c76..59353a5240f6 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -64,7 +64,15 @@ struct file_kattr {
 	/* selectors: */
 	bool	flags_valid:1;
 	bool	fsx_valid:1;
-	bool	has_masks:1;
+	bool	has_masks:1;	/* struct has valid masks */
+	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for
+				   in-kernel calls (set, only in) */
+	bool	get_only_masks:1;/* Transitional. Filesystem doesn't actually
+				    support masks yet, but wants to support
+				    read-only / get-only xflags like
+				    MAYSHAREEXTENT or BTIME */
+				/* Transitional: filesystem doesn't support rw_mask for set,
+				   but supports ro_mask on get */
 };
=20
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __use=
r *ufa);

--a9523d465d7ea64351e8a32f07497c28f3038ae69c08a6b11f05ac1ff95d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3D6gAKCRDmj22qf5IG
XFcCAP9tNj/OAlzvR7+E7QrqwEB45c1yJshEBDCPXlVa1iXwJQEAhl6Iv+OSiR/I
T2IKz79rU+jp9fG3+TtIIcl1bd799wQ=
=tVsP
-----END PGP SIGNATURE-----

--a9523d465d7ea64351e8a32f07497c28f3038ae69c08a6b11f05ac1ff95d--
