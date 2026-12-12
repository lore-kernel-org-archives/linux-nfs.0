Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797090992;
	b=Db4hv9SdnG0lTlUb94R5UXlcv+OS3I1gOfy3GaA95skX98MJvW0/OkF32DvDZprBMWxm
	 HbyOJq27fehsFjxC6swFtDopGfAbfLnGfHh+zL1BlPnYTjDeB3NRrMU74o3rsTpwebDEn
	 z6csYqfJmYPs0WzlQmMmmenJK6xPtfnMGjcMRi5Jj2wFV6WSt/eosoHYO4XNr94nXX2O+
	 gl9F5BpUAquAY3RsJpvb1BymPwxfkb+QVSg7mxvsY3hWav4x8sJetAQ7DZel4xy7oyFdP
	 mexikj+4JB4OlM3M7T1AKreOecpKQURaRCPHQ4ggNyHnHkMuMR5SdhrEx4Wj/oKQ4xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xVMvsr1/mecpuRzgczQikb6Nq9kRxXsaRa4xM+1O8j4=;
	b=HV5aBw/i2or0S8CyPVFivfBgIp/CKb2j42Ys3wmIi54bcGbJBCuD09jW6adGQgubnWt0
	 BI+cIagRCIj8IJ5lJklT3PRG5MSNpt+BKE/ss1O5LnQVrvYn+2bYPnTjf50hPrtIa7g9+
	 EbbLhzmNsPv4MErKdv59fBY/xiPiHX8mzvWH9tZ4gJvd1QTy1+DRyqxF5KFobafmbFWB1
	 wO5FyhI6rG/06rDMeDxWYuYy+321eI6R7OYK0JAMrCc9UORnokwYJ8P6xRhqPSlJuv1Rq
	 o5tqy0gGUlZY59HX81bDbtNyqQtTHM/mEZkxYKGHRCwxKIjrqznE3c8utabS6axBMAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWO4Rg39;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B062F606A330
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 15:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B062F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWO4Rg39
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so364354a12.0
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 07:56:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797090990; cv=none;
        d=google.com; s=arc-20260327;
        b=rGov5gFpUJVZNJqnZaFAzWFelANmICLw7nA+CIqAm8yuukS4M1CdkaylTP96pu+HuA
         v8oI2voicOcG9+kCs+/rZ/Sm8fD1TvdCc/BJvvTdfm+1FNlKLDY7Ku1ZnEl89EE3lc+m
         y19/yO70estdJl3uI3duCjexgvt2mWZjGbyw35JIMLDkRYqyFn1N1mZKTInZDVa2Bk8e
         AKZH83+1mOTQepXZ3vPrXzRE0s9I2onwlReVd1hbeQp6hgXb0TvI/1Y7y0/To599Myof
         7uE4pVq/1ZVdCAlCN4wFCQMMvixpIZRHvBj+JpkFNLX9dzuIL9UgpwBgF57uLUeauR5i
         ydvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xVMvsr1/mecpuRzgczQikb6Nq9kRxXsaRa4xM+1O8j4=;
        fh=8y+uKr3/9y5f1aXAoF+MGdX9/VSV3ogB03ijWna7nSU=;
        b=SSwSC1LsOyZ6fB5c8t6Ueaj78xRWTDrVXW6EYn7OCOJMDJUX0JujPlECjvHYd0D3hY
         BHLLXNx4lZioquy1weIik0SQLY/TsictAlGgEXQCHUX0+ioXXMqbJFNtKj2foVQJZfsj
         ydMHhNsVoqWB+pFhXJWwzzovNp9iAK6SR/KqL5qbVbEqToVaUkMtDMnEP+Jt91thCBVJ
         r+2uCo5QHweq6FEep0ByTRi4GsmgO4VGBswrMcgLQN6cfElNlRBgGT+zJJK8NSpm/0JG
         +50MexbanjtAJFj+6Fh3J0xYrQBevTmCPV7I6KFYfhg2VC7T8wXMVN0AncdPxcP0EpBP
         q/Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090990; x=1797695790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xVMvsr1/mecpuRzgczQikb6Nq9kRxXsaRa4xM+1O8j4=;
        b=mWO4Rg3987BRmmoLMWObs1XlEqB94kx2BAbbu4ad08pxCTWpCG4NY6ZL8vZrDmwM8T
         Syp8DPSqSwWFD6H55GQPHuP+WO5BaBio7urBdEDcNX1dlH4zOZ3PC/r5nliPU7p52Ndn
         64rnfSaSFvkRM01MlLTydcYbYAIzId9vQ2mzkZrg1zjpIVAxZZ8DlnnQQqJPkPMuiNqI
         u2lEE/D0XkXdCQg8JmLopI/DoNdD8POq6rx1vF3gp1ZSiSZQROjGbW4frWCp582jpmc/
         dqZn5ZYiGfI9lxORCgICchoaw469PZQbgCSQlEWd+cSssg8WGBl6O142QnrZP180CKlY
         GUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090990; x=1797695790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVMvsr1/mecpuRzgczQikb6Nq9kRxXsaRa4xM+1O8j4=;
        b=iVHPoReHuzYUNCsL+cdLMQoHmhZR3PbSQEUyNqdukoDvPhdZLyQOZlc7/h9yeUm5A6
         a0oS/6Jlc7Eke/pQflxf56T9tAOVehdYystsvEu1kpsTmp2qqcZSKTkUaF+QHYMPfLZX
         7CfoN3VUy5pFkWHhP6mXJYjntlR5f5KQeM7RJ18xHRIjAkcI/iJ0S5OtFgzJnIXNRDk+
         sajUceF+ablRZQ2/Ishpg8ax7MfHQ+IdUknGByW6n6qzShK4acQAGlWjpkIRHQNPWaH8
         gfb0OF9kLNp8iGJRTMT2bjVAHK6BPuQ+eo4xSKhf/m4X8S8nxso8Ut2nTUgiG1wICnnm
         vwPQ==
X-Forwarded-Encrypted: i=1; AL+hErG4wwzsLrxGBCRtMuIXxhtz6+ovKH3FnNNUow8yMnEYvfDgJj8GzZDczdQvRMT2pSxrVw1TjfadGVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfLH/tkEoQp1uQHME/4CIN8Epk4T1AuOtT2QOpl3Jx27IjQV2l
	bOi8/LUb62CfT94Be12Ct4nPDXscO9dMY8MmrWmJmPGjiXEl0SATSjgoQvxJfQACYb5qWkThhgV
	GAa07zzGDULRIFPcUOdb/Ty2WhgjQSJU=
X-Gm-Gg: AZFdTZdaYppa4HEDDXeYPMTVbZWyeTmVrG2NO4Ki9pvO/5xSWsJuJ7PZm9CM5K1fKPg
	jcAwFWJotgw0SVmQqfJ3w+wEWqSTPM+5Ax3MU/52QOr8tGXGHDpDQC4A1egCgqEPkr5G1snEOcB
	RL242rgclnjS2Rdylx5SWmOhd34TvhKZZWPOTsTCTw7Axw7TZgJf0B5jBV6f9UTXXr5dqdj9wbA
	QIKJIhKZAgXXQ/FT6HwgnYhPMf/MKDyKVb7PZz4xMrwjSwQDP7ydF0GejRHPbVMQaa3/kg0QQXs
	9766msya1h508hm9DwUOwM4WNY6l4rfhH3rBM0MahK9EB0VJIriUtjBu6zfnEJhrxhe0oSnMwX9
	/fkE4O+8DkePQUNzEQRaeTuZ7/xBMMVbkeG7c4VOxK2LcYROqC3Qj4TqwA2HMhq3Rfr+dmQ==
X-Received: by 2002:a05:6402:c891:10b0:6bd:2ed4:d0fd with SMTP id
 4fb4d7f45d1cf-6c36c954667mr564969a12.26.1797090989704; Sat, 12 Dec 2026
 07:56:29 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-13-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-13-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:56:18 +0100
X-Gm-Features: Aa3M54rmxaXufvGecwlUgQVltgdkmkGeVdLejKuzAoetOspaszhWeBnCnaVEkOA
Message-ID: <CAOQ4uxgPwtO_j+zs_WgzdVhdkrzWXuwpkEZSpjUTK+h70eeJag@mail.gmail.com>
Subject: Re: [PATCH v8 12/12] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add documentation for the fileattr API.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v8 changes:
> - flag table:
>   - improve legend, add RO/M which will be used for the future MAYSHARE
>     xflag;
>   - make legend normal text instead of a note;
>   - add note that any xflag may be writable when using masks, according
>     to filesystem capabilities;
>   - improve language and clarity of flag descriptions;
>   - re-order *INHERIT flags to be right above their normal counterparts,
>     mirroring PROJID;
> - improve language of [#rw0] note;
> - add nested bullet point list for what to do when adding xflag counterpa=
rts
>   of flags and mention also updating the fill_* helpers;
> - change "host namespace" to "initial user namespace" in -EINVAL cases;
> - punctuation fixes.
>
> v7 changes:
> - correct FILESTREAM description (it's settable also on files);
> - correct FS_EXTENT_FL ro/rw status for SETFLAGS;
> - improve PROJID note to also include fsx_projid, since that's the name
>   of the field for fsxattr;
> - add get_only_masks note on file_getattr() description;
> - improve wording and add flag table reference in description of how
>   filesystems can handle flags (the sentence under the fill_* helper
>   signatures);
> - improve locking description;
> - add detail of how file_[gs]etattr behave on missing ->fileattr_[gs]et()=
;
> - add note to specify rw_mask =3D=3D 0 behaviour in file_setattr() summar=
y;
> - update filesystem contract to explain that ->fileattr_set() can
>   receive rw_mask =3D=3D 0 because of RMW no-op, i.e. setting the flags
>   exactly as they are already set on the inode. (this is the change
>   related to the ecryptfs fix, because ecryptfs' vfs_fileattr_get returns
>   masks when running on masks filesystems, but a chattr -d on a file
>   without d (no-op) makes vfs set rw_mask =3D=3D 0 during conversion, whi=
ch
>   gets passed to ecryptfs' fileattr_set and then rejected by the inner
>   vfs_fileattr_set).
> - (drop RVB because of these changes)
>
>
> v6 changes:
> - rename first table column from "Flag" to "Attribute" and add "Value
>   field" column;
> - clarify get_only_masks wording (rw and/or ro).
>
>  Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  20 +-
>  3 files changed, 509 insertions(+), 8 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
>
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 000000000000..d934a8167b8f
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,496 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Fileattr API
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Overview
> +=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The fileattr API provides a modern way to query and modify file attribut=
es and
> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)`=
) and
> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> +
> +The "file attributes" that this document refers to are an overlap of the=
 ones
> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. im=
mutable
> +or append-only). Not to be confused with "Extended attributes", which ar=
e
> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
> +
> +.. note::
> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> +
> +Userspace API Summary
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +struct file_attr is versioned by size:
> +
> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` fie=
lds,
> +  see :ref:`Masks <masks>` for more details.
> +
> +.. kernel-doc:: include/uapi/linux/fs.h
> +   :identifiers: file_attr
> +
> +.. _fileattr_flags:
> +
> +Flag Reference
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``FS_*=
_FL``
> +flags.
> +
> +Each ``FLAG`` name in the Attribute column corresponds to a ``FS_XFLAG_F=
LAG``
> +and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> +
> +The ``XFlag`` and ``Flag`` columns show how each flag can be handled,
> +respectively, through ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()`` and
> +``FS_IOC_[GS]ETFLAGS``:
> +
> +- ``RW``: Read-write.
> +- ``RO``: Read-only.
> +- ``RW/M``: Read-write, available *only* with :ref:`masks <masks>`.
> +- ``RO/M``: Read-only, available *only* with :ref:`masks <masks>`.
> +- ``-``: Not supported by that API.
> +
> +Filesystem support may still vary.
> +
> +.. note::
> +   With ``AT_FILEATTR_MASKS`` and on mask-aware filesystems, any XFlag c=
an be
> +   RW, provided the filesystem advertises it in ``fa_xflags_rw_mask``.
> +
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| Attribute             | XFlag     | Flag | Value field         | Descr=
iption and Constraints                      |
> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``IMMUTABLE``         | RW        | RW   | \-                  | Inode=
 cannot be modified. Requires               |
> +|                       |           |      |                     | ``CAP=
_LINUX_IMMUTABLE``.                         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``APPEND``            | RW        | RW   | \-                  | All w=
rites are append only. Requires             |
> +|                       |           |      |                     | ``CAP=
_LINUX_IMMUTABLE``.                         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``SYNC``              | RW        | RW   | \-                  | File =
writes and directory updates are            |
> +|                       |           |      |                     | synch=
ronous.                                     |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NOATIME``           | RW        | RW   | \-                  | Do no=
t update inode access time (atime).         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NODUMP``            | RW        | RW   | \-                  | Exclu=
de file from dump/backup utilities.         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``DAX``               | RW        | RW   | \-                  | Direc=
t Access (DAX) I/O (regular files and       |
> +|                       |           |      |                     | direc=
tories only); mutually exclusive with       |
> +|                       |           |      |                     | ``FS_=
XFLAG_VERITY``.                             |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``VERITY``            | RO        | RO   | \-                  | fs-ve=
rity enabled (set via                       |
> +|                       |           |      |                     | ``FS_=
IOC_ENABLE_VERITY`` ioctl).                 |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``CASEFOLD``          | RO        | RW   | \-                  | Case-=
insensitive lookups.                        |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``COMPR``             | RO        | RW   | \-                  | Compr=
essed file or directory.                    |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``ENCRYPT``           | RO        | RO   | \-                  | Encry=
pted file or directory.                     |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``PROJINHERIT``       | RW        | RW   | \-                  | Inher=
it project ID on newly created files        |
> +|                       |           |      |                     | (dire=
ctories only).                              |
> +|                       |           |      |                     | Updat=
es require ``init_user_ns``.                |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``PROJID``            | RW/M [#r]_| \-   | ``fa_projid`` [#r]_ | File =
has Project ID (``VER1``).                  |
> +|                       |           |      |                     | Updat=
es require ``init_user_ns``.                |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``RTINHERIT``         | RW        | \-   | \-                  | Inher=
it realtime bit on newly created files      |
> +|                       |           |      |                     | (dire=
ctories only; XFS).                         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``REALTIME``          | RW        | \-   | \-                  | Realt=
ime volume storage (regular files only;     |
> +|                       |           |      |                     | XFS).=
                                            |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``PREALLOC``          | RO        | \-   | \-                  | File =
has preallocated extents (XFS).             |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NOSYMLINKS``        | RW        | \-   | \-                  | Disal=
low creation of symlinks (directories       |
> +|                       |           |      |                     | only;=
 XFS).                                      |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``EXTSZINHERIT``      | RW        | \-   | ``fa_extsize``      | Inher=
it extent size allocator hint               |
> +|                       |           |      |                     | (dire=
ctories only; XFS).                         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``EXTSIZE``           | RW        | \-   | ``fa_extsize``      | Exten=
t size allocator hint (regular files only;  |
> +|                       |           |      |                     | XFS).=
                                            |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NODEFRAG``          | RW        | \-   | \-                  | Disab=
le filesystem defragmentation for file      |
> +|                       |           |      |                     | (XFS)=
.                                           |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``FILESTREAM``        | RW        | \-   | \-                  | Enabl=
e filestream allocator (XFS).               |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``COWEXTSIZE``        | RW        | \-   | ``fa_cowextsize``   | Copy-=
on-Write extent size allocator hint         |
> +|                       |           |      |                     | (regu=
lar files and directories only; XFS).       |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``CASENONPRESERVING`` | RO        | \-   | \-                  | Case =
of filenames not preserved.                 |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``HASATTR``           | RO        | \-   | \-                  | Inode=
 has extended attributes (XFS).             |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``SECRM``             | \-        | RW   | \-                  | Secur=
e deletion.                                 |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``UNRM``              | \-        | RW   | \-                  | Undel=
ete.                                        |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``DIRTY``             | \-        | RO   | \-                  | Dirty=
 (reserved for compression).                |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``COMPRBLK``          | \-        | RO   | \-                  | One o=
r more compressed clusters.                 |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NOCOMP``            | \-        | RW   | \-                  | Don't=
 compress.                                  |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``BTREE`` /           | \-        | RO   | \-                  | Btree=
 format / hash-indexed directory.           |
> +| ``INDEX``             |           |      |                     |      =
                                            |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``JOURNAL_DATA``      | \-        | RW   | \-                  | Journ=
aled file data (ext4).                      |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NOTAIL``            | \-        | RW   | \-                  | File =
tail should not be merged.                  |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``DIRSYNC``           | \-        | RW   | \-                  | Direc=
tory updates are synchronous (directories   |
> +|                       |           |      |                     | only)=
.                                           |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``TOPDIR``            | \-        | RW   | \-                  | Orlov=
 allocator hint to spread subdirectories    |
> +|                       |           |      |                     | acros=
s block groups (directories only).          |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``EXTENT``            | \-        | RW   | \-                  | Inode=
 uses extents (ext4).                       |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``NOCOW``             | \-        | RW   | \-                  | Do no=
t CoW file.                                 |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +| ``INLINE_DATA``       | \-        | RO   | \-                  | File =
data is stored inline in the inode.         |
> ++-----------------------+-----------+------+---------------------+------=
--------------------------------------------+
> +
> +.. [#r] The project ID can also be changed with ``FS_IOC_FSSETXATTR`` (o=
r
> +   file_setattr() without masks), by passing a modified ``fsx_projid`` /
> +   ``fa_projid`` directly, because only the ``FS_XFLAG_PROJID`` xflag wa=
s added
> +   in ``VER1``, while the project ID field was available before that.
> +
> +.. _masks:
> +
> +Masks
> +=3D=3D=3D=3D=3D
> +
> +In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` and
> +``fa_xflags_ro_mask`` fields, to enable its usage without needing a
> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATTR=
``
> +require.
> +
> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at_fl=
ags``
> +argument of file_getattr() / file_setattr(), otherwise the normal behavi=
our is kept.
> +
> +.. note::
> +   For filesystems that don't support masks (and for userspace without
> +   ``AT_FILEATTR_MASKS``), conversion between the two formats on set is =
handled
> +   by the VFS as described :ref:`below <conversion>`.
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
> +.. note::
> +   Transitional filesystems using ``get_only_masks`` only report masks o=
n
> +   get (so ``fa_xflags_rw_mask`` may be ``0`` while ``fa_xflags_ro_mask`=
` is
> +   populated) and behave like filesystems without mask support on set.
> +
> +.. caution::
> +
> +   Passing the result of file_getattr() directly into file_setattr()
> +   like this (e.g. in backup/sync workloads)::
> +
> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
> +
> +   is a change of behaviour compared to the unmasked APIs, where unsuppo=
rted
> +   flags were often silently dropped:
> +
> +   - on filesystems without mask support, file_getattr() returns
> +     ``fa_xflags_rw_mask =3D 0``, causing file_setattr() to fail with
> +     ``-EINVAL``;
> +   - on filesystems with mask support, file_getattr() returns all suppor=
ted
> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() tries t=
o set
> +     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``file2`=
`
> +     doesn't support all of them, instead of silently dropping them.
> +
> +   With masks, the program can inspect ``file2``'s masks first and decid=
e how
> +   to handle unsupported flags.
> +
> +On file_setattr()
> +-----------------
> +
> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes to
> +  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
> +  ``-EINVAL`` [#rw0]_.
> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmod=
ified.
> +- For boolean attributes:
> +
> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`=
`
> +    enables the feature.
> +  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the bit =
in
> +    ``fa_xflags`` disables the feature.
> +
> +- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEXTSI=
ZE``):
> +
> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags``=
 sets
> +    the attribute, taking the value from the corresponding field in the =
struct.
> +  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit in
> +    ``fa_xflags`` and setting the field value to ``0`` unsets/clears the
> +    attribute. If instead the field value is left non-zero, the request =
fails
> +    with ``-EINVAL``.
> +
> +- Validation:
> +
> +  - If the filesystem supports masks, requesting modification of any fla=
g not
> +    advertised in the filesystem's writable mask fails with ``-EOPNOTSUP=
P``.
> +  - If the filesystem does not support masks, requesting modification of=
 any
> +    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
> +
> +.. [#rw0]
> +   This only applies to originally masked requests, both from userspace =
and
> +   from in-kernel callers, and doesn't apply to converted masked request=
s. In
> +   these a ``fsx_xflags_rw_mask`` of ``0`` should be treated as a no-op =
as
> +   detailed in :ref:`Filesystem Contract for Masks <contract>`.
> +
> +Usage Examples
> +--------------
> +
> +See :manpage:`file_setattr(2)` for examples.
> +
> +Behaviour without ``AT_FILEATTR_MASKS``
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr() =
behave
> +in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
> +respectively.
> +
> +In-Kernel Filesystem Interface
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Filesystem Operations
> +---------------------
> +
> +Filesystems wanting to implement this API need to set the ``fileattr_get=
`` and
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
> +        bool has_masks:1;        /* Struct has valid masks */
> +        bool use_masks:1;        /* In-kernel callers need to set this t=
o use masks (set) */
> +        bool get_only_masks:1;   /* Transitional: fs supports rw/ro mask=
s on get, but wants an unmasked request on set */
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
> +    - get: hints from the caller indicating which attributes it intends
> +      to read, both may be ``true``.
> +    - set: indicates which attributes were filled by the caller (``flags=
`` vs.
> +      ``fsx_xflags``/``fsx_*``).  Syscalls/ioctls only set one, in-kerne=
l
> +      callers reusing the result of a ``->fileattr_get()`` may pass both=
.
> +      Masked requests always have ``fsx_valid =3D true`` and
> +      ``flags_valid =3D false``.
> +
> +``has_masks``
> +    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask`` =
contain
> +    valid masks.
> +
> +``use_masks``
> +    Indicates whether the set request uses mask semantics (the in-kernel
> +    equivalent of ``AT_FILEATTR_MASKS``).
> +
> +``get_only_masks``
> +    Transitional flag indicating that the filesystem supports reporting
> +    ``fsx_xflags_rw_mask`` and/or ``fsx_xflags_ro_mask`` on get, but sti=
ll
> +    expects unmasked input in ``->fileattr_set()``.  If a filesystem wan=
ts to
> +    accept masks on set it **must** make sure all of its writable ``FS_*=
_FL``
> +    flags have ``FS_XFLAG_*`` counterparts, otherwise ``FS_IOC_SETFLAGS`=
` will
> +    fail when setting a flag without an xflag counterpart.
> +
> +.. _contract:
> +
> +Filesystem Contract for Masks
> +-----------------------------
> +
> +When a filesystem accepts masks on ``->fileattr_set()``:
> +
> +- ``fsx_xflags_rw_mask`` is validated by the VFS against the ``rw_mask``
> +  returned by ``->fileattr_get()``.
> +- ``fsx_xflags`` is clamped to only contain bits within ``fsx_xflags_rw_=
mask``.
> +- For ``AT_FILEATTR_MASKS`` calls:
> +
> +  - ``fsx_*`` value fields are ``0`` unless enabled in ``fsx_xflags``.
> +
> +- For unmasked calls converted by fileattr_set_to_masks():
> +
> +  - Unchanged ``fsx_*`` fields won't be in ``fsx_xflags_rw_mask`` and ar=
e
> +    preserved (or ``0`` for ``FS_IOC_SETFLAGS``).
> +  - If the caller wanted to do a no-op, i.e. it passed the same flags th=
at were
> +    already present on the inode, ``fsx_xflags_rw_mask`` will be ``0`` w=
hen it
> +    arrives at ``->fileattr_set()``, so filesystems should treat this ca=
se as a
> +    no-op instead of rejecting it.
> +
> +- After validation and (if necessary) conversion, the VFS passes the res=
ulting
> +  struct file_kattr to ``->fileattr_set()`` with ``has_masks =3D true``,
> +  ``fsx_valid =3D true``, and ``flags_valid =3D false``.
> +- The filesystem should validate the request with fileattr_fsx_masks_ok(=
)
> +  and must modify **only** the attributes selected in ``fsx_xflags_rw_ma=
sk``.
> +
> +VFS Helpers
> +-----------
> +
> +When implementing ``->fileattr_get()``, filesystems can populate struct
> +file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags():=
:
> +
> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> +
> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> +
> +This way filesystems can handle flags internally either as ``FS_*_FL`` f=
lags or
> +``FS_XFLAG_*`` xflags and let the VFS translate the flags with counterpa=
rts,
> +as listed in the :ref:`Flag Reference <fileattr_flags>`.
> +
> +New and mask-aware drivers should use fileattr_fill_xflags() and set
> +``fa->has_masks =3D true`` along with their supported masks, while
> +``FS_*_FL``-only drivers use fileattr_fill_flags().
> +
> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
> +xflags in ``->fileattr_set()`` using fileattr_has_fsx(). Drivers using
> +``FS_XFLAG_*`` can validate supported xflags and values with
> +fileattr_fsx_ok() or against allowed masks with fileattr_fsx_masks_ok():=
:
> +
> +    bool fileattr_has_fsx(const struct file_kattr *fa);
> +
> +    bool fileattr_fsx_ok(const struct file_kattr *fa, const u32 supporte=
d);
> +
> +    bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                               const u32 allowed_rw,
> +                               const u32 allowed_ro);
> +
> +See :ref:`Flag Reference <fileattr_flags>` for the ``FS_*_FL`` to
> +``FS_XFLAG_*`` translation mapping.
> +
> +.. _conversion:
> +
> +VFS Conversion Helpers
> +----------------------
> +
> +With fileattr_set_convert(), the VFS bridges differing caller and driver
> +capabilities automatically using the inode's current attributes retrieve=
d via
> +vfs_fileattr_get():
> +
> +- fileattr_set_to_masks(): Converts non-masked requests (``FS_IOC_SETFLA=
GS``,
> +  ``FS_IOC_FSSETXATTR``, file_setattr() without ``AT_FILEATTR_MASKS``, o=
r
> +  in-kernel callers with ``use_masks =3D false``) to a masked request wh=
en
> +  targeting a filesystem that accepts masks on set.
> +- fileattr_set_from_masks(): Converts masked requests (file_setattr() wi=
th
> +  ``AT_FILEATTR_MASKS``) to unmasked format when targeting a
> +  filesystem that doesn't accept masks on set.
> +- flags_to_xflags() / xflags_to_flags(): Convert between ``FS_XFLAG_*`` =
xflags
> +  and ``FS_*_FL`` flags.
> +
> +Adding New Flags
> +----------------
> +
> +When adding new xflags or value attributes:
> +
> +- New flags should target the ``VER1+`` syscall API (``FSX_FILEATTR_MASK=
``)
> +  only, keeping ``FSX_FSXATTR_MASK`` and ``FSX_RDONLY_MASK`` frozen exce=
pt
> +  when exposing xflag counterparts for existing ``FS_*_FL`` flags.
> +- When adding a ``FS_XFLAG_*`` counterpart to a ``FS_*_FL`` flag:
> +
> +  - add it to ``FSX_COMMON`` / ``FS_COMMON_FL`` *only* if it has the sam=
e
> +    read-only / read-write behaviour across both ``FS_IOC_SETFLAGS`` and=
 the
> +    xflags APIs [#excomm]_,
> +  - add the counterpart to the :ref:`table above <fileattr_flags>` and m=
ove the
> +    line up so it's grouped with the other flags with counterparts,
> +  - add the conversion code in fileattr_fill_flags() and
> +    fileattr_fill_xflags().
> +
> +- Filesystems that only want to report new read-only flags on get withou=
t
> +  converting ``->fileattr_set()`` to masks have to change their
> +  ``->fileattr_get()`` so that it:
> +
> +  - sets ``has_masks =3D true``,
> +  - sets ``get_only_masks =3D true``,
> +  - sets the xflag bit(s) they want to report as read-only in
> +    ``fsx_xflags_ro_mask``.
> +
> +.. [#excomm] For example ``FS_XFLAG_CASEFOLD`` and ``FS_XFLAG_COMPR``, w=
hich
> +   are writable via ``FS_IOC_SETFLAGS`` but read-only in xflags, must no=
t be
> +   added to ``FSX_COMMON``.
> +

Apart from some comments I gave on v7 off list before v8 followed too
shortly after,
please rebase on my fixes branch [1], which will make make some awkward phr=
ases
in the doc simpler:
  - the flags_valid/fsx_valid text ("get: hints from the caller=E2=80=A6") =
is wrong now
    on get they say which API the filesystem filled, and want_fsx is
the caller's API;
  - the "add to FSX_COMMON only if=E2=80=A6" rule and the [#excomm] footnot=
e go away;
  - "VFS Helpers" should state the ->fileattr_get() contract: fill one
API, set its selector, and the VFS translates;
  - the flag table rows for CASEFOLD, COMPR and ENCRYPT should match the fi=
xes.

As I wrote before, let's do a few review rounds on github before
spamming everyone
with v9. In github, I would also love to see how all this comes
together with a ro MAYSHARE
and ro/rw BTIME flag POCs in the code as well as in the doc.

If the work on this series was good, then both POCs should seem quite
trivial for
review, at least for the vfs parts.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
