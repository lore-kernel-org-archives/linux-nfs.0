Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336438;
	b=SijWvE/kVoQVkBkTAcEVkq2OeuHlxHkh7CbXzp4gF/I31Eqxpvh3+A93uO+U+XhZBfRM
	 1mSdTOdQK7attUg8svdV1g3PgGHaDgNKRFIEPhmr+m+WkIw+mX45VE+Rq/ovfVce0f/RP
	 m70h++vSbOktxE34N+yFMNG4Ws0KQb1g+3jwh5JDHjWZ7OdVlQVhQg9Vi8q5INAy2Rrlk
	 K5flG8IFKbzu1freqDC7r8z6kTq7eJq07P+1rEo0MACkII7eSbCCJjBPRXg1e47aamR4j
	 uFHbojKHCQgtI2RNDjcJuQ5bMl/itNGTdX/G0snSY0RR7XW5NWGSaD2NRxvaO8GsA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=xpx8dPs8uS6Wlu0bAiuRMDxmjOnEc0c3V/BzVrntFgg=;
	b=ySsCWQL+ljiM8ZhjvlNKnhuxFOJMes8btQtV8ds1M6bhyayIQPbfFp/JThbH6pG6lHv3
	 7ry0/+cxHThoeU9wNx3MxG9MH+gaIL4FOk1d9vFnm/gik+Pczdxnq0H1phv3ZbyrUQbqX
	 Vz9iX8eYaoxuesTLWvwHzaLECfH21lstisZqCQZ6Zb4TaRHdsoNvWtVzJ3Jyts6mf+/H0
	 qAWNpFU/VvE8JusI0bk9Hn0ywrAN+eu2BcZPwYSn20j1VJWAetQ3kp4SDc7PXyubnP5qW
	 sAbFsndnx+oPkIA8CEZp6nwRTbPhB4La7CZuBvvqd8/x76+0BQwVeQWNwfmJaBNPuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmV5UCBy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5081D606A335
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5081D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmV5UCBy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so266177f8f.2
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 14:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336436; x=1796941236; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xpx8dPs8uS6Wlu0bAiuRMDxmjOnEc0c3V/BzVrntFgg=;
        b=gmV5UCByAKlRUWmO5codIID8QrJ0eMFr9odqtcJY3iT0zcMDgsSJQXLGAyfE2oPWp0
         /nxn2zEK4CVjtH+gtuCG8td0eROT3VSalTgU45DAQJhzhTv5sD1JljL/xvI88arfYxH7
         k8uNtOCWQRmZtdWrs1WSF6Se1iyBSpVBCjk37BPfqfzVcMJSNigbuFtEmEGnbmg80S4B
         96YcfOLyHyRJr2UUiQ9JXbRLGHVMGayUOtBr4Vc447Mqa+6MIuRmrGHNKLu9DdhRUeEm
         Yb4reMBQRrZ6f3knBHp6fN7Qq2KGsxLowyerT4y/3newWh3lYlpK5M9WGCXds8XtlDee
         wwfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336436; x=1796941236;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xpx8dPs8uS6Wlu0bAiuRMDxmjOnEc0c3V/BzVrntFgg=;
        b=uNRJZeRVcTiVkESPsGrxu6evyYr+dHnGtuhC2JVKYS5IjSplyuoClYAxAAHlOt8bi8
         JxfKYKOltGca82FYln6v4fx0aiNepusHtlQ7lOCl0NxyF950vfUelrxPXCv1pyccW/jn
         mVia06mGTSCzZLU/sBI/KXjtw33+2ekzjgO/vfQ4Lw7GTzHdoT7UJIquzIgZC/0Z6u0V
         yqZrFX0oIA1yv+fHrBq3TJWfosbYKdN9ihLk/7OCZ7IOQXVGLncOBgN3U/9qojlynhh0
         eCdzWRZoBHHx1DcHznFWWAHVRtvWry9C5CMof6sdR4OEPVmIsIFA2MSe3705Ci++kRdT
         Xj+A==
X-Forwarded-Encrypted: i=1; AL+hErHIOkQ0J3yZnClXMgOa76mIw49caDSY373sIusS9ODqDNBhUROh+qVrYoxUrR8MhrGzqvMJZ47ssOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tji3RZyT2aCRJ70OOJQJa9yxWh5+IL0W5D9QmmIv7tkHbErkc
	ANPOfdN0tPGx3rDWyOn0WyrpEFIeDdVGGGa7mCDqiPWbYpgv31jQOkup
X-Gm-Gg: AZFdTZdtkS4mo6tGYQ1uCR7zoYRNpv4yJFILJhgcioU8k8HTxG8mi8EMUeYRVCE6bI2
	ISiPamPpsWvr97k7QYGeWUS5MB6BFSCg4bO4no/fuHnTFN/Gnknsc/PXSBs6wS2ZLIZ8qkSSVEH
	EvzZm71bhGYIMCIctmvbaqU0gn04GCJW/b3ApB7+/8a0rYee1r3o3EaF18w8OoYNA8QxE9dvav5
	GsC+odCgei0NH6Y2NbvETZd0qmT2pyfPgaulgjnk1CLeJkC9yNG3KwZyrKb2g3XcbjLR9k9yNKH
	zNY8QrRh3rdrASPAQe6Fd7qHEvB8trfVDd6te4bbxXzbMkoOZ6K+IX9MSJk31wVWgGHpz7LSwHN
	/qf8L7luTaAXaD0Hsq5ueSbpqDBq90iOvCrU/6T0m5y6MZXSoK6A9XmgaQ2W1fUCtxpzvLPDwGF
	1VMnmewFvr2jw61KO5NHgRkrqubBw3OSugqKDnaepFnxuhnLNw0dD+qZAtsv8LwmuruZ6dkCaci
	7MbUN3dC5ky8qj0m+p0bvYMVSMbMLOQ4pdWeMVptMvEHHx+oyfa/x4qD7Z7l/fo3gl0vXlbsBgM
	H6Zgu0VmjsWNLa+Hru/TonHMig==
X-Received: by 2002:a05:6000:29c3:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4d1ec72992cmr245561f8f.54.1796336435363;
        Thu, 03 Dec 2026 14:20:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm1554600f8f.25.2026.12.03.14.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:20:34 -0800 (PST)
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
 boundary=e0211941fdfeff6d2ed992bbd262c52e23b4e338627ed69431dacb12da43;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:20:32 +0100
Message-Id: <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
In-Reply-To: <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>

--e0211941fdfeff6d2ed992bbd262c52e23b4e338627ed69431dacb12da43
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Add documentation for the fileattr API.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  Documentation/filesystems/fileattr.rst | 469 +++++++++++++++++++++++++
>>  Documentation/filesystems/index.rst    |   1 +
>>  Documentation/filesystems/vfs.rst      |  19 +-
>>  3 files changed, 481 insertions(+), 8 deletions(-)
>>  create mode 100644 Documentation/filesystems/fileattr.rst
>>
>> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/file=
systems/fileattr.rst
>> new file mode 100644
>> index 000000000000..ee47ae2c9447
>> --- /dev/null
>> +++ b/Documentation/filesystems/fileattr.rst
>> @@ -0,0 +1,469 @@
>> +.. SPDX-License-Identifier: GPL-2.0
>> +
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +Fileattr API
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +Overview
>> +=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +The fileattr API provides a modern way to query and modify file attribu=
tes and
>> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
>> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)=
`) and
>> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
>> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
>> +
>> +The "file attributes" that this document refers to are an overlap of th=
e ones
>> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. i=
mmutable
>> +or append-only). Not to be confused with "Extended attributes", which a=
re
>> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
>> +
>> +.. note::
>> +    For usage by userspace, see :manpage:`file_getattr(2)`,
>> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
>> +
>> +Userspace API Summary
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +struct file_attr is versioned by size:
>> +
>> +- ``VER0``: The base structure, equivalent to struct fsxattr.
>> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` fi=
elds,
>> +  see :ref:`Masks <masks>` for more details.
>> +
>> +.. kernel-doc:: include/uapi/linux/fs.h
>> +   :identifiers: file_attr
>> +
>> +.. _fileattr_flags:
>> +
>> +Flag Reference
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +This is the full list of currently implemented xflags.
>> +
>> +.. note::
>> +   In the Mode column, "RO/RW" means that the flag is read-only via the=
 xflags
>> +   APIs (``FS_IOC_FSSETXATTR`` and file_setattr()), while some filesyst=
ems
>> +   allow modifying its ``FS_*_FL`` counterpart via ``FS_IOC_SETFLAGS``.
>> +
>> +   "RW" means the flag is writable via file_setattr() (and via
>> +   ``FS_IOC_FSSETXATTR`` / ``FS_IOC_SETFLAGS`` where applicable), and "=
RO"
>> +   means it is read-only across all fileattr userspace APIs. Filesystem=
 support
>> +   may still vary.
>> +
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| Flag Macro                     | Hex Value  | Mode   | Description an=
d Constraints                           |
>> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=
=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
>> +| ``FS_XFLAG_REALTIME``          | 0x00000001 | RW     | Realtime volum=
e storage (XFS).                        |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_PREALLOC``          | 0x00000002 | RO     | File has preal=
located extents.                        |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_IMMUTABLE``         | 0x00000008 | RW     | Inode cannot b=
e modified. Requires                    |
>> +|                                |            |        | ``CAP_LINUX_IM=
MUTABLE``.                              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_APPEND``            | 0x00000010 | RW     | All writes app=
end only. Requires                      |
>> +|                                |            |        | ``CAP_LINUX_IM=
MUTABLE``.                              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_SYNC``              | 0x00000020 | RW     | File writes ar=
e synchronous.                          |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_NOATIME``           | 0x00000040 | RW     | Do not update =
inode access time (atime).              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_NODUMP``            | 0x00000080 | RW     | Exclude file f=
rom dump/backup utilities.              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_RTINHERIT``         | 0x00000100 | RW     | Inherit realti=
me bit on newly created files           |
>> +|                                |            |        | (directories o=
nly).                                   |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_PROJINHERIT``       | 0x00000200 | RW     | Inherit projec=
t ID on newly created files             |
>> +|                                |            |        | (directories o=
nly).                                   |
>> +|                                |            |        | Updates requir=
e ``init_user_ns``.                     |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_NOSYMLINKS``        | 0x00000400 | RW     | Disallow creat=
ion of symlinks (directories only).     |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_EXTSIZE``           | 0x00000800 | RW     | Extent size al=
locator hint (regular files only).      |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_EXTSZINHERIT``      | 0x00001000 | RW     | Inherit extent=
 size allocator hint                    |
>> +|                                |            |        | (directories o=
nly).                                   |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_NODEFRAG``          | 0x00002000 | RW     | Disable filesy=
stem defragmentation for file.          |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_FILESTREAM``        | 0x00004000 | RW     | Enable filestr=
eam allocator (directories only; XFS).  |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_DAX``               | 0x00008000 | RW     | Direct Access =
(DAX) I/O (regular files and            |
>> +|                                |            |        | directories on=
ly); mutually exclusive with            |
>> +|                                |            |        | ``FS_XFLAG_VER=
ITY``.                                  |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_COWEXTSIZE``        | 0x00010000 | RW     | Copy-on-Write =
extent size allocator hint              |
>> +|                                |            |        | (regular files=
 and directories only).                 |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_VERITY``            | 0x00020000 | RO     | fs-verity enab=
led, read-only (set via verity ioctl).  |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO/RW  | Case-insensiti=
ve lookups.                             |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO     | Case not prese=
rved in directory lookups.              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW     | Project ID val=
ue flag (VER1).                         |
>> +|                                |            |        | Updates requir=
e ``init_user_ns``.                     |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO/RW  | Compressed fil=
e flag.                                 |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO     | Encrypted file=
 flag (fscrypt). Read-only.             |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_HASATTR``           | 0x80000000 | RO     | Inode has exte=
nded attributes. Read-only.             |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +
>> +
>> +.. _masks:
>> +
>> +Masks
>> +=3D=3D=3D=3D=3D
>> +
>> +In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` and
>> +``fa_xflags_ro_mask`` fields, to enable its usage without needing a
>> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATT=
R``
>> +require.
>> +
>> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at_f=
lags``
>> +argument of file_getattr() / file_setattr(), otherwise the normal behav=
iour is kept.
>> +
>> +.. note::
>> +   For filesystems that don't support masks (and for userspace without
>> +   ``AT_FILEATTR_MASKS``), conversion between the two formats on set is=
 handled
>> +   by the VFS as described :ref:`below <conversion>`.
>> +
>> +On file_getattr()
>> +-----------------
>> +
>> +- If the filesystem supports mask reporting, file_getattr() populates
>> +  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this i=
node,
>> +  and ``fa_xflags_ro_mask`` with all read-only xflags it supports repor=
ting.
>> +- If the filesystem does not support masks, file_getattr() sets to ``0`=
`
>> +  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
>> +
>> +.. caution::
>> +
>> +   Passing the result of file_getattr() directly into file_setattr()
>> +   like this (e.g. in backup/sync workloads)::
>> +
>> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
>> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
>> +
>> +   is a change of behaviour compared to the old RMW APIs, where unsuppo=
rted
>> +   flags were often silently dropped:
>> +
>> +   - on filesystems without mask support, file_getattr() returns
>> +     ``fa_xflags_rw_mask =3D 0``, causing file_setattr() to fail with
>> +     ``-EINVAL``;
>> +   - on filesystems with mask support, file_getattr() returns all suppo=
rted
>> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() tries =
to set
>> +     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``file2=
``
>> +     doesn't support all of them, instead of silently dropping them.
>> +
>> +   With masks, the program can inspect ``file2``'s masks first and deci=
de how
>> +   to handle unsupported flags.
>> +
>> +On file_setattr()
>> +-----------------
>> +
>> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes t=
o
>> +  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
>> +  ``-EINVAL``.
>> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmo=
dified.
>> +- For boolean attributes:
>> +
>> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags=
``
>> +    enables the feature.
>> +  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the bit=
 in
>> +    ``fa_xflags`` disables the feature.
>> +
>> +- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEXTS=
IZE``):
>> +
>> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`=
` sets
>> +    the attribute, taking the value from the corresponding field in the=
 struct.
>> +  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit in
>> +    ``fa_xflags`` and setting the field value to ``0`` unsets/clears th=
e
>> +    attribute. If instead the field value is left non-zero, the request=
 fails
>> +    with ``-EINVAL``.
>> +
>> +- Validation:
>> +
>> +  - If the filesystem supports masks, requesting modification of any fl=
ag not
>> +    advertised in the filesystem's writable mask fails with ``-EOPNOTSU=
PP``.
>> +  - If the filesystem does not support masks, requesting modification o=
f any
>> +    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
>> +
>> +Usage Examples
>> +--------------
>> +
>> +See :manpage:`file_setattr(2)` for examples.
>> +
>> +Behaviour without ``AT_FILEATTR_MASKS``
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr()=
 behave
>> +in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
>> +respectively.
>> +
>> +In-Kernel Filesystem Interface
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>> +
>> +Filesystem Operations
>> +---------------------
>> +
>> +Filesystems wanting to implement this API, need to set the ``fileattr_g=
et`` and
>> +``fileattr_set`` functions in ``struct inode_operations``:
>> +
>> +.. code-block:: c
>> +
>> +    struct inode_operations {
>> +        ...
>> +        int (*fileattr_get)(struct dentry *dentry, struct file_kattr *f=
a);
>> +        int (*fileattr_set)(const struct mnt_idmap *idmap, struct dentr=
y *dentry,
>> +                            struct file_kattr *fa);
>> +        ...
>> +    };
>> +
>> +Internal Structure: struct file_kattr
>> +-------------------------------------
>> +
>> +Defined in ``<linux/fileattr.h>``:
>> +
>> +.. code-block:: c
>> +
>> +    struct file_kattr {
>> +        u32  flags;              /* FS_*_FL legacy flags */
>> +        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
>> +        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / fl=
ags to set (set) */
>> +        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) */
>> +        u32  fsx_extsize;        /* Extent size hint */
>> +        u32  fsx_nextents;       /* Extent count */
>> +        u32  fsx_projid;         /* Project ID */
>> +        u32  fsx_cowextsize;     /* CoW extent size hint */
>> +        bool flags_valid:1;      /* Legacy flags valid */
>> +        bool fsx_valid:1;        /* Modern xflags valid */
>> +        bool has_masks:1;        /* Struct has valid masks */
>> +        bool use_masks:1;        /* Set request uses masks (AT_FILEATTR=
_MASKS) */
>> +        bool get_only_masks:1;   /* Transitional: fs supports ro_mask o=
n get, RMW on set */
>> +    };
>> +
>> +Fields of struct file_kattr have the same semantics as their user-facin=
g
>> +counterparts in struct file_attr above.
>> +In addition, struct file_kattr has:
>> +
>> +``flags``
>> +    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` and =
``FS_IOC_SETFLAGS``.
>> +
>> +``flags_valid`` / ``fsx_valid``
>> +    Selector indicating whether the field to be used is ``flags`` or
>> +    ``fsx_xflags``. They should be treated as mutually exclusive.
>
> Not accurate. On get they are hints, and on set both may be true (e.g. ks=
mbd).
> Please describe what each means on get and on set.

Ah, yes, will do.

>> +
>> +``has_masks``
>> +    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask``=
 contain
>> +    valid masks.
>> +
>> +``use_masks``
>> +    Indicates whether the set request uses mask semantics (the in-kerne=
l
>> +    equivalent of ``AT_FILEATTR_MASKS``).
>
> Please describe the contract for a filesystem that accepts masks in set:
> what it receives (only bits within fsx_xflags_rw_mask, value fields zero =
unless
> selected, flags_valid false) and that it must change only what rw_mask se=
lects.

Yes, right, will add.

>> +
>> +``get_only_masks``
>> +    Transitional flag indicating that the filesystem supports ``fsx_xfl=
ags_ro_mask``
>> +    on get, but still expects unmasked RMW input in ``->fileattr_set()`=
`.
>
> Please document the rule that a filesystem should accept masks on set
> only after all of its writable FS_*_FL flags have xflag counterparts,
> because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> EOPNOTSUPP. Until then, use get_only_masks.

Right, that's what I was missing about get_only_masks (since I mentioned
it only in the "adding new flags" part, I had a hunch I missed something).

>> +
>> +VFS Helpers
>> +-----------
>> +
>> +When implementing ``->fileattr_get()``, filesystems can populate struct
>> +file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags()=
::
>> +
>> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>> +
>> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>> +
>> +This way filesystems can handle flags internally either as ``FS_*_FL`` =
flags or
>> +``FS_XFLAG_*`` xflags and let VFS translate the common ones (defined in
>> +``FS_COMMON_FL`` / ``FSX_COMMON``).
>> +
>> +New and mask-aware drivers should use fileattr_fill_xflags() and set
>> +``fa->has_masks =3D true`` along with their supported masks, while
>> +``FS_*_FL``-only drivers use fileattr_fill_flags().
>> +
>> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
>> +xflags in ``->fileattr_set()`` using fileattr_has_fsx(), while
>> +mask-aware drivers can validate against their allowed xflags masks with
>> +fileattr_has_invalid_fsx_masks()::
>> +
>> +    bool fileattr_has_fsx(const struct file_kattr *fa);
>> +
>> +    bool fileattr_has_invalid_fsx_masks(const struct file_kattr *fa,
>> +                                        const u32 allowed_rw,
>> +                                        const u32 allowed_ro);
>> +
>> +The table below lists all ``FS_*_FL`` and ``FS_XFLAG_*`` flags and thei=
r
>> +corresponding translations:
>> +
>> ++------------------------+--------------------------------+
>> +| ``FS_*_FL``            | ``FS_XFLAG_*``                 |
>> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+
>> +| ``FS_IMMUTABLE_FL``    | ``FS_XFLAG_IMMUTABLE``         |
>> ++------------------------+--------------------------------+
>> +| ``FS_APPEND_FL``       | ``FS_XFLAG_APPEND``            |
>> ++------------------------+--------------------------------+
>> +| ``FS_SYNC_FL``         | ``FS_XFLAG_SYNC``              |
>> ++------------------------+--------------------------------+
>> +| ``FS_NOATIME_FL``      | ``FS_XFLAG_NOATIME``           |
>> ++------------------------+--------------------------------+
>> +| ``FS_NODUMP_FL``       | ``FS_XFLAG_NODUMP``            |
>> ++------------------------+--------------------------------+
>> +| ``FS_DAX_FL``          | ``FS_XFLAG_DAX``               |
>> ++------------------------+--------------------------------+
>> +| ``FS_PROJINHERIT_FL``  | ``FS_XFLAG_PROJINHERIT``       |
>> ++------------------------+--------------------------------+
>> +| ``FS_VERITY_FL``       | ``FS_XFLAG_VERITY``            |
>> ++------------------------+--------------------------------+
>> +| ``FS_CASEFOLD_FL``     | ``FS_XFLAG_CASEFOLD``          |
>> ++------------------------+--------------------------------+
>> +| ``FS_COMPR_FL``        | ``FS_XFLAG_COMPR``             |
>> ++------------------------+--------------------------------+
>> +| ``FS_ENCRYPT_FL``      | ``FS_XFLAG_ENCRYPT``           |
>> ++------------------------+--------------------------------+
>> +| ``FS_SECRM_FL``        |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_UNRM_FL``         |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_DIRTY_FL``        |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_COMPRBLK_FL``     |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_NOCOMP_FL``       |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_BTREE_FL`` /      |                                |
>> +| ``FS_INDEX_FL``        |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_IMAGIC_FL``       |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_JOURNAL_DATA_FL`` |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_NOTAIL_FL``       |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_DIRSYNC_FL``      |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_TOPDIR_FL``       |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_HUGE_FILE_FL``    |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_EXTENT_FL``       |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_EA_INODE_FL``     |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_EOFBLOCKS_FL``    |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_NOCOW_FL``        |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_INLINE_DATA_FL``  |                                |
>> ++------------------------+--------------------------------+
>> +| ``FS_RESERVED_FL``     |                                |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_REALTIME``          |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_PREALLOC``          |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_RTINHERIT``         |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_NOSYMLINKS``        |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_EXTSIZE``           |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_EXTSZINHERIT``      |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_NODEFRAG``          |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_FILESTREAM``        |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_PROJID``            |
>> ++------------------------+--------------------------------+
>> +|                        | ``FS_XFLAG_HASATTR``           |
>> ++------------------------+--------------------------------+
>
> Still very much not happy about this section.
> How about merging only some of it with with XFLAGS table above
> For example:
>
>> +| Flag Macro                     | Hex Value  | Xflags mode | Flags mod=
e  | Description and Constraints                           |
> ...
>> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-insensi=
tive lookups.                             |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case not pre=
served in directory lookups.              |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Project ID =
value flag (VER1).                         |
>> +|                                |            |        | Updates requir=
e ``init_user_ns``.                     |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compressed f=
ile flag.                                 |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+
>> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypted fil=
e flag (fscrypt). Read-only.             |
>> ++--------------------------------+------------+--------+---------------=
----------------------------------------+

Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so we
have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and have
only 1 table instead of 2?

Thanks,
koraynilay

> Thanks,
> Amir.



--e0211941fdfeff6d2ed992bbd262c52e23b4e338627ed69431dacb12da43
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHrMAAKCRDmj22qf5IG
XJLeAQDo3psB2qPHdCzNNnSgtR2kLfotL/I5/g8tKZyJD9B6XAEA6fje8kiS0MsO
aJRDdCSWK4TC408EBjobbOoNZebSLQ8=
=AZ3E
-----END PGP SIGNATURE-----

--e0211941fdfeff6d2ed992bbd262c52e23b4e338627ed69431dacb12da43--
