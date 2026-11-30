Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795996858;
	b=CAgYdZAkTPx1idahYL6VQ4GD/N83uaAqFjjw5mN5m5fgBYzT/+plUmWRAoWErHyUyotC
	 7jOVFjQm8J4vm2UDVm3b3fJqIsnLHXZJoeNFRD7GnD0HOBbcEY4aL9ljDdhmIIv5dxo0J
	 T66kAmDKY512qa+/hGtD/hnNRtkkErwuupebzaDQtV3VKpT4jwVHjSwR9R3SVSAs33vsc
	 4/HRCAoxI/9lUV2qHxO+b6TfcR604gaNJZ9QPVLhQypwLYwqwKlKC1opWk6cu1ATOqQq+
	 Rn7kDkjBN9mtCtB54eKtAqWRegSdu/x1gkViiVp6+YgCAtluCnTV5F63FQ2xX7avi6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPq8oXUQhpFdpYKXyxvEdlrq00L5v26OyXibE1xnqsI=;
	b=EWs8sY7NN4aWn3pLV0u4nPi1PgRN1M74e8q7tD2DhZyuEoXjfJvEvb4Kk03VO0SR7HUv
	 ew4mBeoFSDT5lkbq98/og11pP5+akTBffHshmaMhn+o9d4ew1BtQ7KKXFBeiEdif2wcLq
	 2r9EbkrA1u9NnRNuLCcyWTKFLjThtQln4IHjEuupisGuSTnj6Wpf0Pmrm9OW6RfPX7Z/q
	 J/RINQLqfXd7NDBP+2l07vHgL4RZM2tqEvsi8hj11KnjIhWT9oNmikHZ76/zXVjaRx1vX
	 NH+a8ab087W4Ipp7C1a1LwPZjopigigyaN+E4ceNdiC0vQSny4iCcP0LhoY/Y45MoxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QAZx0Mc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1BC606A329
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 00:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QAZx0Mc
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so14940423a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 16:00:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795996856; cv=none;
        d=google.com; s=arc-20260327;
        b=pmqSVS/0F5raOme0IyrUHVJTxjehAM5FY1Ag/UNn/ZKWKqjrYHvxkCX71ghHxjHiYI
         KsVNdvCPvk1DKmSpsWO/PCAaQx9HEpr2UW6tq2DKQ7MugZAi9AIBcbvOJdyr7lkyMow/
         eWtJSBR7Jcal1HGEnCrIOOAE2DM+lckq9lr9SP55QWffNFoLvovfKR2KSnoT7GioVl0c
         UAdaTLhouqax+gHit9OjPExglgCGcM0i7qoSYiSC3E9B/m8I9rA+QvO9tLqiuDKppF3B
         upgp4VWe1s6bTcSGmE2DhsAec9CduS4a8pyexSRGFSZpeN8VGho+FCpJieKqvw88aA5q
         mgXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EPq8oXUQhpFdpYKXyxvEdlrq00L5v26OyXibE1xnqsI=;
        fh=nGlhFgrwAXX4kBlTflbZELRtBfhF7YRtVHtbzpfpZWo=;
        b=PMCyL8+4IGDdJpMW0izMxDQvAA0dJ64yC0ejN/p0YkauwBp1NvInzJUIzV+dWJHDu5
         H5ZHq8PI/+GXHIZTLL7zPsUB6UsQtn0Olu4Ac2sghretynmEboFKD0onY+M80yxxc1Eg
         TBB7c1RNKgBQRpDiOMRKd/QlceITwyHPHY2VD802M4cXL7SFal/VSJ0RulmA/e40AX0c
         l2SKVpuSN9TLHYuP4uC4J+BWTK5so8GDjyJ+qifrxk0einVFsNguhNRRESquryTndTss
         vIpsOtQAFY9TbtFmBcBDS++uVLszLAF3zTzDEon2wnp9DRjP+Mz4A8ljjqaIJ5XXWGiJ
         FQSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996856; x=1796601656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPq8oXUQhpFdpYKXyxvEdlrq00L5v26OyXibE1xnqsI=;
        b=0QAZx0McFwXls1RccH8RRl/bMaWC0deVZ0s6wageSXKOJWI4zfZY5C5YDoeWXtq5CJ
         f4ZCKWmwuqeYXazLz/SLgezuJaEKFxhehVK5M+lLDt+/KbmlACpasKUjwCWDZCb/v0ww
         avANdXS4JjG92XEnHbwF3q8DR6NsD/zz5VpDcxhpb3iAG+09W3GGybuny8WMlQeS11Ie
         5A5vFGjLmvIjy3BTYXTn0aMrEcWKW/oX4C6y8vRM8umT9thMVO7cLCrWUKPrk07KdOn0
         vEzCyqqsv+FAT+/5VYkEQTykdRc6L4gbUYGfWHOj1y3SDzWP68guR2yHTPL4OU/CWHFN
         nuKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996856; x=1796601656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPq8oXUQhpFdpYKXyxvEdlrq00L5v26OyXibE1xnqsI=;
        b=Gu95cBH0qCH7NgveE3lOCeNr7dREj29HUzQYPpS3u+jMLV7hUv457VdLZ3vNjthEbB
         29ufxE9vCtZS/apDlyKyC6+Oraq25a++SNLILQJA+fEU9SZmraM3/DL44xwNco4tczLh
         nwXAdsB5Gxw/l4P66ksc53y3G/hZRrAEzE2RdBXun9Fh48fvD9tnHY2IAFGy6hZjHd1q
         vKkMa/0aAVbDk1aXJPu6S9+og5zsDUzu/L+HxnU/RwIAc2OKz9Lu1tkJKs5za5HaRu2p
         J2+3CVChEZk9CBZCla3UJbzentTtWTpT8nrWtU6+0DwxhnrYV17hABxGN7OED64+bu09
         G4rg==
X-Forwarded-Encrypted: i=1; AL+hErHBxTZJ8knXB5rkmVzR351FuN/bqO1gOcsXYuwjfgDXT1XCSUkvU5gxHceILxAgX+tWynsa5DrXy6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eYVEgiMt/hmLRwomiz0aMbUqOVqY+KDPddrdL7lPL8Vrcme0N
	/O8TF2q0iVAvtkrnFBMQKhH7m5Kp8J/QejTszjKZOR21Hge0hX7YXBqLc+rFw0NA3shG9Ah4kLc
	xDEVj72JUaTMIvYublvSPefhGeSsyGWw=
X-Gm-Gg: AZFdTZc8vwZ5pdAMBYBB9Xjha4M3PtaTO5rYkC7vpLJqCXzkbDEEbxdApJcKUciTeVi
	JHWjStN5PS1jKxdSitXUj61cCjFTSLWH6u/X86gcKbBVj2Q1vpCPkWXmB0UwUnNiTTJ4IgKMXgH
	Oe+IPNxJJcKbdBI7Pf0Az+uPjVnNFNwcw/Yvif8wPLhmkb20/U6rzeGjAkvZsVsrhbjzVoHHzIG
	AiZ1XQtXZMXjihbJJu2r9UTMqeDbgReUWuynpKYZo8QNK5uFwTM5jVW6nZQJu85sE3YjS7X3XKB
	lAQkLKNUB4dTI1J/Is6H4xzoUN0UAA8uX4r7O5wO+Fk23A/kgxgZakN5s9d68rIS/O9hGYM3QZA
	5XtWd1wuD7XMuYXXC/3IXQT1940B5lfk/Gd1Q0G2HvPvOpADwFKQ7xK5AFlCXrWL22pxOPA==
X-Received: by 2002:a05:6402:a594:10b0:6b8:a711:65f3 with SMTP id
 4fb4d7f45d1cf-6ba37e935e0mr17409182a12.14.1795996855382; Sun, 29 Nov 2026
 16:00:55 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com> <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 01:00:44 +0100
X-Gm-Features: Aa3M54o8K72GEsmwfuQum7k1Yi98DJH7K7ImlSUV3GNcrlzEavrOfF0_MskKA8Q
Message-ID: <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add read-write and read-only masks to the fileattr API to let
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fa_xfl=
ags;
> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and then
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead, this informs the kernel to unset/clear that value.
> >>
> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struct
> >> file_attr, both __u64 to match fa_xflags' size, and bump
> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
> >>
> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks=
,
> >> otherwise normal RMW semantics are used.
> >>
> >> Add equivalent masks and a has_masks selector to struct file_kattr, se=
t
> >> according to AT_FILEATTR_MASKS, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> If AT_FILEATTR_MASKS is not specified:
> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip n=
ew
> >>   xflags added in or after VER1, so older programs doing RMW don't pas=
s
> >>   them back on SET;
> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
> >>   necessary for masks filesystem or do normal RMW for non-masks
> >>   filesystems.
> >>
> >> If AT_FILEATTR_MASKS is specified:
> >> - on GET: if the filesystem supports masks, they will be filled,
> >>   otherwise they will be zero, either way return the full struct;
> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op after
> >>   permission and support checks; if it's non-zero, convert the input a=
s
> >>   necessary for non-masks filesystems or pass the input directly to th=
e
> >>   filesystem if it supports masks.
> >>
> >> To make both non-masks and masks programs interact correctly with both
> >> non-masks and masks filesystems, add:
> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
> >>   vice-versa, returning only the converted bitmask;
> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
> >>   between non-masks read-modify-write API and masks API.
> >>
> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspace
> >> to set the Project ID using file_[gs]etattr() by leveraging the new
> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp bot=
h
> >> the {fa,fsx}_xflags fields and the masks.
> >>
> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.5
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
...
> >> +/*
> >> + * Convert RMW input format without masks, coming from userspace, to =
input
> >> + * format with masks, for filesystems that already support masks.
> >> + */
> >
> > Sorry I am not fond of this terminology as well
> > It's not like the new API cannot be used RMW style.
> > I suggest to stick with plain boring converter names like
> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
> > comment below.
>
> I really don't like v0_to_v1 or similar, because it's not informative on
> what it's doing IMO.
>

Fair enough.

> > It's not like the new API cannot be used RMW style.
>
> If the new API is used RMW style, it will still have masks tho, so if
> userspace does a read-modify-write cycle using masks, the semantics of
> the action would change from "I read the old file, I'll change only what
> I want, then I'll persist the changes" to "I read the old file; now I
> want to write all the flags and each needs to have this value".
>
> In my mind at least.
>

I could not understand why _set_rmw_to_mask() is a good
representation of what it is doing.

Please see this code for example and say if it reads better:

        if (fa->use_masks && !old_ma->accepts_masks)
                return fileattr_set_apply_masks(fa, old_ma);

        if (!fa->use_masks && old_ma->accepts_masks)
                return fileattr_set_derive_masks(fa, old_ma);

...

> >> + * Handle converting between RMW and masks formats based on userspace=
 and
> >> + * filesystem support.
> >> + * Preserve unchanged bits from old_ma.
> >> + */
> >> +static int fileattr_set_convert(struct file_kattr *fa,
> >> +                               const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->has_masks) {
> >> +               if (!old_ma->has_masks)
> >> +                       return fileattr_set_mask_to_rmw(fa, old_ma);
> >> +
> >> +               /* Both have masks, pass the request through. */
> >> +               return 0;
> >
> > This is where the single has_masks bites twice.
> >
> > fa->has_masks is supposed to mean "caller specified AT_FILEATTR_MASKS",
> > but for in-kernel get+modify+set callers (ovl_copy_fileattr(),
> > ksmbd_vfs_set_compression()) it was set by vfs_fileattr_get() of a fs
> > that reports masks, so their legacy requests are passed through as
> > masked requests instead of going through rmw_to_mask().
> >
> > For ksmbd over ntfs, FS_COMPR_FL is not in the rw mask, so it is
> > silently ignored instead of failing with -EOPNOTSUPP as ksmbd expects.
> >
> > old_ma->has_masks is used as "fs accepts masks in set", but it really
> > means "fs reports masks in get", which is the problem Lauri reported
> > for ocfs2.
> >
> > As I wrote in reply to Lauri, these should be three different
> > properties:
> > - caller has specified masks (AT_FILEATTR_MASKS =3D> has_masks)
> > - fs reported masks in get (masks_valid?)
> > - fs can accept masks in set (accepts_masks?)
> >
> > That last hint is the one that would help Lauri's case and read-only
> > btime and it remains vfs internal, not exposed to userspace for now.
> >
> > Note that, as you have seen for yourself in the FUSE bug that you
> > fixed, overloading the _valid hints for both directions was a source
> > of bugs. If the _valid hints were split into hints from the caller and
> > hints from the filesystem, things might have been less confusing
> > (but you don't need to change that now).
>
> I thought about this for the past few hours.
>
> For the 2nd field, I chose use_masks:
>
>   bool  has_masks:1;    /* struct has valid masks (get, only out) */
>   bool  use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but for
>                            in-kernel calls (set, only in) */

ok.

>
> (current WIP diff [1])
>
> While I don't like much having a 3rd flag for SETFLAGS (hence my comment
> above the EOPNOTSUPP return), I gave a quick look at ocfs2's code, and I
> can see how it could be not so trivial to switch to xflags (especially
> the testing), so I can convince myself it's fine if it's a temporary
> field before this is finished:
> > The long term goal is for all fs methods to be converted to deal only
> > with the canonical masked format, so they don't need to carry legacy
> > code and all conversions will be done in the vfs.  A fs should accept
> > masks in set only when all its writable flags can be expressed with xfl=
ags,
> > which may require adding new xflags first (e.g. DIRSYNC).
> (Which means it will become a permanent field, but anyway)
>
>

Converting all fs is going to be a long mission.
There is no guarantee if and when this will happen.
I think that Lauri's request for ocfs2 is very reasonable
and we need to find an acceptable way to address it.


> >> +       }
> >> +
> >> +       if (old_ma->has_masks)
> >> +               return fileattr_set_rmw_to_mask(fa, old_ma);
> >> +
> >> +       fa->fsx_xflags_rw_mask =3D 0;
> >> +
> >> +       /* Initialize missing bits from old_ma. */
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FS_XFLAG_COM=
MON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILEAT=
TR_MASKS */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +
> >> +       return 0;
> >> +}
> >> +
> >>  /*
> >>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values=
 and reject
> >>   * any invalid configurations.
> >> @@ -185,17 +420,27 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 rw_user_mask =3D fa->has_masks ?
> >> +                          fa->fsx_xflags_rw_mask : FS_FILE_ATTR_XFLAG=
S_MASK;
> >> +       u32 changed =3D 0;
> >>         int err;
> >>
> >> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_ma=
sk))
> >> +               return -EOPNOTSUPP;
> >> +
> >> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_ma=
sk;
> >> +
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >>         if (err)
> >>                 return err;
> >>
> >> @@ -204,21 +449,21 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>          * namespace. Enforce that restriction only if we are trying t=
o change
> >>          * the quota ID state. Everything else is allowed in user name=
spaces.
> >>          */
> >> -       if (current_user_ns() !=3D &init_user_ns) {
> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
> >> -                       return -EINVAL;
> >> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
> >> -                               FS_XFLAG_PROJINHERIT)
> >> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
> >> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
> >> +               /* Caller is not allowed to change the project ID. */
> >> +               if (current_user_ns() !=3D &init_user_ns)
> >>                         return -EINVAL;
> >> -       } else {
> >>                 /*
> >>                  * Caller is allowed to change the project ID. If it i=
s being
> >>                  * changed, make sure that the new value is valid.
> >>                  */
> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
> >> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fsx_=
projid)))
> >> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_=
projid)))
> >>                         return -EINVAL;
> >>         }
> >> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
> >> +           current_user_ns() !=3D &init_user_ns)
> >> +               return -EINVAL;
> >>
> >>         /* Check extent size hints. */
> >>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_m=
ode))
> >> @@ -250,6 +495,13 @@ static int fileattr_set_prepare(struct inode *ino=
de,
> >>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTS=
ZINHERIT);
> >>         if (fa->fsx_cowextsize =3D=3D 0)
> >>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> >> +       /*
> >> +        * No need for projid here, because
> >> +        *  (xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid=
 =3D=3D 0
> >> +        * should give the same result as
> >> +        * !(xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid=
 >=3D 0.
> >> +        * but it depends on how each filesystem wants to implement it=
.
> >> +        */
> >>
> >>         return 0;
> >>  }
> >> @@ -283,21 +535,17 @@ int vfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >>         if (!inode_owner_or_capable(idmap, inode))
> >>                 return -EPERM;
> >>
> >> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
> >> +               return 0;
> >> +
> >
> > I understand the logic behind zero rw_mask means do nothing,
> > but it looks to me like setting a trap for programs that read from
> > old fs (zero rw_mask) and set the same fa blob to new fs.
> >
> > It is a variant of the caution clause in your patch 5 doc.
> >
> > IMO, AT_FILEATTR_MASKS should treat zero rw_masks as EINVAL.
>
> Yeah, that is probably better in the end.
>
> > Alternatively, I hate to change everything again, but maybe we made
> > a bad choice with AT_FILEATTR_MASKS, because using
> > FS_XFLAG_HASMASKS may have been better for all the
> > backup/sync cases?
> > I leave it up to you if you want to explore this alley.
>
> Eh, unless I missed something, when I was thinking about using
> FS_XFLAG_HASMASKS, either we use it like AT_FILEATTR_MASKS rn and strip
> it before calling vfs_fileattr_g/set, so it wouldn't make sense even
> adding it vs keeping AT_FILEATTR_MASKS, or we use it instead of
> has_masks, but since it would be in fa/fsx_xflags, it would then be a
> nightmare to do operations/checks on the actual flags, since the
> FS_XFLAG_HASMASKS bit would alway be one (when using masks).
>
> So I think it's fine to just return -EINVAL on 0 rw_mask, the only use
> case I can think of where using 0 as rw_mask would make sense is probing
> the fs for support/permissions.
>

good.

> >
> >>         inode_lock(inode);
> >>         err =3D vfs_fileattr_get(dentry, &old_ma);
> >>         if (err)
> >>                 goto out;
> >>
> >> -       /* initialize missing bits from old_ma */
> >
> > Is this comment not still relevant in this context after get of old_ma?
>
> Yes, but I think it's better to keep it on above the same if (which is
> why I copied it to set_convert along with the if).
>

ok.

...
> >> +/* Flags only for fa_ fields */
> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
> >
> > I think these two similarly named constants will be confusing
> > for coders and reviewers and the special-casing of PROJID is
> > a pain for documentation.
> >
> > How about FS_XFLAGS_VER[01]_MASK?
> > Do not define FS_XFLAGS_MASK so each macro
> > user will need to be converted to use the correct macro.
> >
> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
> > in some common helpers, e.g.:
> >
> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
> >         return 0;
> >
> > explicit VER1 could read nicer in other helpers, e.g.
> >
> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAGS_VE=
R0_MASK;
>
> Hmm, I don't think I like this approach too much, since right now my
> thinking for FS_XFLAGS_MASK is
>
> "mask of only the already existing xflags + any xflag being added from
> the FS_*_FL counterpart"
>
> while FS_FILE_ATTR_XFLAGS_MASK is
>
> "FS_XFLAGS_MASK + all the future xflags that will be added (like
> MAYSHARE and BTIME)"

Ok, but "only the already existing xflags" is a cyclic definition
or it depends on a specific point in time or uapi version/flavor.
How can this documentation avoid from going stale?
I am open to seeing what you come up with.

I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags supported
(now and future) via the latest syscall api.

>
> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, my
> concern is that it may break programs, even tho fsx_xflags is already
> expected to grow (as per your 276e136bff7e ("fs: prepare for extending
> file_get/setattr()")).
>

I am too concerned that this would break programs.

Thanks,
Amir.
