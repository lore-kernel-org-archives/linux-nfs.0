Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951975;
	b=j/8cGXzbOG71ZyCCtc2Jh+vUe7uC6vRBYM3BegtLR4gnhJvXbvyNc4HnLJyabCBazqqC
	 kHRtjltBmrCSZ5uUCz4psuuYEKYf+LBNmBj+laOSGRVXlwpisg6MV+JozOcIr9u5ITMix
	 ZMLdOcva8ONJ5+Teo9eegtYkArMd/CucX3KdQpncCLW5wlwic/UY8iFvHBVv/RdqvcGwK
	 wKTPojPbnNgMpww7XY2x5YLyzT+KShJ+B3KZ0UZDvnrTY4de6BkQF2rtgt2TL6ePXXD96
	 5EvsWpNh3EtaM54dvdAtqFIjN/lxcMzRnQh50X9UVWRyrJcWcWjOMA4Gn/yn/MqCrWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRVx0BhzWtiPXsPrpv9jze0qyuPUlI97whcPYGsQrPo=;
	b=PS9m50IuQ0wrJVw//oHCBS03vNZyN2gBbRQ6PkrapYMNu7/SpYSuJMnShisNK+gGP86n
	 j1jgu+Oq2NCEOXWmQm6+Do6BEUuPsbVP9MTWXRYE4QUcCGZKBuq/eLqRJisspnaDH0P6a
	 A4huLqwFGWv6DpxyUNUwz7CU+VqT4mUQwaWMK9JbHJdw/6u9FoMlJV1HNEqA1W0NXV+O+
	 L3zO+aQh76lLYqbl29oFApsY1pvxuB6N2qBYzimBScOfYHnqhAgCsCpoUvvAUXGGlu0Mh
	 IyObNVVR7M9e48qTju7/Zz1RmT0BEFRV3od1QOcEu2VOjHoSb4uAOC0PSUaVrznw1Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHJWVx1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EF7606A327
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 11:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EF7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHJWVx1C
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12190196a12.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 03:32:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795951972; cv=none;
        d=google.com; s=arc-20260327;
        b=XxdaJ4e96hqtdglSrnPkhwMPyTbHf5gEWzWvGkYzB26YyEra94ykGr7FBwl2TrIn0b
         oXBAzzeLT9hsksvphyYLqTWidIfPBhyJh8DRoz1Y8NF6lyRIKN594p9bXwgMUdSolK3I
         JvwDEAeDO7TL5HYTQYhROVBEkcncD16YjE6aAIBbhg9L3Ok0C9JAqZvY1tfxOxd93oKe
         8mveICpMI2/lg+dKdnDSutnVA6osLDc1Qx03t95N/CplYMIQ0ys+vGpW53miVX5wg9tI
         vjwOMBUtCGBbkjCxBDQwhYiMzJc0j7Zwri8jkTdbXgF2kswO6siHyPegZ2GJrkFj6y0X
         XdpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRVx0BhzWtiPXsPrpv9jze0qyuPUlI97whcPYGsQrPo=;
        fh=0bupdn2vhG9lUn7bWf6radIDtomfbOvV2LSSjVU/uCU=;
        b=QcTcCd6ovDc/4wyV9Kz4xCXK5T1ttdYehfkSkkCXJyL8nnMwyCltQOjVL9s2R8bqZK
         jzLOcUgh1q+MfnTo6CWytpvFDcvFZK9c6WdsszE9WWJECRE0Y2bHbrBstxQKhT64/AAq
         cHiEYtPsGjkzCPLnrIQ98AXqTvae7dLpEeyxtub2uIFXaHLtrQG1g1Rkbro7GfxL65/Q
         X22iWDjty60HCwlfv2xaxShirU4baPNlKTcFd/1Wk9lZLeg7ZbtoEJXi7r3BZOgS41BS
         snyXQXd/bEk+I1Fq8CEgsTI7njmKcmhVrK9Poljqe0V5Rm0CFyKaKID3kiTprd3wQ0eC
         1LeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795951972; x=1796556772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRVx0BhzWtiPXsPrpv9jze0qyuPUlI97whcPYGsQrPo=;
        b=MHJWVx1C/5m1EtHJmsOJ8tV6dAB1uu262pnTg1Os/Xz+R2wwfGEzXVsSSgilaCyqxE
         u/VRaOkYQS8TxtVdTsbJo/LrjyuiyOCxyfe998YXxBL/GKjUcMZUD9BXJZOgkQfkgb4f
         h132C4sR4oOt+pgGSnaxsEJXwQaBQQ82TQN3epYUoDww5f/nzDHP5xcv5g0qRCV1YNxr
         YqDauY/q3Wg4jTejHU0CggLG7XBdMP+24k+JekXJCV6opp4uL+qTQi3BR1qP3GGMyAi7
         Swl297Cv9nXJvRQCfVYPkMpCV+pdTOyUCoZH2BedRUTXSQ924hzflL90Obv7fs5rMtFu
         +ksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951972; x=1796556772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRVx0BhzWtiPXsPrpv9jze0qyuPUlI97whcPYGsQrPo=;
        b=iGEBQTJPNtM33Ud554YBdLKaQL31Pj8SXG4cYZAb4u/EqFoqxjZw19pLbeV9C9lFWU
         OzYAWZcN4A/xJVQYUdXXKOzrL/Yz8gl4y5NhXzF+2abnVNLohEWrnVyjTBHF2sUfu+MH
         4VNX1PbTilFMklxd928owHNRXmIl8o38lDkDV9jC1y992oBNL8XMkSrZVzNppTFsfMN/
         /XCyVLAKiPkZT8O6dqmTuIOAGqM93MRZUKJ4RliuoDgJ2RmYRMFSrpWhY2YCV32aI5b9
         hu4Pj1JV2eYwSliNLA0HlpnuR6PbD5an9INdBrW8km4evXs4L9FbfqXk/VGvbt+h5cv/
         hIPQ==
X-Forwarded-Encrypted: i=1; AL+hErHpcoke4+y+/JQ9F1uURx4ghA9fq/8wALBSulCAbDdA7cYeSZ91Bf0IaQuTly9hIUuJ5Rs7c0pOXYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BjGotsWr7J+Ij/247ncIm9amgGNmpy2qSGFWcViVa8NE8zGd+
	b6UPdTjo180OaOrDfcpJ9fvailE3ykKLXmV0vr0JW//0Z9u0UAVrq92g7jyG56PvgUM7o5BvYbt
	ceSOsWgdo/HLNY8iu6wvdKSj9u1h78Sk=
X-Gm-Gg: AZFdTZdkjziFaKCbvKJkTBjy7mpxNaTBljl7Dk7WkEjV+u4nHHRRYYMyA7Yx+mjL8kV
	/R5K1vtx97uc2Y6xtbP6I4vl9HzZnuOa+JAp5uQypd+IDzwix71IAUj5JsgpV3S0gTwRjQtPmsf
	U4a3ID1gEI4YoAYChIWptNt2JG3OTnTLCHJ37HCwz3VgW/UOzJKkcoR6TLbmsVuvsivlOm/OTBl
	VlooJyYaQFcO3D3xKbNQR6gznDFTtIeFwLWordPofPlcMEVFmk/+YMhhN9kYxJqd/HEa1g7tJjS
	ExturjYME0UjiuRN9uG/25X404ClHfTwhmoaUdp5/Q9MEpwbTtwjWB4nGU/sV+rjL4mlN0A8G/H
	ZdICDZXSRYTDKJ4ZeB0O8oMaxoi+IBeIAt0ItjF7am6vvBkgt9270fI9OuBbbQWFGG7YutQ==
X-Received: by 2002:a05:6402:51cd:b0:6ba:447c:5b72 with SMTP id
 4fb4d7f45d1cf-6ba447c66f8mr23430214a12.38.1795951971464; Sun, 29 Nov 2026
 03:32:51 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 12:32:39 +0100
X-Gm-Features: Aa3M54pPccEX98V1AJQUbIUnKKOoCTmvlEkALebu55vGaU9IE2-xVPYyeh0ZNM4
Message-ID: <CAOQ4uxgGdmxYX8kYmPbsJPVdwT9pKQTEfa+fCv_5i-ef6XGjXg@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add documentation for the fileattr API.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  include/uapi/linux/fs.h                |  28 +-
>  4 files changed, 568 insertions(+), 10 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
>
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 000000000000..9e3515dc4517
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,530 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Fileattr API
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Overview
> +=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The fileattr API provides a modern way (instead of the older
> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query and=
 modify inode
> +flags (like immutable and append-only).
> +

This is nice!
Much easier to review the UAPI this way.

I would add something about the terminology "file attributes" which was a s=
ource
of confusion and bikeshedding and the relation to other UAPIs:

The "file attributes" that this document refers to are structured file
attributes
much like the inode information advertised by stat(2) and statx(2).
statx(2) even advertises some of the file attributes described in this docu=
ment:
   File attributes
       The stx_attributes field contains a set of ORed flags that
indicate additional attributes of the file.

The file attributes described in this document could be described as an
extension to the standard inode attributes of a POSIX filesystem inode.
However, "extended attributes" terminology is already used for describing
the unstructured string key/blob value inode attributes of the
[gs]etxattr() api,
which are something completely different.

> +Userspace API
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +System Call Interface
> +---------------------
> +
> +::
> +
> +    #include <linux/fcntl.h>
> +    #include <linux/fs.h>
> +    #include <sys/syscall.h>
> +    #include <unistd.h>
> +
> +    long syscall(SYS_file_getattr, int dfd, const char *filename,
> +                 struct file_attr *attr, size_t usize,
> +                 unsigned int at_flags);
> +
> +    long syscall(SYS_file_setattr, int dfd, const char *filename,
> +                 struct file_attr *attr, size_t usize,
> +                 unsigned int at_flags);
> +
> +Since C library wrappers don't exist yet, file_getattr() and
> +file_setattr() need to be called using :manpage:`syscall(2)`.
> +
> +Parameters
> +----------
> +
> +``dfd``
> +    Directory file descriptor for relative path lookups, ``AT_FDCWD`` fo=
r the
> +    current working directory, or the target file descriptor when used w=
ith
> +    ``AT_EMPTY_PATH``.
> +
> +``filename``
> +    Target pathname (relative to ``dfd`` when not absolute).
> +
> +``attr``
> +    Pointer to a struct file_attr buffer.
> +
> +``usize``
> +    Size of the buffer pointed to by ``attr``, in bytes.
> +
> +``at_flags``
> +    Bitwise OR of control flags:
> +
> +    - ``AT_FILEATTR_MASKS``: Enable mask semantics (as detailed in :ref:=
`Masks <masks>`).
> +    - ``AT_SYMLINK_NOFOLLOW``: Do not follow symbolic links, operate on =
the
> +      link itself.
> +    - ``AT_EMPTY_PATH``: If ``filename`` is an empty string (``""`` or
> +      ``NULL``), operate directly on ``dfd``.
> +
> +
> +The struct file_attr Structure
> +------------------------------
> +
> +.. kernel-doc:: include/uapi/linux/fs.h
> +   :identifiers: file_attr
> +
> +.. _masks:
> +
> +Masks
> +=3D=3D=3D=3D=3D
> +
> +In 7.X, the fileattr API introduced ``_masks`` fields (``fa_xflags_rw_ma=
sk``

The "in 7.x" language is inspired by man-pages, but it has no place here
because this document lives in the same repo as the code.

I think you should mention the versions V0 V1 somewhere in the doc and
then you can refer to them instead of saying 7.x or when describing a flag
which applies only to V1 (PROJID).

> +and ``fa_xflags_ro_mask``), to enable usage of this API without having t=
o do a
> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATTR=
``
> +require.
> +
> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the
> +``at_flags`` argument of the syscall, otherwise the normal behaviour is =
kept.
> +
> +.. note::
> +   Currently most filesystems don't support masks, but this only has a v=
isible
> +   effect with file_getattr(), since file_setattr() is handled internall=
y.

I understand it, but don't think it is clear to readers what this note mean=
s.

Also please avoid text that will go stale as "Currently most filesystems"
Use language that is not dependent on how many fs are converted.

Nore to bot: this doc should not go stale/incorrect while filesystems
are converted and support for more flags added in the future.

> +
> +On file_getattr()
> +-----------------
> +
> +- If the filesystem supports mask reporting, file_getattr() populates
> +  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this in=
ode,
> +  and ``fa_xflags_ro_mask`` with all read-only xflags it supports report=
ing.
> +- If the filesystem does not support masks, file_getattr() sets to ``0``
> +  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
> +
> +.. caution::
> +
> +   Passing the result of file_getattr() directly into file_setattr()
> +   like this::
> +
> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
> +
> +   does not always work as-is because of the different semantics of
> +   ``fa_xflags_rw_mask`` on get vs set:
> +
> +   - on filesystems without mask support, file_getattr() returns
> +     ``fa_xflags_rw_mask =3D 0``, turning file_setattr() into a no-op (b=
ecause of
> +     the meaning of ``fa_xflags_rw_mask``);
> +   - on filesystems with mask support, file_getattr() returns all suppor=
ted
> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() sets al=
l of
> +     them on ``file2``, which could fail if ``file2`` is on a different
> +     filesystem that supports a different subset of xflags.

This sounds like a caution for regressing sync/backup workloads
with the new UAPI, but isn't it the same with the old UAPI when
file2 is on an fs that does not accept a flag that file1 advertizes?

I anything, the new UAPI improves the situation by making it
transparent and testable for the sync/backup program and allows
the program to make intelligent decisions based on the advertized
information in the masks.

So the caution should be framed as change of behavior for
backup/sync - instead of silently dropping unsupported flags,
the new apis may reject them and provide the reason to the program
so that it can handle the situation correctly.

> +
> +On file_setattr()
> +-----------------
> +
> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes to
> +  change. If ``fa_xflags_rw_mask`` is ``0``, VFS treats it as a no-op, c=
hecking
> +  only inode permissions and if the filesystem supports the fileattr API=
.
> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmod=
ified.
> +- For boolean attributes:
> +
> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`=
`
> +    enables the feature.
> +  - Setting the bit in ``fa_xflags_rw_mask`` and clearing the bit in
> +    ``fa_xflags`` disables the feature.
> +
> +- For value attributes (``FS_XFLAG_PROJID``, ``FS_XFLAG_EXTSIZE``,
> +  ``FS_XFLAG_EXTSZINHERIT``, ``FS_XFLAG_COWEXTSIZE``):

Phrase as generic rule with examples so doc won't go stale when adding
new value fields.

> +
> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags``=
 sets
> +    the attribute from the corresponding struct field.
> +  - Setting the flag bit in ``fa_xflags_rw_mask`` and clearing the bit i=
n
> +    ``fa_xflags`` unsets/clears the attribute (resetting the value to 0)=
.
> +
> +- Validation and capability rules:
> +
> +  - If the filesystem supports masks, requesting modification of any fla=
g not advertised in
> +    the filesystem's writable mask fails with ``-EOPNOTSUPP``.
> +  - If the filesystem does not support masks, requesting any flag outsid=
e
> +    ``((FS_XFLAGS_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJID)`` fai=
ls

Sorry this is too ugly to live.
Need to do something about this.
Nobody can understand and follow this PROJID exemption
it needs to be better abstracted.

> +    with ``-EOPNOTSUPP``.
> +
> +Usage Examples
> +--------------
> +
> +Setting normal boolean flags::
> +
> +    struct file_attr fa =3D {
> +        .fa_xflags         =3D FS_XFLAG_NOATIME | FS_XFLAG_NODUMP,
> +        .fa_xflags_rw_mask =3D FS_XFLAG_NOATIME | FS_XFLAG_NODUMP,
> +    };
> +    syscall(SYS_file_setattr, dfd, path, &fa, sizeof(fa), AT_FILEATTR_MA=
SKS);
> +
> +Clearing both flags in one call::
> +
> +    struct file_attr fa =3D {
> +        .fa_xflags         =3D 0,
> +        .fa_xflags_rw_mask =3D FS_XFLAG_NOATIME | FS_XFLAG_NODUMP,
> +    };
> +    syscall(SYS_file_setattr, dfd, path, &fa, sizeof(fa), AT_FILEATTR_MA=
SKS);
> +
> +Setting one flag while clearing another::
> +
> +    struct file_attr fa =3D {
> +        .fa_xflags         =3D FS_XFLAG_NOATIME,
> +        .fa_xflags_rw_mask =3D FS_XFLAG_NOATIME | FS_XFLAG_NODUMP,
> +    };
> +    syscall(SYS_file_setattr, dfd, path, &fa, sizeof(fa), AT_FILEATTR_MA=
SKS);
> +
> +Setting a value flag (``FS_XFLAG_PROJID``)::
> +
> +    struct file_attr fa =3D {
> +        .fa_xflags         =3D FS_XFLAG_PROJID,
> +        .fa_xflags_rw_mask =3D FS_XFLAG_PROJID,
> +        .fa_projid         =3D 67,
> +    };
> +    syscall(SYS_file_setattr, dfd, path, &fa, sizeof(fa), AT_FILEATTR_MA=
SKS);
> +
> +Clearing/unsetting a value flag (``FS_XFLAG_PROJID``)::
> +
> +    struct file_attr fa =3D {
> +        .fa_xflags         =3D 0,
> +        .fa_xflags_rw_mask =3D FS_XFLAG_PROJID,
> +    };
> +    syscall(SYS_file_setattr, dfd, path, &fa, sizeof(fa), AT_FILEATTR_MA=
SKS);
> +
> +.. note::
> +   Here, there is no need to also set ``fa.fa_projid =3D 0`` since the a=
bove
> +   code already means "unset".

I still very much dislike this.
Yes, it is elegant and consistent, but humans sometimes
have expectations from apis which are different than documentation
and this becomes a source of bugs.

I ask again, what do we lose by requiring fa.fa_projid =3D 0
along with clearing FS_XFLAG_PROJID?

We can always relax it later if the need arises and in the meanwhile
we make sure that all programs do not reset projid by mistake.
This is a bug so easy to write by mistake or by using a stale copy of
the constant FS_XFLAGS_MASK in a program, which copied it
from the kernel headers.

People do not read the fine print of documentation and man pages
when writing software!

> +
> +.. _fileattr_flags:
> +
> +Flag Reference
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| Flag Macro                     | Hex Value  | Mode   | Description and=
 Constraints                           |
> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=
=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``FS_XFLAG_REALTIME``          | 0x00000001 | RW     | Realtime volume=
 storage (XFS).                        |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PREALLOC``          | 0x00000002 | RO     | File has preall=
ocated extents.                        |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_IMMUTABLE``         | 0x00000008 | RW     | Inode cannot be=
 modified. Requires                    |
> +|                                |            |        | ``CAP_LINUX_IMM=
UTABLE``.                              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_APPEND``            | 0x00000010 | RW     | All writes appe=
nd only. Requires                      |
> +|                                |            |        | ``CAP_LINUX_IMM=
UTABLE``.                              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_SYNC``              | 0x00000020 | RW     | File writes are=
 synchronous.                          |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NOATIME``           | 0x00000040 | RW     | Do not update i=
node access time (atime).              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NODUMP``            | 0x00000080 | RW     | Exclude file fr=
om dump/backup utilities.              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_RTINHERIT``         | 0x00000100 | RW     | Inherit realtim=
e bit on newly created files           |
> +|                                |            |        | (directories on=
ly).                                   |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PROJINHERIT``       | 0x00000200 | RW     | Inherit project=
 ID on newly created files             |
> +|                                |            |        | (directories on=
ly).                                   |
> +|                                |            |        | Updates require=
 ``init_user_ns``.                     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NOSYMLINKS``        | 0x00000400 | RW     | Disallow creati=
on of symlinks (directories only).     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_EXTSIZE``           | 0x00000800 | RW     | Extent size all=
ocator hint (regular files only).      |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_EXTSZINHERIT``      | 0x00001000 | RW     | Inherit extent =
size allocator hint                    |
> +|                                |            |        | (directories on=
ly).                                   |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NODEFRAG``          | 0x00002000 | RW     | Disable filesys=
tem defragmentation for file.          |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_FILESTREAM``        | 0x00004000 | RW     | Enable filestre=
am allocator (directories only; XFS).  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_DAX``               | 0x00008000 | RW     | Direct Access (=
DAX) I/O (regular files and            |
> +|                                |            |        | directories onl=
y); mutually exclusive with            |
> +|                                |            |        | ``FS_XFLAG_VERI=
TY``.                                  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_COWEXTSIZE``        | 0x00010000 | RW     | Copy-on-Write e=
xtent size allocator hint              |
> +|                                |            |        | (regular files =
and directories only).                 |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_VERITY``            | 0x00020000 | RO     | fs-verity enabl=
ed, read-only (set via verity ioctl).  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO/RW  | Case-insensitiv=
e lookups.                             |

RO/RW not very clear. Maybe a footnote RO/RW[*] for RW only via SETFLAGS

> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO     | Case not preser=
ved in directory lookups.              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW     | Project ID valu=
e flag (Linux >=3D 7.X).                 |

No 7.x please, V1 or something

> +|                                |            |        | Updates require=
 ``init_user_ns``.                     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO/RW  | Compressed file=
 flag.                                 |

Same RO/RW[*]

> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO     | Encrypted file =
flag (fscrypt). Read-only.             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_HASATTR``           | 0x80000000 | RO     | Inode has exten=
ded attributes. Read-only.             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +
> +
> +Behaviour without ``AT_FILEATTR_MASKS``
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and
> +file_setattr() behave in the same way as :manpage:`ioctl_xfs_fsgetxattr(=
2)`
> +and :manpage:`ioctl_xfs_fssetxattr(2)` respectively.
> +
> +In-Kernel Filesystem Interface
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Filesystem Operations
> +---------------------
> +
> +Filesystems wanting to implement this API, need to set the ``fileattr_ge=
t`` and
> +``fileattr_set`` functions in ``struct inode_operations``:
> +
> +.. code-block:: c
> +
> +    struct inode_operations {
> +        ...
> +        int (*fileattr_get)(struct dentry *dentry, struct file_kattr *fa=
);
> +        int (*fileattr_set)(const struct mnt_idmap *idmap, struct dentry=
 *dentry,
> +                            struct file_kattr *fa);
> +        ...
> +    };
> +
> +Internal Structure: struct file_kattr
> +-------------------------------------
> +
> +Defined in ``<linux/fileattr.h>``:
> +
> +.. code-block:: c
> +
> +    struct file_kattr {
> +        u32  flags;              /* FS_*_FL legacy flags */
> +        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
> +        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / fla=
gs to set (set) */
> +        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) */
> +        u32  fsx_extsize;        /* Extent size hint */
> +        u32  fsx_nextents;       /* Extent count */
> +        u32  fsx_projid;         /* Project ID */
> +        u32  fsx_cowextsize;     /* CoW extent size hint */
> +        bool flags_valid:1;      /* Legacy flags valid */
> +        bool fsx_valid:1;        /* Modern xflags valid */
> +        bool has_masks:1;        /* Mask API supported */
> +    };
> +
> +Fields of struct file_kattr have the same semantics as their user-facing
> +counterparts in struct file_attr above.
> +In addition, struct file_kattr has:
> +
> +``flags``
> +    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` and `=
`FS_IOC_SETFLAGS``.
> +
> +``flags_valid`` / ``fsx_valid``
> +    Selector indicating whether the field to be used is ``flags`` or
> +    ``fsx_xflags``. They should be treated as mutually exclusive.
> +
> +``has_masks``
> +    Selector indicating whether the filesystem (on get) or request (on s=
et)
> +    uses the mask API.

Probably better as Kerneldoc in the patch itself.

> +
> +VFS Helpers
> +-----------
> +
> +When implementing ``->fileattr_get()``, filesystems can populate
> +struct file_kattr using either fileattr_fill_xflags() or
> +fileattr_fill_flags()::
> +
> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> +
> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> +
> +fileattr_fill_xflags() sets ``fa->fsx_valid`` to ``true``,
> +copies ``xflags`` into ``fa->fsx_xflags`` and translates the passed
> +``FS_XFLAG_*`` xflags to their corresponding ``FS_*_FL`` flags into
> +``fa->flags``.
> +
> +fileattr_fill_flags() sets ``fa->flags_valid`` to ``true``, copies ``fla=
gs``
> +into ``fa->flags`` and translates the passed ``FS_*_FL`` flags to their
> +corresponding ``FS_XFLAG_*`` xflags into ``fa->fsx_xflags``.
> +
> +The table below lists all ``FS_*_FL`` and ``FS_XFLAG_*`` flags and their
> +corresponding translations:
> +
> ++------------------------+--------------------------------+
> +| ``FS_*_FL``            | ``FS_XFLAG_*``                 |
> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``FS_IMMUTABLE_FL``    | ``FS_XFLAG_IMMUTABLE``         |
> ++------------------------+--------------------------------+
> +| ``FS_APPEND_FL``       | ``FS_XFLAG_APPEND``            |
> ++------------------------+--------------------------------+
> +| ``FS_SYNC_FL``         | ``FS_XFLAG_SYNC``              |
> ++------------------------+--------------------------------+
> +| ``FS_NOATIME_FL``      | ``FS_XFLAG_NOATIME``           |
> ++------------------------+--------------------------------+
> +| ``FS_NODUMP_FL``       | ``FS_XFLAG_NODUMP``            |
> ++------------------------+--------------------------------+
> +| ``FS_DAX_FL``          | ``FS_XFLAG_DAX``               |
> ++------------------------+--------------------------------+
> +| ``FS_PROJINHERIT_FL``  | ``FS_XFLAG_PROJINHERIT``       |
> ++------------------------+--------------------------------+
> +| ``FS_VERITY_FL``       | ``FS_XFLAG_VERITY``            |
> ++------------------------+--------------------------------+
> +| ``FS_CASEFOLD_FL``     | ``FS_XFLAG_CASEFOLD``          |
> ++------------------------+--------------------------------+
> +| ``FS_COMPR_FL``        | ``FS_XFLAG_COMPR``             |
> ++------------------------+--------------------------------+
> +| ``FS_ENCRYPT_FL``      | ``FS_XFLAG_ENCRYPT``           |
> ++------------------------+--------------------------------+
> +| ``FS_SECRM_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_UNRM_FL``         |                                |
> ++------------------------+--------------------------------+
> +| ``FS_DIRTY_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_COMPRBLK_FL``     |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOCOMP_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_BTREE_FL`` /      |                                |
> +| ``FS_INDEX_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_IMAGIC_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_JOURNAL_DATA_FL`` |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOTAIL_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_DIRSYNC_FL``      |                                |
> ++------------------------+--------------------------------+
> +| ``FS_TOPDIR_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_HUGE_FILE_FL``    |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EXTENT_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EA_INODE_FL``     |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EOFBLOCKS_FL``    |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOCOW_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_INLINE_DATA_FL``  |                                |
> ++------------------------+--------------------------------+
> +| ``FS_RESERVED_FL``     |                                |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_REALTIME``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_PREALLOC``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_RTINHERIT``         |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_NOSYMLINKS``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_EXTSIZE``           |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_EXTSZINHERIT``      |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_NODEFRAG``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_FILESTREAM``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_PROJID``            |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_HASATTR``           |
> ++------------------------+--------------------------------+

Come on! This is writing the code in the doc.

This document should tell the high level story of why those converters
exist and when and why they should be used by vfs and/or
filesystems.

The documentation of each helper interface belongs in Kerneldoc
not here.


> +
> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
> +extended attributes in ``->fileattr_set()`` using fileattr_has_fsx()::
> +
> +    bool fileattr_has_fsx(const struct file_kattr *fa);
> +
> +fileattr_has_fsx() returns ``true`` if ``fa->fsx_valid`` is set with any
> +xflags outside ``FS_XFLAG_COMMON`` or with non-zero ``fsx_extsize``,
> +``fsx_projid``, or ``fsx_cowextsize``.
> +
> +VFS Translation Helpers
> +-----------------------
> +
> +With fileattr_set_convert(), the VFS bridges differing
> +caller and driver capabilities automatically using the inode's current
> +attributes retrieved via vfs_fileattr_get():
> +
> +- fileattr_set_rmw_to_mask(): Converts Read-Modify-Write requests
> +  (``FS_IOC_SETFLAGS``, ``FS_IOC_FSSETXATTR``, or file_setattr() without
> +  ``AT_FILEATTR_MASKS``) to a request with masks when targeting a filesy=
stem
> +  that supports them. It does RMW itself, computing which flags and valu=
e
> +  attributes changed, then populates ``fa->fsx_xflags`` and
> +  ``fa->fsx_xflags_rw_mask`` accordingly.
> +- fileattr_set_mask_to_rmw(): Converts masked requests (file_setattr() w=
ith
> +  ``AT_FILEATTR_MASKS``) to Read-Modify-Write format when targeting a
> +  filesystem that doesn't support masks. It rejects changes to read-only=
 or
> +  unsupported flags and then merges the new values with the current ones=
,
> +  preserving unchanged flags and clearing the masks.
> +- flags_to_xflags() / xflags_to_flags(): Convert between ``FS_XFLAG_*`` =
xflags
> +  and ``FS_*_FL`` flags using fileattr_fill_xflags() and fileattr_fill_f=
lags()
> +  and returning only the new bitmask.
> +

This is a hard read, try to simplify if you can, less interface, more high
level maybe. not sure.

> +Mask-Aware Driver Example
> +-------------------------
> +
> +An example of a filesystem that supports masks can be found in ``fs/ntfs=
/file.c``.
> +
> +Locking
> +-------
> +
> +- vfs_fileattr_set() takes inode_lock(),

> a vfs_fileattr_set_locked() will be
> +  added for cases where inode lock is already held.

This is an odd thing to write in the context of this doc.

> +
> +Permissions
> +-----------
> +
> +- Inode ownership or ``CAP_FOWNER`` in the owning user namespace is requ=
ired.
> +- Modifying ``FS_XFLAG_IMMUTABLE`` or ``FS_XFLAG_APPEND`` requires
> +  ``CAP_LINUX_IMMUTABLE`` in the initial user namespace.
> +- Modifying ``FS_XFLAG_PROJID`` (when ``fsx_projid`` changes) or
> +  ``FS_XFLAG_PROJINHERIT`` requires the caller to reside in the initial =
user
> +  namespace.
> +
> +Error Codes
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +``-EINVAL``
> +    Invalid structure size, ``AT_FILEATTR_MASKS`` passed with non-mask s=
truct,
> +    non-zero masks passed to file_setattr() without ``AT_FILEATTR_MASKS`=
`,
> +    unknown flags in ``at_flags``, unknown bits in ``fa_xflags`` or
> +    ``fa_xflags_rw_mask`` (including ``FS_XFLAG_PROJID`` without
> +    ``AT_FILEATTR_MASKS``),

We must get rid of this exemption somehow.
It's unreadable.
Possibly with V1/V0 phrasing.

> invalid inode type for ``FS_XFLAG_EXTSIZE`` /
> +    ``FS_XFLAG_EXTSZINHERIT`` / ``FS_XFLAG_COWEXTSIZE`` / ``FS_XFLAG_DAX=
``,

Note to bot: keep it general with examples. no need to bloat the doc
with a list of all the relevant flags in current code.

> +    incompatible attribute combinations (e.g. DAX on
> +    fs-verity), invalid project ID or
> +    changing ``FS_XFLAG_PROJID`` / ``FS_XFLAG_PROJINHERIT`` outside
> +    the host namespace.
> +
> +``-EOPNOTSUPP``
> +    The filesystem does not implement ``fileattr`` operations for this i=
node,
> +    or userspace requested modification of an attribute not writable by =
the
> +    filesystem.
> +
> +``-EPERM``
> +    Insufficient permissions (missing ``CAP_FOWNER``, missing
> +    ``CAP_LINUX_IMMUTABLE``, filesystem-enforced immutability constraint=
s).
> +
> +``-EROFS``
> +    Target inode resides on a read-only mount or filesystem.
> +
> +``-ENOKEY``
> +    Required encryption key is unavailable (e.g. enabling ``FS_XFLAG_CAS=
EFOLD``
> +    on an encrypted directory without its key).
> +
> +``-E2BIG``
> +    ``usize`` exceeds ``PAGE_SIZE``, or trailing bytes in ``attr`` are n=
on-zero
> +    when ``usize > FILE_ATTR_SIZE_LATEST`` on file_setattr().
> +
> +``-EBADF``
> +    ``dfd`` is not a valid file descriptor.
> +
> +``-EFAULT``
> +    Invalid user memory pointer (including ``filename =3D=3D NULL`` with=
out
> +    ``AT_EMPTY_PATH``).
> +
> +``-ENOENT``
> +    Target file does not exist, or empty path without ``AT_EMPTY_PATH``.
> +
> +``-EACCES`` / ``-ENOTDIR`` / ``-ELOOP`` / ``-ENAMETOOLONG``
> +    Pathname resolution errors.

This is not supposed to be a man page and this duplicates information
not specific
to the new UAPI and not new.

Only the new EINVAL/EOPNOTSUPP related to this patch set are relevant
in this doc.

> diff --git a/Documentation/filesystems/index.rst b/Documentation/filesyst=
ems/index.rst
> index a556084c8858..71a1ae852e5b 100644
> --- a/Documentation/filesystems/index.rst
> +++ b/Documentation/filesystems/index.rst
> @@ -28,6 +28,7 @@ algorithms work.
>     dnotify
>     fiemap
>     files
> +   fileattr
>     locks
>     mmap_prepare
>     multigrain-ts
> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystem=
s/vfs.rst
> index 00fbcd549f15..e222d5025fe4 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -621,16 +621,19 @@ otherwise noted.
>         the end.
>
>  ``fileattr_get``
> -       called on ioctl(FS_IOC_GETFLAGS) and ioctl(FS_IOC_FSGETXATTR) to
> -       retrieve miscellaneous file flags and attributes.  Also called
> -       before the relevant SET operation to check what is being changed
> -       (in this case with i_rwsem locked exclusive).  If unset, then
> -       fall back to f_op->ioctl().
> +       called on ioctl(FS_IOC_GETFLAGS), ioctl(FS_IOC_FSGETXATTR) and
> +       file_getattr(2) to retrieve miscellaneous file flags and attribut=
es
> +       (see Documentation/filesystems/fileattr.rst).  Also called before=
 the
> +       relevant SET operation to check what is being changed (in this ca=
se
> +       with i_rwsem locked exclusive).  If unset, then fall back to
> +       f_op->ioctl().
>
>  ``fileattr_set``
> -       called on ioctl(FS_IOC_SETFLAGS) and ioctl(FS_IOC_FSSETXATTR) to
> -       change miscellaneous file flags and attributes.  Callers hold
> -       i_rwsem exclusive.  If unset, then fall back to f_op->ioctl().
> +       called on ioctl(FS_IOC_SETFLAGS), ioctl(FS_IOC_FSSETXATTR) and
> +       file_setattr(2) to change miscellaneous file flags and attributes=
 (see
> +       Documentation/filesystems/fileattr.rst).  Callers hold i_rwsem
> +       exclusive.  If unset, then fall back to f_op->ioctl().
> +
>  ``get_offset_ctx``
>         called to get the offset context for a directory inode. A
>          filesystem must define this operation to use
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index c1c487d07d29..5a58e1029bf8 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -225,9 +225,33 @@ struct fsxattr {
>         unsigned char   fsx_pad[8];
>  };
>
> -/*
> - * Variable size structure for file_[sg]et_attr().
> +/**
> + * struct file_attr - Variable size structure for file_getattr() / file_=
setattr().
> + * @fa_xflags: Bit mask of zero or more FS_XFLAG_* file attribute flags =
to be
> + *             set/unset (in) or currently enabled (out) on the inode. S=
ee
> + *             :ref:`Flag Reference <fileattr_flags>` for a list of flag=
s.
> + * @fa_extsize: Extent size allocator hint in bytes, value of the
> + *              FS_XFLAG_EXTSIZE/FS_XFLAG_EXTSZINHERIT xflag. This value
> + *              suggests a preferred extent size for new allocations. (i=
n/out)
> + * @fa_nextents: Number of data extents in the file, read-only. Filled i=
n by
> + *               file_getattr(2) and ignored by file_setattr(2). (out)
> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quo=
ta
> + *             systems quotactl(2) to group related files. (in/out)
> + * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value =
of
> + *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred =
extent
> + *                 size for CoW operations. (in/out)
> + * @fa_xflags_rw_mask: Bit mask of writeable xflags supported by the fil=
esystem
> + *                     (out). Bit mask of xflags that need to be set to =
their
> + *                     corresponding on/off state in @fa_xflags and, if =
present,
> + *                     to their @fa_* value (in) ("flags that userspace =
wants
> + *                     to change"). See :ref:`Masks <masks>` for details=
.
> + * @fa_xflags_ro_mask: Bit mask of read-only xflags supported by the fil=
esystem
> + *                     (out). See :ref:`Masks <masks>` for details.
>   *
> + * Note: @fa_xflags_rw_mask and @fa_xflags_ro_mask need the
> + * ``AT_FILEATTR_MASKS`` at_flag to be used.
> + */
> +/*

Keep this with the code patch.

Thanks,
Amir.
